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

/*
void TAdcFreq::FixupPhases(struct TAdcChanAnaData *cdata)
{
    int i;
    int count = cdata->Count;
    struct TAdcAnaData *data = cdata->Data;
    int ref0, ref1;
    int diff;

    ref0 = data->Phase[0];
    ref1 = data->Phase[1];

    for (i = 0; i < count; i++)
    {
        diff = data->Phase[0] - ref0;
        if (diff > 0x8000)
            data->Phase[0] -= 0x10000;

        if (diff < -0x8000)
            data->Phase[0] += 0x10000;

        diff = data->Phase[1] - ref1;
        if (diff > 0x8000)
            data->Phase[1] -= 0x10000;

        if (diff < -0x8000)
            data->Phase[1] += 0x10000;

        data++;
    }
}

void TAdcFreq::CalcAmp(struct TAdcChanAnaData *cdata)
{
    int i;
    int count = cdata->Count;
    struct TAdcAnaData *data;
    int sum;
    int val;
    int avg;

    sum = 0;
    data = cdata->Data;

    for (i = 0; i < count; i++)
    {
        sum += data->Level;
        data++;
    }

    avg = sum / count;
    cdata->AmpMean = avg;

    sum = 0;
    data = cdata->Data;

    for (i = 0; i < count; i++)
    {
        val = data->Level - avg;
        sum += val * val;
        data++;
    }

    val = sum / (count - 1);
    cdata->AmpSd = (int)sqrt(val);
}

*/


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
double TAdcFreq::CalcNorm(double x, double u, double sd, double scale)
{
    double temp;

    temp = (x - u) / sd;
    temp = -0.5 * temp * temp;
    temp = exp(temp);
    temp = temp * scale;

    return temp;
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
