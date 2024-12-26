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
TAdcAnaNotify::TAdcAnaNotify(TAdcAnaChan *ana, int chan, int size)
 : FData1(size),
   FData2(size)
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
#   Name       : TAdcAnaNotify::HandleMean
#
#   Purpose....: Handle mean calculation & notification
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcAnaNotify::HandleMean()
{
    struct TAdcMeanData *md = Get();

    if (md)
    {
        FData1.HandleAmp(md->AmpMean, md->AmpVar);
        FData2.HandleAmp(md->AmpMean+1, md->AmpVar+1);
        FData1.HandlePhase(md->DiffMean, md->DiffVar);
        FData2.HandlePhase(md->DiffMean+1, md->DiffVar+1);
        md->time = FTime;
        Notify();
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
bool TAdcAnaNotify::AddData(long long time, struct TAdcData *data)
{
    bool ok = true;

    if (FCount >= 0)
    {
        FData1.Amp[FCount] = data->Amp[0];
        FData2.Amp[FCount] = data->Amp[1];
        FData1.Phase[FCount] = data->Phase[0];
        FData2.Phase[FCount] = data->Phase[1];
        FCount++;

        if (2 * FCount == FSize)
            FTime = time;

        if (FCount == FSize)
            ok = HandleMean();
    }
    else
        FCount++;

    return ok;
}

/*##########################################################################
#
#   Name       : TAdcAnaNotify::Get
#
#   Purpose....: Get entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
struct TAdcMeanData *TAdcAnaNotify::Get()
{
    return FAna->Get();
}

/*##########################################################################
#
#   Name       : TAdcAnaNotify::Notify
#
#   Purpose....: Notify entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAnaNotify::Notify()
{
    FAna->Notify();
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
 : Notify1(this, chan, size),
   Notify2(this, chan, size)
{
    SetupRaw(size);
    Notify2.Delay();
    Pos = 0;
    Freq = freq;
    Periods = periods;
    FAdc = new TAdcThread(chan);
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
    FPrevPhase[0] = 0;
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
    raw->Level = (val1 + val2) / 2;

    val1 = data->Phase[0];
    val2 = data->Phase[1];
    raw->Phase[0] = val1 - FPrevPhase[0];
    raw->Phase[1] = val2 - FPrevPhase[1];
    raw->Diff = val2 - val1;
    FPrevPhase[0] = val1;
    FPrevPhase[1] = val2;

    ok = Notify1.AddData(time, data);
    if (ok)
        ok = Notify2.AddData(time, data);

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
struct TAdcMeanData *TAdcAnaChan::Get()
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
#   Name       : TAdcAnaChan::GetTime
#
#   Purpose....: Get time data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcAnaChan::GetTime(long long time, struct TAdcMeanData *data)
{
    int i = 0;
    int pos;
    int tdiff;
    int rdiff;
    int p0, p1;

    for (i = 0; i < Pos; i++)
    {
        if (Data[i].time > time)
        {
            pos = i;
            break;
        }
    }

    if (pos)
    {
        tdiff = (int)(Data[pos].time - Data[pos-1].time);
        rdiff = (int)(time - Data[pos-1].time);
        p0 = 100 * rdiff / tdiff;
        p1 = 100 - p0;

        data->time = time;
        data->AmpMean[0] = (p0 * Data[pos].AmpMean[0] + p1 * Data[pos-1].AmpMean[0]) / 100;
        data->AmpMean[1] = (p0 * Data[pos].AmpMean[1] + p1 * Data[pos-1].AmpMean[1]) / 100;
        data->AmpVar[0] = (p0 * Data[pos].AmpVar[0] + p1 * Data[pos-1].AmpVar[0]) / 100;
        data->AmpVar[1] = (p0 * Data[pos].AmpVar[1] + p1 * Data[pos-1].AmpVar[1]) / 100;
        data->DiffMean[0] = (p0 * Data[pos].DiffMean[0] + p1 * Data[pos-1].DiffMean[0]) / 100;
        data->DiffMean[1] = (p0 * Data[pos].DiffMean[1] + p1 * Data[pos-1].DiffMean[1]) / 100;
        data->DiffVar[0] = (p0 * Data[pos].DiffVar[0] + p1 * Data[pos-1].DiffVar[0]) / 100;
        data->DiffVar[1] = (p0 * Data[pos].DiffVar[1] + p1 * Data[pos-1].DiffVar[1]) / 100;
        return true;
    }
    else
        return false;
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
#   Name       : TAdcAna::GetStart
#
#   Purpose....: Get start point
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
long long TAdcAna::GetStart()
{
    int i;
    TAdcAnaChan *chan;
    long long time = 0;

    for (i = 0; i < 11; i++)
    {
        chan = FChanArr[i];
        if (chan)
            if (chan->Data[0].time > time)
                time = chan->Data[0].time;
    }

    return time;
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
    long long time;

    time = GetStart();
    AnaTime(time);

    for (;;)
    {
        RdosWaitMilli(50);
    }
}
