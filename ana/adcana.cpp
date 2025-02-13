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
#include "base.h"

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
TAdcAna::TAdcAna(int device)
{
    FDevice = device;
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
    int freq;
    long double sdfact;

    FSdFact = GetSdFact(Periods);

    FPeriods = Periods;
    FIncr = Incr;
    FStartFreq = (long double)FStartFreq;
    FChanDiff = (long double)Incr;

    for (i = 0; i < 11; i++)
    {
        freq = StartFreq + i * Incr;
        FFreqArr[i] = freq;
        RdosConfigAdcChannel(FDevice, i, freq, Periods);
    }

    Start("Adc IRQ", 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcAna::GetPhase
#
#   Purpose....: Get phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TAdcAna::GetPhase(int chan)
{
    int i;
    int sum = 0;
    int count = FCurrData->SizeArr[chan];
    struct TFilterEntry *e = FCurrData->EntryArr[chan];


    for (i = 0; i < count; i++)
    {
        sum += e->Phase[0] + e->Phase[1];
        e++;
    }

    return sum / 2 / count;
}

/*##########################################################################
#
#   Name       : TAdcAna::GetOptChan
#
#   Purpose....: Get best chan
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcAna::GetOptChan()
{
    int i;
    int phase;
    int low_phase;
    int high_phase;
    short int max_val = FCurrAmp[0];
    long double temp;

    FCurrChan = 0;

    for (i = 1; i < 11; i++)
    {
        if (FCurrAmp[i] > max_val)
        {
            FCurrChan = i;
            max_val = FCurrAmp[i];
        }
    }

    if (max_val)
    {
        switch (FCurrChan)
        {
            case 0:
                low_phase = GetPhase(0);
                high_phase = GetPhase(1);
                break;

            case 10:
                FCurrChan = 9;
                low_phase = GetPhase(9);
                high_phase = GetPhase(10);
                break;

            default:
                phase = GetPhase(FCurrChan);
                if (phase > 0)
                {
                    low_phase = phase;
                    high_phase = GetPhase(FCurrChan + 1);
                }
                else
                {
                    FCurrChan--;
                    high_phase = phase;
                    low_phase = GetPhase(FCurrChan);
                }
                break;
        }

        if (low_phase != high_phase)
        {
            FCurrCenter = (long double)low_phase / (long double)(low_phase - high_phase) + (long double)FCurrChan;
            FCurrFreq = FCurrCenter * FChanDiff + FStartFreq;
            return true;
        }
        else
            return false;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : TAdcAna::CalcRelAmp
#
#   Purpose....: Calc rel amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
long double TAdcAna::CalcRelAmp(int chan)
{
    long double q;

    q = FChanDiff * ((long double)chan - FCurrCenter) / FCurrFreq * FSdFact;
    q = exp(-q*q);
    return q;
}

/*##########################################################################
#
#   Name       : TAdcAna::CalcAmp
#
#   Purpose....: Calc amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcAna::CalcAmp()
{
    int chan;
    int amp;
    int sum = 0;
    long double low = CalcRelAmp(FCurrChan);
    long double high = CalcRelAmp(FCurrChan + 1);
    long double flow = (long double)FCurrAmp[FCurrChan] / low;
    long double fhigh = (long double)FCurrAmp[FCurrChan + 1] / high;

    FCurrAmpCorr = (flow + fhigh) / 2.0;

    for (chan = 0; chan < 11; chan++)
    {
        amp = (int)(FCurrAmpCorr * CalcRelAmp(chan));
        FCurrAmp[chan] -= (short int)amp;
        sum += amp * amp;
    }

    sum = sum / 11;

    FCurrAmpError = (int)sqrt((long double)sum);

    return true;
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
void TAdcAna::HandleData(struct TFilterData *data)
{
    bool ok;
    FCurrData = data;
    memcpy(FCurrAmp, data->LevelArr, 2 * 11);

    ok = GetOptChan();
    if (ok)
        ok = CalcAmp();
}

/*##########################################################################
#
#   Name       : TAdcAna::CheckData
#
#   Purpose....: Check data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::CheckData(struct TFilterData *data)
{
    int chan;
    int i;
    int count;
    struct TFilterEntry *e;
    int sum;
    int level;

    for (chan = 0; chan < 11; chan++)
    {
        count = data->SizeArr[chan];
        e = data->EntryArr[chan];
        sum = 0;

        for (i = 0; i < count; i++)
        {
           level = e->Amp[0] + e->Amp[1];
           sum += level;

           level = level / 2;

           if (level != e->Level)
               printf("Exp level: %d, FoundLevel: %d\r\n", level, (int)e->Level);

           e++;
        }

        level = sum / count;
        if (level != data->LevelArr[chan])
            printf("Exp level: %d, FoundLevel: %d\r\n", level, (int)data->LevelArr[chan]);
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
    struct TFilterData *data;

    RdosMoveToNewCore();

    RdosStartAdcFreq(0);

    for (;;)
    {
        data = (struct TFilterData *)RdosReadAdcFreq(FDevice);
        HandleData(data);
    }

}
