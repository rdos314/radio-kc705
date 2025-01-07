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

#define BUF_SIZE 0x100000
#define BUF_MASK 0x0FFFFF
#define FILT_AVG_COUNT       16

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

struct TAdcRawData
{
    long long time;
    short int Amp[2];
    short int Phase[2];
    short int Level;
    short int Diff;
};

struct TAdcRaw
{
    int ReadPos;
    int WritePos;
    struct TAdcRawData *Data;
    short int PrevPhase[2];
};

struct TAdcAnaData
{
    short int Amp[2];
    int Phase[2];
    short int Level;
    short int Diff;
};

struct TAdcChanAnaData
{
    int Count;
    int AmpMean;
    int AmpSd;
    int PhaseMean[2];
    int PhaseSd[2];
    struct TAdcAnaData Data[2 * FILT_AVG_COUNT];
};

struct TAdcAnaEntry
{
    long long time;
    struct TAdcChanAnaData Chan[11];
};

#ifdef __cplusplus
extern "C" {
#endif

void InitBuf(int index);
#pragma aux InitBuf parm routine [ebx]

struct TAdcRaw *GetBuf(int index);
#pragma aux GetBuf parm routine [ebx] value [edx]

void MoveBuf(int index, int count);
#pragma aux MoveBuf parm routine [ebx] [ecx]

long long PeekBuf(int index, int count);
#pragma aux PeekBuf parm routine [ebx] [ecx] value [edx eax]

int ReadBuf(int index, long long time, struct TAdcAnaData *data, int maxcount);
#pragma aux ReadBuf parm routine [ebx] [edx eax] [edi] [ecx] value [ecx]

int WriteBuf(int index, long long time, struct TAdcData *data);
#pragma aux WriteBuf parm routine [ebx] [edx eax] [edi] value [eax]

#ifdef __cplusplus
}
#endif

#endif
