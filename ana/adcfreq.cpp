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

/*##################  TAdcFreq::CalcNorm ##########################
*   Purpose....: Calculate normal distribution                                                                   #
*   In params..: *                                                          #
*   Out params.: *                                                          #
*   Returns....: *                                                          #
*   Created....: 96-11-20 le                                                #
*##########################################################################*/
double TAdcFreq::CalcNorm(double x, double u, double sd)
{
    double temp;

    temp = (x - u) / sd;
    temp = -0.5 * temp * temp;
    temp = exp(temp);

    return temp;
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
    double k;
    double f;
    double f0 = (double)freq;
    double period = (double)FPeriods;
    double val[11];

    for (k = 0.5; k < 2.0; k*=1.1)
    {
        for (i = 0; i < 11; i++)
        {
            f = (double)FFreqArr[i];
            val[i] = CalcNorm(f0, f, k * f / period);
            val[i] = (double)entry->Level[i] / val[i];
        }
    }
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

    freq = CalcFreq(entry);
    CheckAmp(entry, freq);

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
