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
#include "adcfilt.h"
#include "adcana.h"


#define BUF_SIZE 0x20000
#define BUF_MASK 0x1FFFF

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
TAdcRawChan::TAdcRawChan(int chan, int freq, int periods)
{
    char str[40];

    Freq = freq;
    Periods = periods;

    FPreparing = false;
    FUp = false;
    FStarted = false;
    FSignalData = false;
    FRawData = 0;

    FChan = chan;

    FRawReadPos = 0;
    FRawWritePos = 0;
    FRawData = (struct TAdcRawData *)RdosAllocateMem(BUF_SIZE * sizeof(struct TAdcRawData));
    FRawReadPtr = FRawData;
    FRawWritePtr = FRawData;

    FPrevPhase[0] = 0;
    FPrevPhase[1] = 0;

    sprintf(str, "Adc Raw %d", chan);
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

    if (FRawData)
        RdosFreeMem(FRawData);

    if (FChan >= 0)
        RdosCloseAdcChannel(FChan);
}

/*##########################################################################
#
#   Name       : TAdcRawChan::Prepare
#
#   Purpose....: Prepare to start
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::Prepare()
{
    FPreparing = true;
    FStartSignal.Signal();
}

/*##########################################################################
#
#   Name       : TAdcRawChan::StartUp
#
#   Purpose....: Startup data collection
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::StartUp(long long pos)
{
    FStartTime = pos;
    FStarted = true;
}

/*##########################################################################
#
#   Name       : TAdcRawChan::IsUp
#
#   Purpose....: Wait for connection up
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcRawChan::WaitForUp()
{
    FUpSignal.WaitForever();

    return FUp;
}

/*##########################################################################
#
#   Name       : TAdcRawChan::WaitForData
#
#   Purpose....: Wait for data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::WaitForData()
{
    while (FRawReadPos == FRawWritePos)
    {
        FSignalData = true;
        FWaitSignal.WaitForever();
    }

    FSignalData = false;
}

/*##########################################################################
#
#   Name       : TAdcRawChan::GetCurrTime
#
#   Purpose....: Get time of current entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
long long TAdcRawChan::GetCurrTime()
{
    WaitForData();
    return FRawReadPtr->time;
}

/*##########################################################################
#
#   Name       : TAdcRawChan::Move
#
#   Purpose....: Move forward
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::Move(int count)
{
    int i;

    for (i = 0; i < count; i++)
    {
        WaitForData();

        FRawReadPos = (FRawReadPos + 1) & BUF_MASK;
        if (FRawReadPos)
            FRawReadPtr++;
        else
            FRawReadPtr = FRawData;
    }
}

/*##########################################################################
#
#   Name       : TAdcRawChan::Skip
#
#   Purpose....: Skip entries without checking for completion
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::Skip(int count)
{
    FRawReadPos = (FRawReadPos + count) & BUF_MASK;
    FRawReadPtr = FRawData + FRawReadPos;
}

/*##########################################################################
#
#   Name       : TAdcRawChan::MoveToTime
#
#   Purpose....: Move to time
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawChan::MoveToTime(long long time)
{
    for (;;)
    {
        WaitForData();

        if (FRawReadPtr->time >= time)
            break;
        else
        {
            FRawReadPos = (FRawReadPos + 1) & BUF_MASK;
            if (FRawReadPos)
                FRawReadPtr++;
            else
                FRawReadPtr = FRawData;
        }
    }
}

/*##########################################################################
#
#   Name       : TAdcRawChan::PeekTime
#
#   Purpose....: Peek time ahead in stream
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
long long TAdcRawChan::PeekTime(int count)
{
    int i;
    int pos = FRawReadPos;
    struct TAdcRawData *ptr = FRawReadPtr;

    for (i = 0; i < count; i++)
    {
        WaitForData();

        pos = (pos + 1) & BUF_MASK;
        if (pos)
            ptr++;
        else
            ptr = FRawData;
    }

    return ptr->time;
}

/*##########################################################################
#
#   Name       : TAdcRawChan::GetData
#
#   Purpose....: Get data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TAdcRawChan::GetData(long long time, struct TAdcAnaData *data, int maxcount)
{
    int pos = FRawReadPos;
    struct TAdcRawData *src = FRawReadPtr;
    struct TAdcAnaData *dst = data;
    int count = 0;

    while (count < maxcount)
    {
        WaitForData();

        if (src->time >= time)
            break;

        dst->Amp[0] = src->Amp[0];
        dst->Amp[1] = src->Amp[1];
        dst->Phase[0] = src->Phase[0];
        dst->Phase[1] = src->Phase[1];
        dst->Level = src->Level;
        dst->Diff = src->Diff;

        dst++;
        count++;

        pos = (pos + 1) & BUF_MASK;
        if (pos)
            src++;
        else
            src = FRawData;
    }

    return count;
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
bool TAdcRawChan::AddData(struct TAdcData *data)
{
    short int val1, val2;
    short int level;
    int pos = FRawWritePos;
    int npos = (pos + 1) & BUF_MASK;

    if (npos)
        FRawWritePtr++;
    else
        FRawWritePtr = FRawData;

    if (npos == FRawReadPos)
        return false;

    FRawWritePtr->time = FCurrTime;
    val1 = data->Amp[0];
    val2 = data->Amp[1];
    FRawWritePtr->Amp[0] = val1;
    FRawWritePtr->Amp[1] = val2;
    level = (val1 + val2) / 2;
    FRawWritePtr->Level = level;

    val1 = data->Phase[0];
    val2 = data->Phase[1];
    FRawWritePtr->Phase[0] = val1 - FPrevPhase[0];
    FRawWritePtr->Phase[1] = val2 - FPrevPhase[1];
    FRawWritePtr->Diff = val2 - val1;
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
void TAdcRawChan::GetTimebase(long long pos)
{
    int i;
    long long prev = pos;
    long long curr;
    int diff;
    int sum;

    sum = 0;

    for (i = 0; i < 256; i++)
    {
        RdosReadAdcChannel(FChan, &curr);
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
        RdosReadAdcChannel(FChan, &curr);

        FCurrTime += 256 * FTimeIncr;
        FCurrRest += 256 * FTimeRest;
        while (FCurrRest >= 65536)
        {
            FCurrTime++;
            FCurrRest -= 65536;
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
    bool ok = true;
    int i, j;
    long long curr;
    int diff;
    int sum;
    struct TAdcData *data;
    long long count = 0;

    RdosMoveToNewCore();

    if (!RdosOpenAdcChannel(FChan, Freq, Periods))
    {
        FChan = -1;
        return;
    }

    RdosWaitMilli(10);

    while (!FPreparing)
        FStartSignal.WaitForever();

    curr = RdosGetAdcChannelStartPos(FChan);

    FUp = true;
    FUpSignal.Signal();

    while (!FStarted)
        RdosReadAdcChannel(FChan, &curr);

    GetTimebase(curr);

    while (FStarted)
    {
        sum = 0;

        for (i = 0; i < 256 && FStarted; i++)
        {
            data = (struct TAdcData *)RdosReadAdcChannel(FChan, &curr);

            for (j = 0; j < 256 && FStarted; j++)
            {
                if (FPreparing)
                {
                    if (FCurrTime > FStartTime)
                        FPreparing = false;
                }
                else
                {
//                    FStarted = AddData(data);
                }

                FCurrTime += FTimeIncr;
                FCurrRest += FTimeRest;
                if (FCurrRest >= 65536)
                {
                    FCurrTime++;
                    FCurrRest -= 65536;
                }

                data++;
                count++;
            }

            diff = (int)(curr - FCurrTime);
            sum += diff;

            if (FSignalData)
                FWaitSignal.Signal();
        }

        diff = sum / 256;
        if (diff < 0)
            FCurrTime--;

        if (diff > 0)
            FCurrTime++;
    }

    FUp = false;

}
