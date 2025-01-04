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
#include "adcraw.h"
#include "adcfilt.h"

/*##########################################################################
#
#   Name       : MergeThread
#
#   Purpose....: Merge thread startup
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
static void MergeThread(void *ptr)
{
    ((TAdcAna *)ptr)->MergeThread();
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
TAdcAna::TAdcAna()
{
    int i;

    FFilterCount = 0;
    FCurrFilter = 0;

    for (i = 0; i < 11; i++)
        FRawChanArr[i] = 0;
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
        if (FRawChanArr[i])
            delete FRawChanArr[i];

    for (i = 0; i < FFilterCount; i++)
        delete FFilterArr[i];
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
    TAdcRawChan *raw = new TAdcRawChan(chan, freq, periods);
    FRawChanArr[chan] = raw;
}

/*##########################################################################
#
#   Name       : TAdcAna::AddFilter
#
#   Purpose....: Add filter
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::AddFilter()
{
    TAdcFilter *filter = new TAdcFilter(FFilterCount, FFreqArr, FPeriods);
    FFilterArr[FFilterCount] = filter;
    FFilterCount++;
}

/*##########################################################################
#
#   Name       : TAdcAna::StartUp
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::StartUp(int StartFreq, int Incr, int Periods)
{
    int i;

    FPeriods = Periods;

    for (i = 0; i < 11; i++)
        FFreqArr[i] = StartFreq + i * Incr;

    Start("Adc IRQ", 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcAna::GetStart
#
#   Purpose....: Get start of all channels
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::GetStart()
{
    long long pos;
    long long curr;
    long long sum;
    int i;
    TAdcRawChan *chan = FRawChanArr[0];

    chan->Move(1);
    pos = chan->GetCurrTime();

    for (i = 1; i < 11; i++)
    {
        chan = FRawChanArr[i];
        chan->Move(1);
        curr = chan->GetCurrTime();
        if (curr > pos)
            pos = curr;
    }

    for (i = 0; i < 11; i++)
    {
        chan = FRawChanArr[i];
        chan->MoveToTime(pos);
    }

    sum = 0;

    for (i = 0; i < 11; i++)
    {
        chan = FRawChanArr[i];
        curr = chan->GetCurrTime();
        sum += curr;
    }

    FCurrTime = sum / 11;
}

/*##########################################################################
#
#   Name       : TAdcAna::ProcessData
#
#   Purpose....: Process data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::ProcessData()
{
    bool skip = false;
    int i;
    int filter;
    int size;
    long long time;
    static struct TAdcAnaEntry def_entry;
    struct TAdcAnaEntry *entry = 0;
    TAdcRawChan *chan = FRawChanArr[5];

    time = chan->PeekTime(FILT_AVG_COUNT);

    for (filter = 0; filter < FFilterCount; filter++)
    {
        entry = FFilterArr[filter]->Get();
        if (entry)
        {
            entry->time = FCurrTime;
            break;
        }
    }

    for (i = 0; i < 11; i++)
    {
        chan = FRawChanArr[i];
        if (entry)
        {
            size = chan->GetData(time, entry->Chan[i].Data, 2 * FILT_AVG_COUNT);
            entry->Chan[i].Count = size;
        }
        else
            size = chan->GetData(time, def_entry.Chan[i].Data, 2 * FILT_AVG_COUNT);

        if (size < FILT_AVG_COUNT / 2 || size > 3 * FILT_AVG_COUNT / 2)
        {
            if (size == 0)
            {
                if (i)
                {
                    if (!skip)
                        RdosWriteChar('0' + (char)i);
                }
                else
                    skip = true;
            }
            else
                printf("Wrong size: %d\r\n", size);
        }

        FSizeArr[i] = size;
        chan->Skip(size / 2);
    }

    if (skip)
        RdosWriteChar('.');

    if (entry && !skip)
        FFilterArr[filter]->Post();
}

/*##########################################################################
#
#   Name       : TAdcAna::Advance
#
#   Purpose....: Advance channels
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Advance()
{
    long long curr;
    long long sum;
    int i;
    TAdcRawChan *chan;

    sum = 0;

    for (i = 0; i < 11; i++)
    {
        chan = FRawChanArr[i];
        curr = chan->GetCurrTime();
        sum += curr;
    }

    FCurrTime = sum / 11;
}

/*##########################################################################
#
#   Name       : TAdcAna::MergeThread
#
#   Purpose....: Merge thread
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::MergeThread()
{
    RdosMoveToNewCore();

    GetStart();

    for (;;)
    {
        ProcessData();
        Advance();
    }
}

/*##########################################################################
#
#   Name       : TAdcAna::Execute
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
    int i;
    TAdcRawChan *chan;
    long long pos;
    long long diff;

    RdosMoveToNewCore();

    for (i = 0; i < 11; i++)
    {
        RdosWaitMilli(100);
        Add(i, FFreqArr[i], FPeriods);
    }

/*
    RdosWaitMilli(250);
    RdosStartAdc();

    for (i = 0; i < 11; i++)
    {
        chan = FRawChanArr[i];
        chan->Prepare();
    }
*/

    for (;;)
        RdosWaitMilli(100);

    pos =  RdosGetAdcChannelCurrPos(0);
    RdosWaitMilli(100);
    diff = RdosGetAdcChannelCurrPos(0) - pos;
    pos += diff;

    for (i = 0; i < 11; i++)
    {
        chan = FRawChanArr[i];
        chan->StartUp(pos);
    }

    for (i = 0; i < 4; i++)
        AddFilter();

    RdosCreateThread(::MergeThread, "Adc Merge", this, 0x40000);

    for (;;)
        RdosWaitMilli(100);
}
