/*#######################################################################
# RDOS operating system
# Copyright (C) 1988-2020, Leif Ekblad
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 2 of the License, or
# (at your option) any later version. The only exception to this rule
# is for commercial usage in embedded systems. For information on
# usage in commercial embedded systems, contact embedded@rdos.net
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program; if not, write to the Free Software
# Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
#
# The author of this program may be contacted at leif@rdos.net
#
# sin.h
# Low level sin functions
#
########################################################################*/

#ifndef _SIN_H
#define _SIN_H

#ifdef __cplusplus
extern "C" {
#endif

int GetSin(int phase);
#pragma aux GetSin parm routine [eax] value [eax]

int CalcSin(int *data, int size, int phase, int incr);
#pragma aux CalcSin parm routine [esi] [ecx] [ebx] [edi] value [eax]

int CalcCos(int *data, int size, int phase, int incr);
#pragma aux CalcCos parm routine [esi] [ecx] [ebx] [edi] value [eax]

unsigned int CalcMse(int *data, int size, int amp, int phase, int incr);
#pragma aux CalcMse parm routine [esi] [ecx] [eax] [ebx] [edi] value [eax]

unsigned int CalcAmMse(int *data, int size, int *amp, int phase, int incr);
#pragma aux CalcAmMse parm routine [esi] [ecx] [eax] [ebx] [edi] value [eax]

unsigned int CalcFmMse(int *data, int size, int *amp, int *perr, int iphase, int incr);
#pragma aux CalcFmMse parm routine [esi] [ecx] [eax] [edi] [ebx] [edx] value [eax]

unsigned int CalcSignalMse(int *data1, int *data2, int size);
#pragma aux CalcSignalMse parm routine [esi] [edi] [ecx] value [eax]

#ifdef __cplusplus
}
#endif

#endif
