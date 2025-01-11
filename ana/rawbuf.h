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
# adcrawm.h
# ADC raw merge class
#
########################################################################*/

#ifndef _RAWBASE_H
#define _RAWBASE_H

#define FILT_AVG_COUNT       25

struct TPolar
{
    short int SinVal;
    short int CosVal;
};

struct TAdcData
{
    short int Amp[2];
    short int Phase[2];
    struct TPolar Polar[2];
};

struct TAdcMergeEntry
{
    short int Amp[2];
    short int Phase[2];
    short int PhaseDiff;
    short int Level;
};

struct TAdcMergeChan
{
    short int Chan;
    short int Count;
    struct TAdcMergeEntry Data[38];
};

struct TAdcMergeData
{
    long long Time;
    short int Level[11];
    struct TAdcMergeChan Low;
    struct TAdcMergeChan High;
};

#ifdef __cplusplus
extern "C" {
#endif

void InitRaw(int index);
#pragma aux InitRaw parm routine [ebx]

void SetupRaw(int freq, int periods);
#pragma aux SetupRaw parm routine [edx] [ecx]

void StartRaw(long long StartPos);
#pragma aux StartRaw parm routine [edx eax]

int CheckRaw(int index, int count);
#pragma aux CheckRaw parm routine [ebx] [ecx] value [eax]

void ReadRaw(struct TAdcMergeData *entry);
#pragma aux ReadRaw parm routine [edi]

int WriteRaw(int index, long long time, struct TAdcData *data);
#pragma aux WriteRaw parm routine [ebx] [edx eax] [esi] value [eax]

#ifdef __cplusplus
}
#endif

#endif
