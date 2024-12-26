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
# adcana.cpp
# ADC ana class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "adcana.h"

/*##########################################################################
#
#   Name       : TAdcAnaNotify::TAdcAnaNotify
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAnaNotify::TAdcAnaNotify(TAdcAnaChan *ana, int size)
{
    FAna = ana;
    FSize = size;
    FCount = 0;
}

/*##########################################################################
#
#   Name       : TAdcAnaNotify::~TAdcAnaNotify
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAnaNotify::~TAdcAnaNotify()
{
}

/*##########################################################################
#
#   Name       : TAdcAnaNotify::GetSize
#
#   Purpose....: Get size
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TAdcAnaNotify::GetSize()
{
    return FSize;
}

/*##########################################################################
#
#   Name       : TAdcAnaNotify::Delay
#
#   Purpose....: Delay half a period
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAnaNotify::Delay()
{
    FCount = -FSize / 2;
}

/*##########################################################################
#
#   Name       : TAdcAnaNotify::Add
#
#   Purpose....: Add chan data entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcAnaNotify::Add()
{
    struct TAdcChanData *data = FAna->Get();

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
#   Name       : TAdcAnaNotify::AddData
#
#   Purpose....: Add new data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcAnaNotify::AddData(int pos, int level)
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
#   Name       : TAdcAnaChan::TAdcAnaChan
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAnaChan::TAdcAnaChan(int chan, int freq, int periods, int size)
 : Notify1(this, size),
   Notify2(this, size)
{
    SetupRaw(size);
    Notify2.Delay();
    Pos = 0;
    Freq = freq;
    Periods = periods;
    FAdc = new TAdcRawThread(chan);
    FHandle = RdosOpenAdcChannel(chan, freq, periods);
}

/*##########################################################################
#
#   Name       : TAdcAnaChan::~TAdcAnaChan
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAnaChan::~TAdcAnaChan()
{
    RdosFreeMem(FRawData);
    RdosCloseAdcChannel(FHandle);
}

/*##########################################################################
#
#   Name       : TAdcAnaChan::SetupRaw
#
#   Purpose....: Setup raw buffer
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAnaChan::SetupRaw(int size)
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
#   Name       : TAdcAnaChan::Run
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAnaChan::Run()
{
    FAdc->Run(FHandle, this);
}

/*##########################################################################
#
#   Name       : TAdcAnaChan::AddData
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcAnaChan::AddData(long long time, struct TAdcData *data)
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
#   Name       : TAdcAnaChan::Get
#
#   Purpose....: Get entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
struct TAdcChanData *TAdcAnaChan::Get()
{
    if (Pos < ANA_BUF_SIZE)
        return Data + Pos;
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TAdcAnaChan::Notify
#
#   Purpose....: Notify entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAnaChan::Notify()
{
    Pos++;
}

/*##########################################################################
#
#   Name       : TAdcAna::TAdcAna
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAna::TAdcAna(int size)
{
    int i;

    FSize = size;

    for (i = 0; i < 11; i++)
        FChanArr[i] = 0;
}

/*##########################################################################
#
#   Name       : TAdcAna::~TAdcAna
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAna::~TAdcAna()
{
    int i;

    for (i = 0; i < 11; i++)
        if (FChanArr[i])
            delete FChanArr[i];
}

/*##########################################################################
#
#   Name       : TAdcAna::Add
#
#   Purpose....: Add channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Add(int chan, int freq, int periods)
{
    FChanArr[chan] = new TAdcAnaChan(chan, freq, periods, FSize);
}

/*##########################################################################
#
#   Name       : TAdcAna::Run
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Run()
{
    int i;
    TAdcAnaChan *chan;

    for (i = 0; i < 11; i++)
    {
        chan = FChanArr[i];
        if (chan)
            chan->Run();
    }

    Execute();

//    Start("Ana", 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcAna::CalcFreq
#
#   Purpose....: Calculate frequency
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/

/*
int TAdcAna::CalcFreq(double Diff[11])
{
    double val;
    int f[11];
    int i;
    TAdcAnaChan *chan;
    int sum;

    for (i = 0; i < 11; i++)
    {
        chan = FChanArr[i];
        if (chan)
        {
            val = (double)chan->Periods / 2.0;
            val = Diff[i] / val;
            val *= (double)chan->Freq;
            f[i] = chan->Freq + (int)val;
        }
    }

    sum = 0;
    for (i = 0; i < 11; i++)
        sum += f[i];

    return sum / 11;
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::AnaTime
#
#   Purpose....: Ana time
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/

/*
void TAdcAna::AnaTime(long long time)
{
    int i;
    bool ok = true;
    TAdcAnaChan *chan;
    struct TAdcMeanData data;
    double Amp1[11];
    double Amp2[11];
    double Diff1[11];
    double Diff2[11];
    int f[2];

    for (i = 0; i < 11 && ok; i++)
    {
        chan = FChanArr[i];
        if (chan)
            ok = chan->GetTime(time, &data);
        else
            ok = false;

        if (ok)
        {
            Amp1[i] = (double)data.AmpMean[0] / 7300.0;  // should be 8192!
            Amp2[i] = (double)data.AmpMean[1] / 7300.0;  // should be 8192!
            Diff1[i] = (double)data.DiffMean[0] / 65536.0;
            Diff2[i] = (double)data.DiffMean[1] / 65536.0;
        }
    }

    if (ok)
    {
        f[0] = CalcFreq(Diff1);
        f[1] = CalcFreq(Diff2);
    }
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::Run
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Execute()
{
    for (;;)
    {
        RdosWaitMilli(50);
    }
}
