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
# adcraw.cpp
# ADC raw thread class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "adcraw.h"
#include "adcana.h"

/*
bool TAdcRawNotify::AddData(int pos, int level)
{
    bool ok = true;

    if (FCount == 0)
    {
        FStartPos = pos;
        FAmpSum = 0;
    }

    if (FCount >= 0)
    {
        FAmpSum += level;
        FCount++;

        if (FCount == FSize)
        {
            FCount = 0;
            ok = FAna->Add(FStartPos, FAmpSum / FSize);
        }
    }
    else
        FCount++;

    return ok;
}

*/

/*##########################################################################
#
#   Name       : TAdcRawChan::TAdcRawChan
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRawChan::TAdcRawChan(int chan, int freq, int periods, int size)
{
    char str[40];

    SetupRaw(size);

    Freq = freq;
    Periods = periods;
    FHandle = RdosOpenAdcChannel(chan, freq, periods);
    FBuffer = (char *)RdosAllocateMem(0x1000);

    sprintf(str, "Ana %d", chan);
    Start(str, 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcRawChan::~TAdcRawChan
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRawChan::~TAdcRawChan()
{
    while (IsRunning())
        RdosWaitMilli(25);

    RdosFreeMem(FBuffer);
    RdosFreeMem(FRawData);
    RdosCloseAdcChannel(FHandle);
}

/*##########################################################################
#
#   Name       : TAdcRawChan::SetupRaw
#
#   Purpose....: Setup raw buffer
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::SetupRaw(int size)
{
    int entries = ANA_BUF_SIZE * size;
    int mask = 1;
    int alloc;

    while (entries)
    {
        mask = mask << 1;
        entries = entries >> 1;
    }

    FRawSize = mask;
    FRawMask = FRawSize - 1;
    FRawReadPos = 0;
    FRawWritePos = 0;

    alloc = sizeof(struct TAdcRawData) * mask;
    FRawData = (struct TAdcRawData *)RdosAllocateMem(alloc);

    FPrevPhase[0] = 0;
    FPrevPhase[1] = 0;
}

/*##########################################################################
#
#   Name       : TAdcRawChan::Run
#
#   Purpose....: Run
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::Run()
{
    FSignal.Signal();
}

/*##########################################################################
#
#   Name       : TAdcRawChan::AddData
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcRawChan::AddData(long long time, struct TAdcData *data)
{
    short int val1, val2;
    short int level;
    int pos = FRawWritePos;
    int npos = (pos + 1) & FRawMask;
    struct TAdcRawData *raw = FRawData + pos;

    if (npos == FRawReadPos)
        return false;

    raw->time = time;
    val1 = data->Amp[0];
    val2 = data->Amp[1];
    raw->Amp[0] = val1;
    raw->Amp[1] = val2;
    level = (val1 + val2) / 2;
    raw->Level = level;

    val1 = data->Phase[0];
    val2 = data->Phase[1];
    raw->Phase[0] = val1 - FPrevPhase[0];
    raw->Phase[1] = val2 - FPrevPhase[1];
    raw->Diff = val2 - val1;
    FPrevPhase[0] = val1;
    FPrevPhase[1] = val2;

    FRawWritePos = npos;

    return true;
}

/*##########################################################################
#
#   Name       : TAdcRawChan::GetTimebase
#
#   Purpose....: Get time-base
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::GetTimebase()
{
    int i;
    long long prev;
    long long curr;
    int diff;
    int sum;

    prev = RdosGetAdcChannelPos(FHandle);
    sum = 0;

    for (i = 0; i < 256; i++)
    {
        curr = RdosReadAdcChannel(FHandle, FBuffer);
        diff = (int)(curr - prev);
        sum += diff;
        prev = curr;
    }

    FTimeIncr = sum / 65536;
    FTimeRest = sum % 65536;

    sum = 0;
    FCurrTime = curr;
    FCurrRest = 0;

    for (i = 0; i < 256; i++)
    {

        curr = RdosReadAdcChannel(FHandle, FBuffer);

        FCurrTime += 256 * FTimeIncr;
        FCurrRest += 256 * FCurrRest;
        while (FCurrRest >= 256)
        {
            FCurrTime++;
            FCurrRest -= 256;
        }

        diff = (int)(curr - FCurrTime);
        sum += diff;
    }

    FCurrTime += sum / 256;    
}

/*##########################################################################
#
#   Name       : TAdcRawChan::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::Execute()
{
    bool ok;
    int i;
    long long pos;
    long long cpos;
    long long bpos;
    int incr;
    struct TAdcData *data;

    RdosMoveToNewCore();

    FSignal.WaitForever();

    bpos = RdosGetAdcChannelPos(FHandle);

    while (FInstalled)
    {
        pos = RdosReadAdcChannel(FHandle, FBuffer);
        cpos = bpos;
        incr = (int)((pos - cpos) / 256);
        data = (struct TAdcData *)FBuffer;

        for (i = 0; i < 256 && FInstalled; i++)
        {
            ok = AddData(cpos, data);

            if (!ok)
                FInstalled = false;

            data++;
            cpos += incr;
        }
        bpos = pos;
    }
}
