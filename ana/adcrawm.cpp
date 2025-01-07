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
# adcrm.cpp
# ADC raw merge class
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
#include "adcrawm.h"

static struct TAdcRaw Raw[11];
static struct TAdcRaw *FRaw = Raw;

/*##########################################################################
#
#   Name       : InitBuf
#
#   Purpose....: InitBuf
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
static void InitBuf()
{
    int i;
    struct TAdcRaw *raw = Raw;

    for (i = 0; i < 11; i++)
    {
       raw->ReadPos = 0;
       raw->WritePos = 0;
       raw->Data = (struct TAdcRawData *)RdosAllocateCircularBuffer(BUF_SIZE * sizeof(struct TAdcRawData));
       raw++;
   }
}

/*##########################################################################
#
#   Name       : Move
#
#   Purpose....: Move forward
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
static void Move(int index, int count)
{
    struct TAdcRaw *raw = Raw + index;
    raw->ReadPos = (raw->ReadPos + count) & BUF_MASK;
}

/*##########################################################################
#
#   Name       : PeekTime
#
#   Purpose....: Peek time ahead in stream
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
static long long PeekTime(int index, int count)
{
    struct TAdcRaw *raw = Raw + index;
    int pos = raw->ReadPos + count;
    return (raw->Data + pos)->time;
}

/*##########################################################################
#
#   Name       : GetData
#
#   Purpose....: Get data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
static int GetData(int index, long long time, struct TAdcAnaData *data, int maxcount)
{
    struct TAdcRaw *raw = Raw + index;
    struct TAdcRawData *src = raw->Data + raw->ReadPos;
    struct TAdcAnaData *dst = data;
    int count = 0;

    while (count < maxcount)
    {
        if (src->time >= time)
            break;

        dst->Amp[0] = src->Amp[0];
        dst->Amp[1] = src->Amp[1];
        dst->Phase[0] = src->Phase[0];
        dst->Phase[1] = src->Phase[1];
        dst->Level = src->Level;
        dst->Diff = src->Diff;

        src++;
        dst++;
        count++;
    }

    return count;
}

/*##########################################################################
#
#   Name       : TAdcRawMerge::TAdcRawMerge
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRawMerge::TAdcRawMerge()
{
    int i;

    FFilterCount = 0;
    FCurrFilter = 0;
    FStarted = false;
    InitBuf();

    for (i = 0; i < 11; i++)
        FRawChanArr[i] = 0;

    Start("Adc Raw Merge", 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcRawMerge::~TAdcRawMerge
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRawMerge::~TAdcRawMerge()
{
    int i;

    for (i = 0; i < FFilterCount; i++)
        delete FFilterArr[i];
}

/*##########################################################################
#
#   Name       : TAdcRawMerge::SetPeriods
#
#   Purpose....: Set periods
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawMerge::SetPeriods(int periods)
{
    FPeriods = periods;
}

/*##########################################################################
#
#   Name       : TAdcRawMerge::Add
#
#   Purpose....: Add channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRawChan *TAdcRawMerge::Add(int chan, int freq)
{
    TAdcRawChan *raw = new TAdcRawChan(chan, freq, FPeriods, FRaw + chan);

    FFreqArr[chan] = freq;
    FRawChanArr[chan] = raw;
    return raw;
}

/*##########################################################################
#
#   Name       : TAdcRawMerge::StartUp
#
#   Purpose....: Startup
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawMerge::StartUp(long long StartTime)
{
    FCurrTime = StartTime;
    FStarted = true;
}

/*##########################################################################
#
#   Name       : TAdcRawMerge::AddFilter
#
#   Purpose....: Add filter
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawMerge::AddFilter()
{
    TAdcFilter *filter = new TAdcFilter(FFilterCount, FFreqArr, FPeriods);
    FFilterArr[FFilterCount] = filter;
    FFilterCount++;
}

/*##########################################################################
#
#   Name       : TAdcRawMerge::ProcessData
#
#   Purpose....: Process data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawMerge::ProcessData()
{
    bool skip = false;
    int i;
    int filter;
    int size;
    static struct TAdcAnaEntry def_entry;
    struct TAdcAnaEntry *entry = 0;
    struct TAdcRaw *raw;

    FCurrTime = PeekTime(5, FILT_AVG_COUNT);

/*
    for (filter = 0; filter < FFilterCount; filter++)
    {
        entry = FFilterArr[filter]->Get();
        if (entry)
        {
            entry->time = FCurrTime;
            break;
        }
    }
*/

    raw = FRaw;

    for (i = 0; i < 11; i++)
    {
        if (entry)
        {
            size = GetData(i, FCurrTime, entry->Chan[i].Data, 2 * FILT_AVG_COUNT);
            entry->Chan[i].Count = size;
        }
        else
            size = GetData(i, FCurrTime, def_entry.Chan[i].Data, 2 * FILT_AVG_COUNT);

        Move(i, size / 2);

        raw++;
    }

    if (skip)
        RdosWriteChar('.');

    if (entry && !skip)
        FFilterArr[filter]->Post();
}

/*##########################################################################
#
#   Name       : TAdcRawMerge::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawMerge::Execute()
{
    int i;
    int counter = 0;

    RdosMoveToNewCore();

    for (i = 0; i < 4; i++)
        AddFilter();

    while (!FStarted)
        RdosWaitMilli(25);

    for (;;)
    {
        if (counter == 0)
        {
            for (i = 0; i < 11; i++)
                FRawChanArr[i]->WaitData(2 * 100 * FILT_AVG_COUNT);

            counter = 1;
        }
        else
            counter = (counter + 1) % 100;

        ProcessData();
    }
}
