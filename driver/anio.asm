;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; RDOS operating system
; Copyright (C) 1988-2020, Leif Ekblad
;
; This program is free software; you can redistribute it and/or modify
; it under the terms of the GNU General Public License as published by
; the Free Software Foundation; either version 2 of the License, or
; (at your option) any later version. The only exception to this rule
; is for commercial usage in embedded systems. For information on
; usage in commercial embedded systems, contact embedded@rdos.net
;
; This program is distributed in the hope that it will be useful,
; but WITHOUT ANY WARRANTY; without even the implied warranty of
; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
; GNU General Public License for more details.
;
; You should have received a copy of the GNU General Public License
; along with this program; if not, write to the Free Software
; Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
;
; The author of this program may be contacted at leif@rdos.net
;
; KC705.ASM
; Xilinx ADC driver
;ac0
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

INCLUDE \rdos\kernel\os\system.def
INCLUDE \rdos\kernel\os\protseg.def
INCLUDE \rdos\kernel\driver.def
INCLUDE \rdos\kernel\os.def
INCLUDE \rdos\kernel\os.inc
INCLUDE \rdos\kernel\user.def
INCLUDE \rdos\kernel\user.inc
INCLUDE \rdos\kernel\pcdev\pci.inc
INCLUDE \rdos\kernel\os\core.inc
include \rdos\kernel\handle.inc
include \rdos\kernel\wait.inc

CHANNEL_COUNT   = 11

control_bar       STRUC

cb_adc_control    DB ?          ; 0
cb_adc_progr      DB ?          ; 0
cb_adc_test_mode  DB ?
cd_resv1          DB ?
cb_spi_clk        DD ?          ; 1
cb_spi_adc        DD ?          ; 2
cb_spi_dac        DD ?          ; 3
cb_timestamp      DD ?          ; 4

control_bar       ENDS

; this should be at most 16 bytes (4 DD)

signal_bar_entry  STRUC

sbe_size          DD ?
sbe_phase_incr    DD ?
sbe_resv          DD ?
sbe_config        DD ?

signal_bar_entry  ENDS

signal_bar        STRUC

sb_chan_arr       DB 16 * 16 DUP(?)
sb_buf_phys       DD ?,?
sb_pos_phys       DD ?
sb_rd_pos         DD ?
sb_run            DD ?
sb_irq_delay      DD ?
sb_amp_limit      DD ?
sb_phase_limit    DD ?
sb_channels       DD ?

signal_bar        ENDS

status_entry      STRUC

se_state          DD ?
se_wr_pos         DD ?
se_rd_pos         DD ?
se_buf_linear     DD ?
se_pos_phys       DD ?
se_thread         DW ?

status_entry      ENDS

ana_entry         STRUC

ae_time           DD ?,?
ae_size_arr       DW 11 DUP(?)
ae_level_arr      DW 11 DUP(?)
ae_ptr_arr        DD 11 DUP(?)

ana_entry        ENDS

data    SEGMENT byte public 'DATA'

board_linear    DD ?

adc_buf_sel     DW ?
adc_index       DW ?
adc_pages       DW ?

start_thread    DW ?

dev_id          DW ?

data    ENDS

IFDEF __WASM__
    .686p
    .xmm2
ELSE
    .386p
ENDIF

code    SEGMENT byte public 'CODE'

    assume cs:code

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           AdcBarInt
;
;           DESCRIPTION:    Adc bar interrupt
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

AdcBarInt Proc far
    ret
AdcBarInt       Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           AdcBlockInt
;
;           DESCRIPTION:    Adc block interrupt
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

AdcBlockInt Proc far
    mov bx,SEG data
    mov ds,ebx
    inc ds:adc_index
    ret
AdcBlockInt     Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           AdcInt0
;
;           DESCRIPTION:    Adc filter IRQ for device 0
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

AdcInt0 Proc far
    mov bx,anio_status_sel
    mov ds,ebx
    mov bx,ds:se_thread
    Signal
    ret
AdcInt0     Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           WriteSpiByte
;
;       DESCRIPTION:    Write SPI byte
;
;       PARAMETERS:     DS:BX   SPI function
;                       DX      Register
;                       AL      Value
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

WriteSpiByte    Proc near
    push edx
    or dh,10h
    shl edx,16
    movzx dx,al
    mov ds:[bx],edx
    pop edx
    ret    
WriteSpiByte    Endp   

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           WriteSpiWord
;
;       DESCRIPTION:    Write SPI word
;
;       PARAMETERS:     DS:BX   SPI function
;                       DX      Register
;                       AX      Value
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

WriteSpiWord    Proc near
    push edx
    or dh,20h
    shl edx,16
    mov dx,ax
    mov ds:[bx],edx
    pop edx
    ret    
WriteSpiWord    Endp   

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           ReadSpiWord
;
;       DESCRIPTION:    Read SPI word
;
;       PARAMETERS:     DS:BX   SPI function
;                       DX      Register
;
;       RETURNS:        AX      Value
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

ReadSpiWord     Proc near
    mov ax,dx
    or ah,0C0h
    mov ds:[bx+2],ax

rswWait:
    mov al,ds:[bx+3]
    or al,al
    jnz rswWait
;
    mov ax,ds:[bx]
    ret    
ReadSpiWord     Endp   

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           InitControlBar
;
;       DESCRIPTION:    Init control bar
;
;       PARAMETERS:     BX:CH       PCI device
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

InitControlBar  proc near
    pushad
;
    mov cl,PCI_nbr_base_address0
    ReadPciDword
    test al,1
    jnz icbDone
;
    push eax
    mov eax,1000h
    AllocateBigLinear
    pop eax
;
    xor ebx,ebx
    mov si,ax
    and ax,0F000h
    or ax,813h
    SetPageEntry
;
    and si,0FFFh
    or dx,si
    mov bx,anio_control_sel
    mov ecx,1000h
    CreateDataSelector16
    clc

icbDone:
    popad
    ret
InitControlBar  Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           InitSignalBar
;
;       DESCRIPTION:    Init coefficient bar
;
;       PARAMETERS:     BX:CH       PCI device
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

InitSignalBar      proc near
    push es
    pushad
;
    mov cl,PCI_nbr_base_address1
    ReadPciDword
    test al,1
    jnz isbaDone
;
    push eax
    mov eax,1000h
    AllocateBigLinear
    pop eax
;
    xor ebx,ebx
    mov si,ax
    and ax,0F000h
    or ax,813h
    SetPageEntry
;
    and si,0FFFh
    or dx,si
    mov ebx,anio_adc_sel
    mov ecx,SIZE signal_bar
    CreateDataSelector32
;
    mov eax,1000h
    AllocateBigLinear
;
    AllocatePhysical32
    or ax,813h
    xor ebx,ebx
    SetPageEntry
;
    mov ebx,anio_status_sel
    mov ecx,SIZE status_entry
    CreateDataSelector32
    mov es,ebx
;
    and ax,0F000h
    mov es:se_pos_phys,eax
    mov es:se_state,0
    mov es:se_wr_pos,0
    mov es:se_rd_pos,0
    mov es:se_buf_linear,0
    mov es:se_thread,0

isbaDone:
    popad
    pop es
    ret
InitSignalBar      Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           InitAdcBar
;
;       DESCRIPTION:    Init ADC bar
;
;       PARAMETERS:     BX:CH       PCI device
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

InitAdcBar      proc near
    pushad
;
    mov cl,PCI_nbr_base_address1
    ReadPciDword
    test al,1
    jnz iabDone
;
    push eax
    mov eax,80000h
    AllocateBigLinear
    pop eax
;
    mov bx,anio_adc_sel
    mov ecx,80000h
    CreateDataSelector32
;
    or ax,813h
    xor ebx,ebx
    mov ecx,80h

iabLoop:
    SetPageEntry
    add eax,1000h
    add edx,1000h
    loop iabLoop
iabDone:
    popad
    ret
InitAdcBar      Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           InitClk
;
;       DESCRIPTION:    Init clk driver chip
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

InitClk proc near
    mov bx,anio_control_sel
    mov ds,ebx
    mov bx,OFFSET cb_spi_clk
;
    mov dx,10h
    mov al,1
    call WriteSpiByte
;
    mov dx,12h
    mov al,1
    call WriteSpiByte
;
    mov dx,16h
    mov al,1
    call WriteSpiByte
;
    mov dx,18h
    mov al,80h
    call WriteSpiByte
;
    mov dx,1Ah
    mov al,5
    call WriteSpiByte
;
    mov dx,1Bh
    mov al,60h
    call WriteSpiByte
;
    mov dx,1Ch
    mov al,84h
    call WriteSpiByte
;
    mov dx,1Dh
    mov al,1h
    call WriteSpiByte
;
    mov dx,0F0h
    mov al,76h
    call WriteSpiByte
;
    mov dx,0F1h
    mov al,6h
    call WriteSpiByte
;
    mov dx,0F2h
    mov al,13h
    call WriteSpiByte
;
    mov dx,0F3h
    mov al,2h
    call WriteSpiByte
;
    mov dx,0F4h
    mov al,11h   ; 750 MHz
;    mov al,22h   ; 600 MHz
    call WriteSpiByte
;
    mov dx,0F5h
    mov al,3Ah
    call WriteSpiByte
;
    mov dx,0F7h
    mov al,1h
    call WriteSpiByte
;
    mov dx,190h
    mov al,20h
    call WriteSpiByte
;
    mov dx,193h
    mov al,3h
    call WriteSpiByte
;
    mov dx,194h
    mov al,0h
    call WriteSpiByte
;
    mov dx,196h
    mov al,20h
    call WriteSpiByte
;
    mov dx,199h
    mov al,20h
    call WriteSpiByte
;
    mov dx,19Ch
    mov al,3h
    call WriteSpiByte
;
    mov dx,19Dh
    mov al,1h
    call WriteSpiByte
;
    mov dx,19Fh
    mov al,3h
    call WriteSpiByte
;
    mov dx,1A0h
    mov al,7Fh
    call WriteSpiByte
;
    mov dx,1A2h
    mov al,3h
    call WriteSpiByte
;
    mov dx,1A3h
    mov al,7Fh
    call WriteSpiByte
;
    mov dx,1A5h
    mov al,3h
    call WriteSpiByte
;
    mov dx,1A6h
    mov al,7Fh
    call WriteSpiByte
;
    mov dx,1A8h
    mov al,3h
    call WriteSpiByte
;
    mov dx,1A9h
    mov al,7Fh
    call WriteSpiByte
;
    mov dx,1ABh
    mov al,3h
    call WriteSpiByte
;
    mov dx,1ACh
    mov al,1h
    call WriteSpiByte
;
    mov dx,1AEh
    mov al,20h
    call WriteSpiByte
;
    mov dx,1B1h
    mov al,20h
    call WriteSpiByte
;
    mov dx,1B4h
    mov al,20h
    call WriteSpiByte
;
    mov dx,1B7h
    mov al,3h
    call WriteSpiByte
;
    mov dx,1B8h
    mov al,0h
    call WriteSpiByte
;
    mov dx,230h
    mov al,2h
    call WriteSpiByte
;
    mov dx,231h
    mov al,3h
    call WriteSpiByte
;
    mov dx,233h
    mov al,0h
    call WriteSpiByte
;
    mov dx,234h
    mov al,1h
    call WriteSpiByte
;
    ret
InitClk Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           InitAdc
;
;       DESCRIPTION:    Init ADC chip
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

InitAdc proc near
    mov bx,anio_control_sel
    mov ds,ebx
    mov bx,OFFSET cb_spi_adc
;
    mov dx,580h
    mov al,0
    call WriteSpiByte
;
    mov dx,581h
    mov al,1
    call WriteSpiByte
;
    mov dx,570h
    mov al,88h
    call WriteSpiByte
;
    mov dx,583h
    mov al,0
    call WriteSpiByte
;
    mov dx,584h
    mov al,1
    call WriteSpiByte
;
    mov dx,585h
    mov al,2
    call WriteSpiByte
;
    mov dx,586h
    mov al,3
    call WriteSpiByte
;
    mov dx,5B2h
    mov al,0
    call WriteSpiByte
;
    mov dx,5B3h
    mov al,11h
    call WriteSpiByte
;
    mov dx,5B5h
    mov al,22h
    call WriteSpiByte
;
    mov dx,5B6h
    mov al,33h
    call WriteSpiByte
;
    mov dx,58Bh
    mov al,83h
    call WriteSpiByte
;
    mov dx,58Dh
    mov al,31
    call WriteSpiByte
;
    mov dx,58Eh
    mov al,1
    call WriteSpiByte
;
    mov dx,58Fh
    mov al,13
    call WriteSpiByte
;
    mov dx,590h
    mov al,2Fh
    call WriteSpiByte
;
    mov dx,26Fh
    mov al,1
    call WriteSpiByte
;
    mov dx,550h
    mov al,0
    call WriteSpiByte
;
    mov dx,120h
    mov al,0
    call WriteSpiByte
;
    mov dx,121h
    mov al,0Fh
    call WriteSpiByte
;
    mov dx,120h
    mov al,0Ah
    call WriteSpiByte
;
    mov dx,56Eh
    mov al,0          ; 750 MHz
;    mov al,10h         ; 600 MHz
    call WriteSpiByte
;
    ret
InitAdc Endp


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           InitFreqClk
;
;       DESCRIPTION:    Init AD9523-1 clk driver chip
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

InitFreqClk proc near
    mov bx,anio_control_sel
    mov ds,ebx
    mov bx,OFFSET cb_spi_clk
;
; REF A divider (1)
;
    mov dx,10h
    mov al,1
    call WriteSpiByte
;
; REF B divider (1)
;
    mov dx,12h
    mov al,1
    call WriteSpiByte
;
; PLL feedback divider (1)
;
    mov dx,16h
    mov al,1
    call WriteSpiByte
;
; PLL1 charge pump (tristate)
;
    mov dx,18h
    mov al,80h
    call WriteSpiByte
;
; PLL1 receive control (0001 0001), REF A & B enabled, single-ended
;
    mov dx,1Ah
    mov al,5
    call WriteSpiByte
;
; Control (0110 0000), divider bypass, internal zero delay mode
;
    mov dx,1Bh
    mov al,60h
    call WriteSpiByte
;
; PLL1 control (1000 0100), REFB divider enabled, 
;
    mov dx,1Ch
    mov al,84h
    call WriteSpiByte
;
; PLL1 loop zero resistor, 677 kb
;
    mov dx,1Dh
    mov al,1h
    call WriteSpiByte
;
; PLL2 charge pump current
;
    mov dx,0F0h
    mov al,76h
    call WriteSpiByte
;
; PLL2 feedback, (00000110), A = 0, B = 6, div 24-26
;
    mov dx,0F1h
    mov al,6h
    call WriteSpiByte
;
; PLL2 control, (0001 0011), min backlash, pump normal 
;
    mov dx,0F2h
    mov al,13h
    call WriteSpiByte
;
; VCO control, (0010), VCO calibration
;
    mov dx,0F3h
    mov al,2h
    call WriteSpiByte
;
; VCO divider, (0), M1 & M2 divide = 3
;
    mov dx,0F4h
    mov al,11h   ; 750 MHz
    call WriteSpiByte
;
; PLL2 loop filter (0011 1010), 900 ohm, 1850 ohm, 19 pF
;
    mov dx,0F5h
    mov al,3Ah
    call WriteSpiByte
;
; PLL2 R2 divider (1)
;
    mov dx,0F7h
    mov al,1h
    call WriteSpiByte
;
; OUT 0, tristate, off
;
    mov dx,190h
    mov al,20h
    call WriteSpiByte
;
; OUT 1, DAC convert clock (LVDS 7mA, div = 1)
;
    mov dx,193h
    mov al,3h
    call WriteSpiByte
;
    mov dx,194h
    mov al,0h
    call WriteSpiByte
;
; OUT 2, tristate, off
;
    mov dx,196h
    mov al,20h
    call WriteSpiByte
;
; OUT 3, tristate, off
;
    mov dx,199h
    mov al,20h
    call WriteSpiByte
;
; OUT 4, ADC FPGA clock (LVDS 7mA, div = 2)
;
    mov dx,19Ch
    mov al,3h
    call WriteSpiByte
;
    mov dx,19Dh
    mov al,1h
    call WriteSpiByte
;
;  OUT 5, ADC converter SYSREF (LVDS 7mA, div = 128)
;
    mov dx,19Fh
    mov al,3h
    call WriteSpiByte
;
    mov dx,1A0h
    mov al,7Fh
    call WriteSpiByte
;
;  OUT 6, ADC FPGA SYSREF (LVDS 7mA, div = 128)
;
    mov dx,1A2h
    mov al,3h
    call WriteSpiByte
;
    mov dx,1A3h
    mov al,7Fh
    call WriteSpiByte
;
;  OUT 7, DAC FPGA SYSREF (LVDS 7mA, div = 128)
;
    mov dx,1A5h
    mov al,3h
    call WriteSpiByte
;
    mov dx,1A6h
    mov al,7Fh
    call WriteSpiByte
;
;  OUT 8, DAC converter SYSREF (LVDS 7mA, div = 128)
;
    mov dx,1A8h
    mov al,3h
    call WriteSpiByte
;
    mov dx,1A9h
    mov al,7Fh
    call WriteSpiByte
;
;  OUT 9, DAC FPGA clock (LVDS 7mA, div = 2)
;
    mov dx,1ABh
    mov al,3h
    call WriteSpiByte
;
    mov dx,1ACh
    mov al,1h
    call WriteSpiByte
;
;  OUT 10, tristate, off
;
    mov dx,1AEh
    mov al,20h
    call WriteSpiByte
;
;  OUT 11, tristate, off
;
    mov dx,1B1h
    mov al,20h
    call WriteSpiByte
;
;  OUT 12, tristate, off
;
    mov dx,1B4h
    mov al,20h
    call WriteSpiByte
;
;  OUT 13, ADC converter clock (LVDS 7mA, div = 1)
;
    mov dx,1B7h
    mov al,3h
    call WriteSpiByte
;
    mov dx,1B8h
    mov al,0h
    call WriteSpiByte
;

; Power up
;
    mov dx,230h
    mov al,2h
    call WriteSpiByte
;
    mov dx,231h
    mov al,3h
    call WriteSpiByte
;
    mov dx,233h
    mov al,0h
    call WriteSpiByte
;
; update registers
;
    mov dx,234h
    mov al,1h
    call WriteSpiByte
;
    ret
InitFreqClk Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           InitFreqAdc
;
;       DESCRIPTION:    Init AD9680 ADC chip
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

InitFreqAdc proc near
    mov bx,anio_control_sel
    mov ds,ebx
    mov bx,OFFSET cb_spi_adc
;
    mov dx,580h
    mov al,0
    call WriteSpiByte
;
    mov dx,581h
    mov al,1
    call WriteSpiByte
;
    mov dx,570h
    mov al,88h
    call WriteSpiByte
;
    mov dx,583h
    mov al,0
    call WriteSpiByte
;
    mov dx,584h
    mov al,1
    call WriteSpiByte
;
    mov dx,585h
    mov al,2
    call WriteSpiByte
;
    mov dx,586h
    mov al,3
    call WriteSpiByte
;
    mov dx,5B2h
    mov al,0
    call WriteSpiByte
;
    mov dx,5B3h
    mov al,11h
    call WriteSpiByte
;
    mov dx,5B5h
    mov al,22h
    call WriteSpiByte
;
    mov dx,5B6h
    mov al,33h
    call WriteSpiByte
;
    mov dx,58Bh
    mov al,83h
    call WriteSpiByte
;
    mov dx,58Dh
    mov al,31
    call WriteSpiByte
;
    mov dx,58Eh
    mov al,1
    call WriteSpiByte
;
    mov dx,58Fh
    mov al,13
    call WriteSpiByte
;
    mov dx,590h
    mov al,2Fh
    call WriteSpiByte
;
    mov dx,26Fh
    mov al,1
    call WriteSpiByte
;
    mov dx,550h
    mov al,0
    call WriteSpiByte
;
    mov dx,120h
    mov al,0
    call WriteSpiByte
;
    mov dx,121h
    mov al,0Fh
    call WriteSpiByte
;
    mov dx,120h
    mov al,0Ah
    call WriteSpiByte
;
    mov dx,56Eh
    mov al,0          ; 750 MHz
    call WriteSpiByte
;
    ret
InitFreqAdc Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;       NAME:           setup_adc
;
;       DESCRIPTION:    Setup ADC
;
;       PARAMETERS:     AL      Test mode
;                       AH      Speed
;                       ECX     2M buffer pages
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

setup_adc_name  DB 'Setup ADC', 0

setup_adc  Proc far
    push ds
    push es
    push eax
    push ebx
    push ecx
    push edi
;
    mov bx,SEG data
    mov ds,ebx
    cmp ds:dev_id,0AACCh
    stc
    jne setup_adc_done
;
    mov ds:adc_pages,cx
;
    mov bx,anio_control_sel
    mov ds,ebx
    mov ds:cb_adc_test_mode,al
;
    mov bx,SEG data
    mov ds,ebx
;
    mov es,ds:adc_buf_sel
    FreeMem
;
    mov eax,ecx
    shl eax,3
    AllocateGlobalMem
    mov ds:adc_buf_sel,es   
;
    mov bx,anio_adc_sel
    mov ds,bx
    xor edi,edi
;
    mov ax,25
    WaitMilliSec

setup_adc_phys_loop:
    Allocate2MPhysical64
    mov ds:[edi],eax
    mov ds:[edi+4],ebx
    mov es:[edi],eax
    mov es:[edi+4],ebx
    add edi,8
    loop setup_adc_phys_loop
;
    xor eax,eax
    mov ds:[edi],eax
    mov ds:[edi+4],eax

setup_adc_done:
    pop edi
    pop ecx
    pop ebx
    pop eax
    pop es
    pop ds
    ret
setup_adc  Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           adc_thread
;
;           DESCRIPTION:    Adc thread
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

adc_thread_name DB 'ADC', 0

adc_thread:
    mov ax,SEG data
    mov ds,eax
    mov cx,ds:adc_pages

adc_wait_signal:
    mov ax,ds:adc_index
    or ax,ax
    jz adc_wait_signal
;
    mov bx,ds:start_thread
    Signal

adc_loop:
    mov ax,1
    WaitMilliSec
    cmp cx,ds:adc_index
    jne adc_loop
;
    TerminateThread

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;       NAME:           start_adc
;
;       DESCRIPTION:    Start ADC
;
;       RETURNS:        NC      OK
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

start_adc_name  DB 'Start ADC', 0

start_adc  Proc far
    push ds
    push es
    push ebx
    push ecx
    push esi
    push edi
;
    mov bx,SEG data
    mov ds,ebx
    cmp ds:dev_id,0AACCh
    je start_adc_raw
;
    mov bx,anio_control_sel
    mov es,ebx
    or es:cb_adc_control,80h
    jmp start_adc_done

start_adc_raw:
    GetThread
    mov ds:start_thread,ax
    mov ds:adc_index,0
    ClearSignal
;
    mov eax,cs
    mov ds,eax
    mov es,eax
    mov esi,OFFSET adc_thread
    mov edi,OFFSET adc_thread_name
    mov ecx,stack0_size
    mov ax,1
    CreateThread
;
    mov ax,500
    WaitMilliSec

start_adc_do:
    mov bx,anio_control_sel
    mov es,ebx
    or es:cb_adc_control,80h
    WaitForSignal

start_adc_done:
    pop edi
    pop esi
    pop ecx
    pop ebx
    pop es
    pop ds
    ret
start_adc  Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;       NAME:           stop_adc
;
;       DESCRIPTION:    Stop ADC
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

stop_adc_name   DB 'Stop ADC', 0

stop_adc  Proc far
    push ds
    push ebx
;
    mov bx,anio_control_sel
    mov ds,ebx
    and es:cb_adc_control,7Fh
;
    pop ebx
    pop ds
    ret
stop_adc  Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;       NAME:           map_adc_block
;
;       DESCRIPTION:    Map adc 2M block to buffer
;
;       PARAMETERS:     EAX     Block #
;                       ES:EDI  Buffer
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

map_adc_block_name      DB 'Map ADC Block', 0

map_adc_block  Proc far
    push ds
    pushad
;
    mov bx,SEG data
    mov ds,bx
    cmp ax,ds:adc_index
    jb mabPresent
;
    push eax
;
    sub ax,ds:adc_index
    inc ax
    mov dx,835
    mul dx
    push dx
    push ax
    pop ebx
;
    GetSystemTime
    add eax,ebx
    adc edx,0
    WaitUntil
;
    pop eax
    cmp ax,ds:adc_index
    jb mabPresent
;
    stc
    jmp mabDone

mabPresent:
    mov ds,ds:adc_buf_sel
;
    mov ebx,eax
    shl ebx,3
    mov eax,ds:[ebx]
    mov ebx,ds:[ebx+4]
    mov edx,eax
    or edx,ebx
    stc
    jz mabDone
;
    push ebx
    mov ebx,es
    GetSelectorBaseSize
    add edx,edi
    pop ebx
;
    mov al,67h
    mov ecx,200h

mabLoop:
    SetPageEntry
    add edx,1000h
    add eax,1000h
    loop mabLoop
;
    clc

mabDone:
    popad
    pop ds  
    ret
map_adc_block  Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           ConfigAdcChannel
;
;       Description:    Config ADC channel
;
;       PARAMETERS:     EBX      Device
;                       EDX      Channel
;                       EAX      Frequency i Hz
;                       ECX      Periods
;
;       RETURNS:        EAX      Sample count in filter
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

config_adc_chan_name DB 'Config Adc Channel',0

c_freq DD 750000000

config_adc_chan    Proc far
    push ds
    push ebx
    push ecx
    push edx
    push edi
;
    cmp edx,CHANNEL_COUNT
    jae cafDone
;
    push ecx
;
    mov edi,edx
    shl edi,4
    add edi,OFFSET sb_chan_arr
;
    mov ecx,anio_adc_sel
    mov ds,ecx
;
    mov edx,eax
    xor eax,eax
    mov ecx,cs:c_freq
    div ecx
;
    shr ecx,1
    cmp edx,ecx
    jb cafIncrOk
;
    inc eax

cafIncrOk:
    pop ecx
;
    mov ds:[edi].sbe_phase_incr,eax
;
    xor al,al
    mov ebx,eax
    mov edx,ecx
    xor eax,eax
    div ebx        
;
    shr ebx,1
    cmp edx,ebx
    jb cafCountOk
;
    inc eax

cafCountOk:
    cmp eax,8192
    jb cafCountHighOk
;
    mov eax,8191

cafCountHighOk:
    cmp eax,100
    jae cafCountLowOk
;
    mov eax,100

cafCountLowOk:
    mov ds:[edi].sbe_size,eax
    mov ds:[edi].sbe_config,1

cafDone:
    push eax
    mov ax,50
    WaitMilliSec
    pop eax
;
    pop edi
    pop edx
    pop ecx
    pop ebx
    pop ds
    ret
config_adc_chan    Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           SetAdcAmpLimit
;
;       Description:    Set ADC min amplitude
;
;       PARAMETERS:     EBX      Device
;                       EAX      Limit
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

set_adc_amp_limit_name DB 'Set Adc Min Amp',0

set_adc_amp_limit       Proc far
    push ds
    push edx
;
    mov edx,anio_adc_sel
    mov ds,edx
    mov ds:sb_amp_limit,eax
;
    pop edx
    pop ds
    ret
set_adc_amp_limit       Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           SetAdcPhaseLimit
;
;       Description:    Set ADC max phase difference
;
;       PARAMETERS:     EBX      Device
;                       EAX      Limit
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

set_adc_phase_limit_name DB 'Set Adc Phase Diff',0

set_adc_phase_limit       Proc far
    push ds
    push edx
;
    mov edx,anio_adc_sel
    mov ds,edx
    mov ds:sb_phase_limit,eax
;
    pop edx
    pop ds
    ret
set_adc_phase_limit       Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           SetAdcChannels
;
;       Description:    Set ADC min channels
;
;       PARAMETERS:     EBX      Device
;                       EAX      Min channels
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

set_adc_channels_name DB 'Set Adc Min Channels',0

set_adc_channels       Proc far
    push ds
    push edx
;
    mov edx,anio_adc_sel
    mov ds,edx
    mov ds:sb_channels,eax
;
    pop edx
    pop ds
    ret
set_adc_channels       Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           StartAdcFreq
;
;       Description:    Start ADC
;
;       PARAMETERS:     EBX      Device
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

start_adc_freq_name DB 'Start Adc',0

start_adc_freq       Proc far
    push ds
    push es
    pushad
;
    mov eax,anio_adc_sel
    mov ds,eax
;
    mov eax,anio_status_sel
    mov es,eax
;
    mov eax,es:se_pos_phys
    mov ds:sb_pos_phys,eax
    mov ds:sb_rd_pos,0
;
    mov eax,200000h
    AllocateLocalLinear
    mov es:se_buf_linear,edx
;
    Allocate2MPhysical64
    mov ds:sb_buf_phys,eax
    mov ds:sb_buf_phys+4,ebx
;
    mov ecx,200h
    or ax,867h

safLoop:
    SetPageEntry
    add edx,1000h
    add eax,1000h
    adc ebx,0
    loop safLoop
;
    mov ds:sb_run,1

safRetry:
    mov eax,es:se_rd_pos
    mov edx,es:se_wr_pos
    cmp eax,edx
    jne safDone
;
    mov ax,10
    WaitMicroSec
    jmp safRetry

safDone:
    popad
    pop es
    pop ds
    ret
start_adc_freq       Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           ReadAdcFreq
;
;       Description:    Read ADC
;
;       PARAMETERS:     EBX      Device
;
;       RETURNS:        EDI         2k filter buffer
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

read_adc_freq_name DB 'Read Adc',0

read_adc_freq       Proc far
    push ds
    push fs
    push eax
    push ebx
    push ecx
    push edx
    push esi
    push ebp
;
    mov eax,anio_status_sel
    mov ds,eax
    mov eax,anio_adc_sel
    mov fs,eax
    mov eax,ds:se_rd_pos
    add eax,800h
    and eax,1FFFFFh
    mov ds:se_rd_pos,eax
    mov fs:sb_rd_pos,eax

rafRetry:
    mov eax,ds:se_rd_pos
    cmp eax,ds:se_wr_pos
    jne rafOk
;
    GetThread
    mov ds:se_thread,ax
;
    mov fs:sb_irq_delay,4
    WaitForSignal
;
    mov ds:se_thread,0
    jmp rafRetry

rafOk:
    mov ebx,ds:se_buf_linear
    add ebx,eax
    mov ebp,ebx
    mov esi,ebx
    mov edi,ebx
;
    mov ecx,11
    add ebx,OFFSET ae_size_arr
    add esi,OFFSET ae_ptr_arr
    add ebp,SIZE ana_entry

rafLoop:
    mov es:[esi],ebp
    movzx eax,word ptr es:[ebx]
    shl eax,2
    add ebp,eax
    shl eax,1
    add ebp,eax
;
    add ebx,2
    add esi,4
    loop rafLoop
;
    pop ebp
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    pop fs
    pop ds
    ret
read_adc_freq       Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;           NAME:           InitPciAdapter
;
;           DESCRIPTION:    Init PCI adapter if found
;
;           RETURNS:        NC          Adapter found
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

DevName DB 'ANIO', 0

PciVendorTab:
pci00   DW 10EEh, 0AACCh
pci01   DW 10EEh, 0AACEh
pci07   DW 0,     0

InitPciAdapter   Proc near
    mov ax,SEG data
    mov ds,ax
;
    xor ax,ax
    mov esi,OFFSET PciVendorTab

InitPciLoop:
    xor ax,ax
    mov dx,cs:[esi]
    mov cx,cs:[esi+2]
    mov ds:dev_id,cx
    or dx,dx
    stc
    jz InitPciDone
;
    FindPciDevice
    jnc InitPciFound
;
    add esi,4
    jmp InitPciLoop

InitPciFound:
    mov ax,cs
    mov es,ax
    mov edi,OFFSET DevName
    PciPowerOn
;
    mov cl,4h
    ReadPciDword
    or al,6
    WritePciDword
;
    cmp ds:dev_id,0AACCh
    je InitPciRaw

InitPciFreq:
    GetPciMsi
    jc InitPciDone
;
    push cx
    mov cx,1
    mov al,14h
    AllocateInts
    pop cx
;    
    mov dl,1
    SetupPciMsi
;    
    mov di,cs
    mov es,di
    mov edi,OFFSET AdcInt0
    RequestMsiHandler
    clc
    jmp InitPciDone

InitPciRaw:
    GetPciMsi
    jc InitPciDone
;
    push cx
    mov cx,2
    mov al,14h
    AllocateInts
    pop cx
;    
    mov dl,2
    SetupPciMsi
;    
    mov di,cs
    mov es,di
    mov edi,OFFSET AdcBarInt
    RequestMsiHandler
;    
    inc al
    mov di,cs
    mov es,di
    mov edi,OFFSET AdcBlockInt
    RequestMsiHandler
    
    clc

InitPciDone:
    ret
InitPciAdapter   Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           init_pci
;
;           DESCRIPTION:    Init PCI
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

init_pci    PROC far
    push ds
    push es
    pushad
;
    call InitPciAdapter
    jc ipDone
;
    call InitControlBar
;
    cmp ds:dev_id,0AACCh
    je ipRaw
;
    call InitSignalBar
    call InitFreqClk
    call InitFreqAdc
;
    mov eax,cs
    mov ds,eax
    mov es,eax
;
    mov esi,OFFSET config_adc_chan
    mov edi,OFFSET config_adc_chan_name
    xor dx,dx
    mov ax,config_adc_chan_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET set_adc_amp_limit
    mov edi,OFFSET set_adc_amp_limit_name
    xor dx,dx
    mov ax,set_adc_amp_limit_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET set_adc_phase_limit
    mov edi,OFFSET set_adc_phase_limit_name
    xor dx,dx
    mov ax,set_adc_phase_limit_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET set_adc_channels
    mov edi,OFFSET set_adc_channels_name
    xor dx,dx
    mov ax,set_adc_channels_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET start_adc_freq
    mov edi,OFFSET start_adc_freq_name
    xor dx,dx
    mov ax,start_adc_freq_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET read_adc_freq
    mov edi,OFFSET read_adc_freq_name
    xor dx,dx
    mov ax,read_adc_freq_nr
    RegisterBimodalUserGate
    jmp ipDone

ipRaw:
    call InitAdcBar
    call InitClk
    call InitAdc
;
    mov eax,cs
    mov ds,eax
    mov es,eax
;
    mov esi,OFFSET setup_adc
    mov edi,OFFSET setup_adc_name
    xor dx,dx
    mov ax,setup_adc_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET start_adc
    mov edi,OFFSET start_adc_name
    xor dx,dx
    mov ax,start_adc_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET stop_adc
    mov edi,OFFSET stop_adc_name
    xor dx,dx
    mov ax,stop_adc_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET map_adc_block
    mov edi,OFFSET map_adc_block_name
    xor dx,dx
    mov ax,map_adc_block_nr
    RegisterBimodalUserGate

ipDone:
    popad
    pop es
    pop ds
    ret
init_pci    ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;           NAME:           Init
;
;           DESCRIPTION:    init device
;
;       PARAMETERS:     
;
;           RETURNS:        
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

Init    Proc far
    mov ax,SEG data
    mov ds,eax
    mov ds:start_thread,0
    mov ds:adc_buf_sel,0
;
    mov eax,cs
    mov ds,eax
    mov es,eax
    mov edi,OFFSET init_pci
    HookInitPci
    clc
    ret
Init    Endp

code    ENDS

    END init
