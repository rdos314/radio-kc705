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


/*##########################################################################
#
#   Name       : TAdcRawNotify::TAdcRawNotify
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRawNotify::TAdcRawNotify(TAdcRawChan *ana, int size)
{
    FAna = ana;
    FSize = size;
    FCount = 0;
}

/*##########################################################################
#
#   Name       : TAdcRawNotify::~TAdcRawNotify
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRawNotify::~TAdcRawNotify()
{
}

/*##########################################################################
#
#   Name       : TAdcRawNotify::GetSize
#
#   Purpose....: Get size
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TAdcRawNotify::GetSize()
{
    return FSize;
}

/*##########################################################################
#
#   Name       : TAdcRawNotify::Delay
#
#   Purpose....: Delay half a period
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawNotify::Delay()
{
    FCount = -FSize / 2;
}

/*##########################################################################
#
#   Name       : TAdcRawNotify::Add
#
#   Purpose....: Add chan data entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcRawNotify::Add()
{
    struct TAdcRawChanData *data = FAna->Get();

    if (data)
    {
        data->StartPos = FStartPos;
        data->Amp = FAmpSum / FCount;
        FAna->Notify();
        FCount = 0;
        return true;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : TAdcRawNotify::AddData
#
#   Purpose....: Add new data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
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
            ok = Add();
    }
    else
        FCount++;

    return ok;
}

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
 : Notify1(this, size),
   Notify2(this, size)
{
    Notify2.Delay();
    Notify1.FCount--;
    Notify2.FCount--;

    SetupRaw(size);

    Pos = 0;
    Freq = freq;
    Periods = periods;
    FAdc = new TAdcRawThread(chan);
    FHandle = RdosOpenAdcChannel(chan, freq, periods);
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
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::Run()
{
    FAdc->Run(FHandle, this);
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
    bool ok;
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

    ok = Notify1.AddData(pos, level);
    if (ok)
        ok = Notify2.AddData(pos, level);

    FRawWritePos = npos;

    return ok;
}

/*##########################################################################
#
#   Name       : TAdcRawChan::Get
#
#   Purpose....: Get entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
struct TAdcRawChanData *TAdcRawChan::Get()
{
    if (Pos < ANA_BUF_SIZE)
        return Data + Pos;
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TAdcRawChan::Notify
#
#   Purpose....: Notify entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::Notify()
{
    Pos++;
}

/*##########################################################################
#
#   Name       : TAdcRawThread::TAdcRawThread
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRawThread::TAdcRawThread(int chan)
{
    char str[40];

    FChan = chan;

    sprintf(str, "Ana %d", chan);
    Start(str, 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcRawThread::~TAdcRawThread
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRawThread::~TAdcRawThread()
{
    while (IsRunning())
        RdosWaitMilli(25);
}

/*##########################################################################
#
#   Name       : TAdcRawThread::Run
#
#   Purpose....: Run
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawThread::Run(int handle, TAdcRawChan *ana)
{
    FAna = ana;
    FHandle = handle;
    FSignal.Signal();
}

/*##########################################################################
#
#   Name       : TAdcRawThread::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawThread::Execute()
{
    bool ok;
    int i;
    long long pos;
    long long cpos;
    int incr;
    char *buf = (char *)RdosAllocateMem(0x1000);
    struct TAdcData *data;

    RdosMoveToNewCore();

    FSignal.WaitForever();

    FTimePos = RdosGetAdcChannelPos(FHandle);

    while (FInstalled)
    {
        pos = RdosReadAdcChannel(FHandle, buf);
        cpos = FTimePos;
        incr = (int)((pos - cpos) / 256);
        data = (struct TAdcData *)buf;

        for (i = 0; i < 256 && FInstalled; i++)
        {
            ok = FAna->AddData(cpos, data);

            if (!ok)
                FInstalled = false;

            data++;
            cpos += incr;
        }
        FTimePos = pos;
    }

    RdosFreeMem(buf);
}
