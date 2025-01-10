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
# adcfreq.cpp
# ADC frequency determination class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "adcfreq.h"
#include "freqbuf.h"

/*##########################################################################
#
#   Name       : TAdcFreq::TAdcFreq
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcFreq::TAdcFreq(int freq[11], int periods)
{
    int i;

    FPeriods = periods;

    for (i = 0; i < 11; i++)
        FFreqArr[i] = freq[i];

    InitFreq(FPeriods, FFreqArr);

    FBusy = false;

    Start("Adc Freq", 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcFreq::~TAdcFreq
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcFreq::~TAdcFreq()
{
}

/*##########################################################################
#
#   Name       : TAdcFreq::Get
#
#   Purpose....: Get entry buff
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
struct TAdcMergeData *TAdcFreq::Get()
{
    if (FBusy)
        return 0;
    else
        return &FCurr;
}

/*##########################################################################
#
#   Name       : TAdcFreq::Post
#
#   Purpose....: Post data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcFreq::Post()
{
    FBusy = true;
}

/*##########################################################################
#
#   Name       : TAdcFreq::CalcPhase
#
#   Purpose....: Phase averages
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcFreq::CalcPhase(struct TAdcMergeChan *data, int mean[2])
{
    int i;
    int count = data->Count;
    struct TAdcMergeEntry *entry;
    int sum0, sum1;

    sum0 = 0;
    sum1 = 0;
    entry = data->Data;

    for (i = 0; i < count; i++)
    {
        sum0 += entry->Phase[0];
        sum1 += entry->Phase[1];
        entry++;
    }

    mean[0] = sum0 / count;
    mean[1] = sum1 / count;
}

/*##########################################################################
#
#   Name       : TAdcFreq::CalcFreq
#
#   Purpose....: Calc frequency
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TAdcFreq::CalcFreq(struct TAdcMergeData *entry)
{
    int phase[2];
    int avp;
    int val;
    long long lval;
    int chan;
    int rfreq;
    int freq[2];

    CalcPhase(&entry->Low, phase);

    avp = (phase[0] + phase[1]) / 2;

    chan = entry->Low.Chan;
    rfreq = FFreqArr[chan];
    lval = FPeriods / 2;
    lval = (long long)avp * (long long)rfreq / 0x10000LL / lval;
    val = (int)lval;
    freq[0] = rfreq + val;

    CalcPhase(&entry->High, phase);

    avp = (phase[0] + phase[1]) / 2;

    chan = entry->High.Chan;
    rfreq = FFreqArr[chan];
    lval = FPeriods / 2;
    lval = (long long)avp * (long long)rfreq / 0x10000LL / lval;
    val = (int)lval;
    freq[1] = rfreq + val;

    return (freq[0] + freq[1]) / 2;
}

/*##########################################################################
#
#   Name       : TAdcFreq::CheckAmp
#
#   Purpose....: Check amplitudes
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcFreq::CheckAmp(struct TAdcMergeData *entry, int freq)
{
    int i;
    int chan[2];
    int sd;
    double sum;
    double p;
    double temp;
    double amp;
    double f0 = (double)freq;
    double period = (double)FPeriods;
    double f;
    double flow, fhi;
    double val[2];
    double q[2];

    chan[0] = entry->Low.Chan;
    chan[1] = entry->High.Chan;

    flow = (double)FFreqArr[chan[0]];
    fhi = (double)FFreqArr[chan[1]];

    p = (f0 - flow) / (fhi - flow);

    for (i = 0; i < 2; i++)
    {
        f = (double)FFreqArr[chan[i]];
        temp = period * 3.1415926 * (f0 - f) / f / 4.0;
        temp = temp * temp;
        val[i] = exp(-temp);
    }

    q[0] = (double)entry->Level[chan[0]] / val[0];
    q[1] = (double)entry->Level[chan[1]] / val[1];

    amp = (1 - p) * q[0] + p * q[1];

    sum = 0.0;

    for (i = 0; i < 11; i++)
    {
        f = (double)FFreqArr[i];
        temp = period * 3.1415926 * (f0 - f) / f / 4.0;
        temp = temp * temp;
        temp = amp * exp(-temp);
        temp = temp - (double)entry->Level[i];
        sum += temp * temp;
    }

    temp = sum / 11.0;
    temp = sqrt(temp);

    sd = (int)temp;
}

/*##########################################################################
#
#   Name       : TAdcFreq::HandleData
#
#   Purpose....: Handle data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcFreq::HandleData(struct TAdcMergeData *entry)
{
    int freq;
    struct TAdcFreqData fdata;

    freq = CalcFreq(entry);
    CheckAmp(entry, freq);

    CalcFreqAmp(entry, &fdata, freq);
}

/*##########################################################################
#
#   Name       : TAdcFreq::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcFreq::Execute()
{
    RdosMoveToNewCore();

    while (FInstalled)
    {
        if (FBusy)
        {
            HandleData(&FCurr);
            FBusy = false;
        }
        else
            RdosWaitMilli(5);
    }
}
