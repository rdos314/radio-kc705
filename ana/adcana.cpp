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
#   Name       : TAdcAnaChan::TAdcAnaChan
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAnaChan::TAdcAnaChan()
{
    Pos = 0;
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
}

/*##########################################################################
#
#   Name       : TAdcAnaChan::Add
#
#   Purpose....: Add chan data entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcAnaChan::Add(int pos, int level)
{
    struct TAdcChanData *data = 0;

    if (Pos < ANA_BUF_SIZE)
        data = Data + Pos;

    if (data)
    {
        data->StartPos = pos;
        data->Amp = level;
        Pos++;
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
    {
        FAnaChanArr[i] = 0;
        FRawChanArr[i] = 0;
    }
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
    {
        if (FAnaChanArr[i])
            delete FAnaChanArr[i];
        if (FRawChanArr[i])
            delete FRawChanArr[i];
    }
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
    TAdcAnaChan *ana = new TAdcAnaChan;
    TAdcRawChan *raw = new TAdcRawChan(ana, chan, freq, periods, FSize);

    FAnaChanArr[chan] = ana;
    FRawChanArr[chan] = raw;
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
    TAdcRawChan *chan;

    for (i = 0; i < 11; i++)
    {
        chan = FRawChanArr[i];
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
