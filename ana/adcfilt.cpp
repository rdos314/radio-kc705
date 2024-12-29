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
# adcfilt.cpp
# ADC filter class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "adcfilt.h"

/*##########################################################################
#
#   Name       : TAdcFilter::TAdcFilter
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcFilter::TAdcFilter(int index, int freq[11], int periods)
{
    int i;
    char str[40];

    FPeriods = periods;

    for (i = 0; i < 11; i++)
        FFreqArr[i] = freq[i];

    FBusy = false;

    sprintf(str, "Adc Filter %d", index);
    Start(str, 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcFilter::~TAdcFilter
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcFilter::~TAdcFilter()
{
}

/*##########################################################################
#
#   Name       : TAdcFilter::Get
#
#   Purpose....: Get entry buff
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
struct TAdcAnaEntry *TAdcFilter::Get()
{
    if (FBusy)
        return 0;
    else
        return &FCurr;
}

/*##########################################################################
#
#   Name       : TAdcFilter::Post
#
#   Purpose....: Post data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcFilter::Post()
{
    FBusy = true;
}

/*##########################################################################
#
#   Name       : TAdcAna::HandleData
#
#   Purpose....: Handle data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcFilter::HandleData(struct TAdcAnaEntry *entry)
{
    int chan;
    int i;
    int count;
    struct TAdcChanAnaData *cdata;
    struct TAdcAnaData *data;
    int lsum;
    int psum;
    int val;
    short int ref;
    short int diff;
    int level[11];
    int phase[11];

    for (chan = 0; chan < 11; chan++)
    {
        cdata = entry->Chan + chan;
        count = cdata->Count;
        data = cdata->Data;
        lsum = 0;
        psum = 0;

        ref = data->Phase[0];

        for (i = 0; i < count; i++)
        {
            lsum += data->Level;

            diff = data->Phase[0];
            val = diff;
            diff = diff - ref;
            if (diff > 0x4000)
                val -= 0x10000;

            if (diff < -0x4000)
                val -= 0x10000;

            psum += val;

            diff = data->Phase[1];
            val = diff;
            diff = diff - ref;
            if (diff > 0x4000)
                val -= 0x10000;

            if (diff < -0x4000)
                val -= 0x10000;

            psum += val;
        }

        level[chan] = lsum / count;
        phase[chan] = psum / count / 2;
    }
}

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
#   Name       : TAdcFilter::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcFilter::Execute()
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
