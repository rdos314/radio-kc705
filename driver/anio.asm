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

control_bar     STRUC

cb_adc_control    DB ?          ; 0
cb_adc_progr      DB ?          ; 0
cb_adc_test_mode  DB ?
cd_resv1          DB ?
cb_spi_clk        DD ?          ; 1
cb_spi_adc        DD ?          ; 2
cb_spi_dac        DD ?          ; 3
cb_timestamp      DD ?          ; 4

control_bar     ENDS

; this should be at most 32 bytes (8 DD)

signal_bar_entry     STRUC

sbe_size          DD ?
sbe_phase_incr    DD ?

sbe_send_pos      DD ?    ; driver ACK pos
sbe_rec_pos       DD ?    ; ADC report pos

sbe_phys          DD ?,?

sbe_run           DD ?
sbe_timestamp     DD ?

signal_bar_entry     ENDS

signal_bar     STRUC

sb_signal_arr     DB 32 * CHANNEL_COUNT DUP(?)
sb_msix_arr       DB 8 * CHANNEL_COUNT DUP(?)

signal_bar     ENDS

chan_seg         STRUC

ss_phys           DD ?,?
ss_bar_offset     DD ?
ss_ints           DW ?
ss_wait_obj       DW ?
ss_curr_pos       DD ?
ss_curr_time      DD ?,?
ss_id             DB ?
ss_resv           DB ?,?

ss_time_arr       DD 200h DUP(?)

chan_seg         ENDS

chan_wait_header      STRUC

cw_obj              wait_obj_header <>
cw_handle           DW ?

chan_wait_header      ENDS

chan_handle_seg           STRUC

ch_handle_base      handle_header <>

ch_sel              DW ?

chan_handle_seg           ENDS

data    SEGMENT byte public 'DATA'

board_linear    DD ?

adc_buf_sel     DW ?
adc_index       DW ?
adc_pages       DW ?

start_thread    DW ?

dev_id          DW ?

chan_sel_arr    DW CHANNEL_COUNT DUP(?)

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
    mov bx,anio_signal_sel
    mov ecx,1000h
    CreateDataSelector32
    mov es,bx
;
    or ax,813h
    xor ebx,ebx
    mov ecx,1

isbaLoop:
    SetPageEntry
    add eax,1000h
    add edx,1000h
    loop isbaLoop

isbaDone:
    xor edi,edi
    mov ecx,SIZE signal_bar
    xor al,al
;    rep stos byte ptr es:[edi]
;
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
;           NAME:           CloseChan
;
;           DESCRIPTION:    Close channel
;
;           PARAMETERS:     ES              Chan sel
;                           
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

CloseChan   Proc near
    push ds
    push ebx
;
    mov ebx,SEG data
    mov ds,ebx
    movzx ebx,es:ss_id
    shl ebx,1
    mov ds:[ebx].chan_sel_arr,es
;
    mov ebx,anio_signal_sel
    mov ds,ebx
    movzx ebx,es:ss_id
    shl ebx,5
    mov ds:[ebx].sbe_run,0
;
    pop ebx
    pop ds
    ret
CloseChan   Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;           NAME:           Delete_handle
;
;           DESCRIPTION:    Delete handle (called from handle module)
;
;           PARAMETERS:     BX              ADC HANDLE
;                           
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

delete_handle   Proc far
    push ds
    push es
    push ax
    push dx
;
    mov ax,ADC_HANDLE
    DerefHandle
    jc delete_handle_done
;
    push [ebx].ch_sel
    FreeHandle
    pop es
;
    call CloseChan

delete_handle_done:
    pop dx
    pop ax
    pop es
    pop ds
    ret
delete_handle   Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;       NAME:           OpenAdcChannel
;
;       Description:    Open an ADC channel
;
;       PARAMETERS:     BX       Channel
;                       EAX      Frequency i Hz
;                       ECX      Periods
;
;       RETURNS:        BX          ADC handle
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

open_adc_chan_name DB 'Open Adc Channel',0

c_freq DD 750000000

open_adc_chan    Proc far
    push ds
    push es
    push eax
    push ecx
    push edx
    push edi
;
    cmp bx,CHANNEL_COUNT
    jae oacFail
;
    mov edi,SEG data
    mov ds,edi
    movzx edi,bx
    xor bx,bx
    xchg bx,ds:[2*edi].chan_sel_arr
    or bx,bx
    jnz oacOk

oacFail:
    xor bx,bx
    stc
    jmp oacDone

oacOk:
    push ecx
;
    push eax
    push edi
    mov es,bx
    mov edi,OFFSET ss_time_arr
    xor eax,eax
    mov ecx,200h
    rep stosd
    pop edi
    pop eax
;
    mov ecx,anio_signal_sel
    mov ds,ecx
;
    shl edi,5
    add edi,OFFSET sb_signal_arr
    mov es:ss_bar_offset,edi
    mov es:ss_curr_pos,0
;
    mov edx,eax
    xor eax,eax
    mov ecx,cs:c_freq
    div ecx
;
    shr ecx,1
    cmp edx,ecx
    jb oacIncrOk
;
    inc eax

oacIncrOk:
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
    jb oacCountOk
;
    inc eax

oacCountOk:
    cmp eax,8192
    jb oacCountHighOk
;
    mov eax,8191

oacCountHighOk:
    cmp eax,100
    jae oacCountLowOk
;
    mov eax,100

oacCountLowOk:
    mov ds:[edi].sbe_size,eax
;
    mov eax,es:ss_phys
    mov ds:[edi].sbe_phys,eax
    mov eax,es:ss_phys+4
    mov ds:[edi].sbe_phys+4,eax
;
    mov ax,ADC_HANDLE
    mov cx,SIZE chan_handle_seg
    AllocateHandle
    mov [ebx].ch_sel,es
    mov [ebx].hh_sign,ADC_HANDLE
    mov bx,[ebx].hh_handle
    clc

oacDone:
    pop edi
    pop edx
    pop ecx
    pop eax
    pop es
    pop ds
    ret
open_adc_chan    Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;           NAME:           CloseAdcChannel
;
;           description:    Close ADC chan
;
;           PARAMETERS:     BX          ADC handle
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

close_adc_chan_name DB 'Close Adc Channel',0

close_adc_chan       Proc far
    push ds
    push es
    push eax
    push edx
;
    mov ax,ADC_HANDLE
    DerefHandle
    jc cacDone
;
    mov ax,[ebx].ch_sel
    FreeHandle
;
    mov es,eax
    call CloseChan

cacDone:
    pop edx
    pop eax
    pop es
    pop ds
    ret
close_adc_chan       Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;           NAME:           GetAdcChannelPos
;
;           description:    Get ADC channel position
;
;           PARAMETERS:     BX          ADC handle
;
;           RETURNS:        EDX:EAX     Position at start of sample
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

get_adc_chan_pos_name DB 'Get Adc Channel Position',0

get_adc_chan_pos       Proc far
    push ds
    push fs
    push ebx
;
    mov ax,ADC_HANDLE
    DerefHandle
    jc gacpDone
;
    mov ds,[ebx].ch_sel
    mov eax,anio_signal_sel
    mov fs,eax
;
    mov ebx,ds:ss_bar_offset
    mov fs:[ebx].sbe_run,1

gacLoop:
    pause
    mov eax,ds:ss_time_arr
    or eax,eax
    jz gacLoop
;
    xor edx,edx
    mov ds:ss_curr_time,eax
    mov ds:ss_curr_time+4,edx
    clc

gacpDone:
    pop ebx
    pop fs
    pop ds
    ret
get_adc_chan_pos       Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;
;           NAME:           ReadAdcChannel
;
;           description:    Read ADC chan
;
;           PARAMETERS:     BX          ADC handle
;                           ES:EDI      4k sample buffer (must be page-aligned)
;
;           RETURNS:        EDX:EAX     Position at end of sample
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

read_adc_chan_name DB 'Read Adc Channel',0

read_adc_chan       Proc far
    push ds
    push fs
    push ebx
    push ecx
;
    mov ax,ADC_HANDLE
    DerefHandle
    jc racDone
;
    mov ds,[ebx].ch_sel
    mov eax,anio_signal_sel
    mov fs,eax
;
    mov ebx,es
    GetSelectorBaseSize
    add edx,edi
;
    mov eax,ds:ss_curr_pos
    or eax,ds:ss_phys
    mov ebx,ds:ss_phys+4
    or ax,867h
    SetPageEntry
;
    mov eax,ds:ss_curr_pos
    mov ebx,ds:ss_bar_offset
    mov fs:[ebx].sbe_send_pos,eax
;
    add eax,1000h
    and eax,1FFFFFh
    mov ds:ss_curr_pos,eax
;
    shr eax,12
    shl eax,2
    mov eax,ds:[eax].ss_time_arr
    mov edx,ds:ss_curr_time+4
    cmp eax,ds:ss_curr_time
    jae racOvDone

racOv:
    inc edx
    mov ds:ss_curr_time+4,edx

racOvDone:
    mov ds:ss_curr_time,eax   
    clc

racDone:
    pop ecx
    pop ebx
    pop fs
    pop ds
    ret
read_adc_chan       Endp
    
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           StartWaitForAdc
;
;           DESCRIPTION:    Start a wait for ADC
;
;           PARAMETERS      ES      Wait object
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

start_wait_for_adc      PROC far
    push ds
    push fs
    push eax
    push ebx
;
    mov bx,es:cw_handle
    mov ax,ADC_HANDLE
    DerefHandle
    jc start_wait_for_done
;
    mov ds,[ebx].ch_sel
    mov eax,anio_signal_sel
    mov fs,eax
;
    mov ds:ss_wait_obj,es
    mov eax,ds:ss_curr_pos
    mov ebx,ds:ss_bar_offset
    mov ebx,fs:[ebx].sbe_rec_pos
    and bx,0F000h
    cmp eax,ebx
    je start_wait_for_done
;
    mov ds:ss_wait_obj,0
    SignalWait

start_wait_for_done:
    pop ebx
    pop eax
    pop fs
    pop ds
    ret
start_wait_for_adc Endp
    
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           StopWaitForAdc
;
;           DESCRIPTION:    Stop a wait for ADC
;
;           PARAMETERS:     ES      Wait object
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

stop_wait_for_adc       PROC far
    push ds
    push ax
    push ebx
;
    mov bx,es:cw_handle
    mov ax,ADC_HANDLE
    DerefHandle
    jc stop_wait_done
;
    mov ds,[ebx].ch_sel
    mov ds:ss_wait_obj,0

stop_wait_done:
    pop ebx
    pop ax
    pop ds
    ret
stop_wait_for_adc Endp
    
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           ClearAdc
;
;           DESCRIPTION:    Clear ADC
;
;           PARAMETERS:     ES      Wait object
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

clear_adc       PROC far
    ret
clear_adc Endp
    
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           IsAdcIdle
;
;           DESCRIPTION:    Check if ADC is idle
;
;           PARAMETERS:     ES      Wait object
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

is_adc_idle     PROC far
    push ds
    push fs
    push eax
    push ebx
;
    mov bx,es:cw_handle
    mov ax,ADC_HANDLE
    DerefHandle
    jc is_idle_done
;
    mov eax,anio_signal_sel
    mov fs,eax
    mov ds,[ebx].ch_sel
;
    mov eax,ds:ss_curr_pos
    mov ebx,ds:ss_bar_offset
    mov ebx,fs:[ebx].sbe_rec_pos
    and bx,0F000h
    cmp eax,ebx
    clc
    je is_idle_done
;
    stc

is_idle_done:
    pop ebx
    pop eax
    pop fs
    pop ds
    ret
is_adc_idle Endp
    
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           AddWaitForAdcChan
;
;           DESCRIPTION:    Add a wait for ADC 
;
;           PARAMETERS:         AX      Channel handle
;                               BX      Wait handle
;                               ECX     Signalled ID
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

add_wait_for_adc_chan_name   DB 'Add Wait For ADC Channel',0

add_wait_tab:
aw0 DD OFFSET start_wait_for_adc,   SEG code
aw1 DD OFFSET stop_wait_for_adc,    SEG code
aw2 DD OFFSET clear_adc,            SEG code
aw3 DD OFFSET is_adc_idle,          SEG code

add_wait_for_adc_chan    PROC far
    push ds
    push es
    push eax
    push edi
;
    push ax
    mov ax,cs
    mov es,ax
    mov ax,SIZE chan_wait_header - SIZE wait_obj_header
    mov edi,OFFSET add_wait_tab
    AddWait
    pop ax
    jc add_wait_done
;
    mov es:cw_handle,ax

add_wait_done:
    pop edi
    pop eax
    pop es
    pop ds
    ret
add_wait_for_adc_chan    ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           FreqInt
;
;           DESCRIPTION:    Freq interrupt
;
;           PARAMETERS:     DS    Channel
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

FreqInt Proc far
    mov eax,anio_signal_sel
    mov es,eax
    mov ebx,ds:ss_bar_offset
    mov eax,es:[ebx].sbe_run
    test al,1
    jz fiSignal
;
    mov eax,es:[ebx].sbe_timestamp
    mov edi,es:[ebx].sbe_rec_pos
    shr edi,12
    and edi,01FFh
    shl edi,2
    mov ds:[edi].ss_time_arr,eax
;
    lock inc ds:ss_ints

fiSignal:
    mov ax,ds:ss_wait_obj
    or ax,ax
    jz fiDone
;
    mov es,ax
    SignalWait

fiDone:
    ret
FreqInt       Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       
;
;           NAME:           AddChannel
;
;           DESCRIPTION:    Add channel
;
;           PARAMETERS:     DS    Data sel
;                           BH    Bus
;                           BL    Device
;                           CH    Function
;                           ES    Selector for message entries
;                           DL    Channel #
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

AddChannel Proc near
    push ds
    push esi
    push edi
;
    movzx si,dl
    add si,si
;
    push es
    push ebx
    push ecx
;
    mov cx,1
    mov al,10h
    AllocateInts
    jnc acOk
;
    mov ds:[si].chan_sel_arr,0
;
    pop ecx
    pop ebx
    pop es
    jmp acDone

acOk:
    push eax
;
    mov eax,SIZE chan_seg
    AllocateSmallGlobalMem
    mov ds:[si].chan_sel_arr,es
;
    mov es:ss_id,dl
    mov es:ss_ints,0
    mov es:ss_wait_obj,0
;
    Allocate2MPhysical64
    mov es:ss_phys,eax
    mov es:ss_phys+4,ebx
;
    pop eax
;
    mov di,es
    mov ds,di
    mov di,cs
    mov es,di
    mov edi,OFFSET FreqInt
    RequestMsiHandler
;
    pop ecx
    pop ebx
    pop es
    SetupPciMsiXEntry

acDone:
    pop edi
    pop esi
    pop ds
    ret
AddChannel Endp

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
pci01   DW 10EEh, 0AACDh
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
    mov cl,PCI_command_reg
    ReadPciWord
    or al,PCI_command_busmstr
    WritePciWord
;
    cmp ds:dev_id,0AACCh
    je InitPciRaw

InitPciFreq:
    GetPciMsiX
    jc InitPciDone
;
    EnablePciMsiX
;
    movzx cx,dl
    xor dl,dl

InitPciMsiXLoop:
    call AddChannel
    inc dl
    loop InitPciMsiXLoop
;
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
    mov edi,OFFSET delete_handle
    mov ax,ADC_HANDLE
    RegisterHandle
;
    mov esi,OFFSET add_wait_for_adc_chan
    mov edi,OFFSET add_wait_for_adc_chan_name
    xor dx,dx
    mov ax,add_wait_for_adc_chan_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET open_adc_chan
    mov edi,OFFSET open_adc_chan_name
    xor dx,dx
    mov ax,open_adc_chan_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET close_adc_chan
    mov edi,OFFSET close_adc_chan_name
    xor dx,dx
    mov ax,close_adc_chan_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET get_adc_chan_pos
    mov edi,OFFSET get_adc_chan_pos_name
    xor dx,dx
    mov ax,get_adc_chan_pos_nr
    RegisterBimodalUserGate
;
    mov esi,OFFSET read_adc_chan
    mov edi,OFFSET read_adc_chan_name
    xor dx,dx
    mov ax,read_adc_chan_nr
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
