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
#include "adcrawm.h"
#include "freqbuf.h"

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
    struct TAdcMergeData data;

    FPeriods = Periods;
    FRawMerge.SetPeriods(Periods);

    for (i = 0; i < 11; i++)
        FFreqArr[i] = StartFreq + i * Incr;

    InitFreq(FPeriods, FFreqArr);

    data.Low.Chan = 1;
    data.High.Chan = 2;
    data.Level[1] = 1000;
    data.Level[2] = 2000;
    CalcFreqAmp(&data, 41100000);
    CalcFreqError(&data, 41100000);

    FFreqAna = new TAdcFreq(FFreqArr, FPeriods);
    FRawMerge.SetFreq(FFreqAna);

    RdosWaitMilli(50);

    Start("Adc IRQ", 0x4000);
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
void TAdcAna::Add(int chan, int freq)
{
    TAdcRawChan *raw = FRawMerge.Add(chan, freq);
    FRawChanArr[chan] = raw;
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
    long long pos[11];
    long long lpos;
    bool done;

    RdosMoveToNewCore();

    for (i = 0; i < 11; i++)
    {
        RdosWaitMilli(50);
        Add(i, FFreqArr[i]);
    }

    RdosWaitMilli(100);

    done = false;

    while (!done)
    {
        RdosWaitMilli(20);

        lpos = 0;

        for (i = 0; i < 11; i++)
        {
            chan = FRawChanArr[i];
            pos[i] =  chan->PeekTime();
            if (pos[i] > lpos)
                 lpos = pos[i];
        }

        lpos -= 0x80000000;

        done = true;

        for (i = 0; i < 11; i++)
        {
            if (pos[i] < lpos)
            {
                RdosAdjustAdcChannelTime(i, 1);
                done = false;
            }
        }
    }

    lpos += 0x80000000 + 250000000;

    FRawMerge.StartUp(lpos);

    for (i = 0; i < 11; i++)
    {
        chan = FRawChanArr[i];
        chan->StartUp(lpos);
    }

    for (;;)
    {
        RdosWaitMilli(100);

        for (i = 0; i < 11; i++)
        {
            chan = FRawChanArr[i];
            pos[i] =  chan->PeekTime();
        }
    }
}
