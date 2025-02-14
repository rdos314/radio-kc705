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

#define SPEED_OF_LIGHT  299792458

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

    FSdFact = 0.9 * (long double)Periods;

    FPeriods = Periods;
    FIncr = Incr;
    FDrift = 1.0 / (long double)Periods / 32768.0;
    FStartFreq = (long double)StartFreq;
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
int TAdcAna::GetPhase(int chan, struct TFilterData *data)
{
    int i;
    int sum = 0;
    int count = data->SizeArr[chan];
    struct TFilterEntry *e = data->EntryArr[chan];


    for (i = 0; i < count; i++)
    {
        sum += e->Phase[0] + e->Phase[1];
        e++;
    }

    return sum / 2 / count;
}

/*##########################################################################
#
#   Name       : TAdcAna::GetMultiPhase
#
#   Purpose....: Get phase, multiperiod compensation
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TAdcAna::GetMultiPhase(int chan, struct TFilterData *data)
{
    int i;
    int sum = 0;
    int count = data->SizeArr[chan];
    struct TFilterEntry *e = data->EntryArr[chan];
    int rphase = e->Phase[0];
    int phase;
    int diff;

    for (i = 0; i < count; i++)
    {
        phase = e->Phase[0];
        diff = phase - rphase;
        if (diff > 32768)
            phase -= 65536;

        if (diff < -32768)
            phase += 65536;

        sum += phase;

        phase = e->Phase[1];
        diff = phase - rphase;
        if (diff > 32768)
            phase -= 65536;

        if (diff < -32768)
            phase += 65536;

        sum += phase;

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
bool TAdcAna::GetOptChan(struct TFilterData *data)
{
    int i;
    int phase;
    int low_phase;
    int high_phase;
    long double val;
    long double low_val;
    long double high_val;
    long double base_freq;
    long double freq;
    int chan;
    short int *amp_ptr = data->LevelArr;
    short int max_val = *amp_ptr;

    chan = 0;

    for (i = 1; i < 11; i++)
    {
        amp_ptr++;

        if (*amp_ptr > max_val)
        {
            chan = i;
            max_val = *amp_ptr;
        }
    }

    if (max_val)
    {
        switch (chan)
        {
            case 0:
                low_phase = GetPhase(0, data);
                high_phase = GetPhase(1, data);
                break;

            case 10:
                chan = 9;
                low_phase = GetPhase(9, data);
                high_phase = GetPhase(10, data);
                break;

            default:
                phase = GetPhase(chan, data);
                if (phase > 0)
                {
                    low_phase = phase;
                    high_phase = GetPhase(chan + 1, data);
                }
                else
                {
                    chan--;
                    high_phase = phase;
                    low_phase = GetPhase(chan, data);
                }
                break;
        }

        base_freq = (long double)FFreqArr[chan];
        low_val = (long double)low_phase * FDrift;
        low_val = low_val * base_freq;

        high_val = (long double)high_phase * FDrift;
        high_val = FChanDiff + high_val * (base_freq + FChanDiff);

        freq = base_freq + (low_val + high_val) / 2.0;

        val = (freq - FStartFreq) / FChanDiff;
        FOptChan = (int)(val + 0.5);

        FCurrFreq = (int)freq;

        if (FOptChan >= 0 && FOptChan <= 10)
            return true;
        else
            return false;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : TAdcAna::GetMultiOptChan
#
#   Purpose....: Get best chan, multiperiod compensation

#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcAna::GetMultiOptChan(struct TFilterData *data)
{
    int i;
    int j;
    bool done;
    int phase;
    int low_phase;
    int high_phase;
    long double val;
    long double low_val;
    long double high_val;
    long double v1, v2;
    long double base_freq;
    long double freq;
    int chan;
    short int *amp_ptr = data->LevelArr;
    short int max_val = *amp_ptr;

    chan = 0;

    for (i = 1; i < 11; i++)
    {
        amp_ptr++;

        if (*amp_ptr > max_val)
        {
            chan = i;
            max_val = *amp_ptr;
        }
    }

    if (max_val)
    {
        switch (chan)
        {
            case 0:
                low_phase = GetMultiPhase(0, data);
                high_phase = GetMultiPhase(1, data);
                break;

            case 10:
                chan = 9;
                low_phase = GetMultiPhase(9, data);
                high_phase = GetMultiPhase(10, data);
                break;

            default:
                if (data->LevelArr[chan + 1] < data->LevelArr[chan - 1])
                    chan--;

                low_phase = GetMultiPhase(chan, data);
                high_phase = GetMultiPhase(chan + 1, data);
                break;
        }

        base_freq = (long double)FFreqArr[chan];
        low_val = (long double)low_phase * FDrift;
        high_val = (long double)high_phase * FDrift;

        done = false;
        for (i = 0; i <= 10 && !done; i++)
        {
            for (j = 0; j <= 10 && !done; j++)
            {
                v1 = low_val + (long double)(i << 16) * FDrift;
                v1 = v1 * base_freq;
                v2 = high_val + (long double)(j << 16) * FDrift;
                v2 = FChanDiff + v2 * (base_freq + FChanDiff);

                if (v2 > v1)
                    val = v2 - v1;
                else
                    val = v1 - v2;

                if (val < FChanDiff)
                    done = true;
            }
        }

        if (done)
        {
            freq = base_freq + (v1 + v2) / 2.0;

            val = (freq - FStartFreq) / FChanDiff;
            FOptChan = (int)(val + 0.5);

            FCurrFreq = (int)freq;

            if (FOptChan >= 0 && FOptChan <= 10)
                return true;
            else
                return false;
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
    long double f = (long double)chan * FChanDiff + FStartFreq;

    q = FSdFact * (f - (long double)FCurrFreq) / f;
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
bool TAdcAna::CalcAmp(struct TFilterData *data)
{
    int chan;
    int amp;
    int diff;
    int sum = 0;
    long double arr[11];
    long double conv;
    long double level;
    short int *level_ptr;

    for (chan = 0; chan < 11; chan++)
        arr[chan] = CalcRelAmp(chan);

    chan = FOptChan;
    level = (long double)data->LevelArr[chan];
    conv = 1.0 / arr[chan];
    FCurrAmpComp = conv;
    conv = level * conv;
    FCurrAmp = (short int)(conv / 2.0);
    level_ptr = data->LevelArr;

    for (chan = 0; chan < 11; chan++)
    {
        amp = (int)(conv * arr[chan]);
        diff = *level_ptr - (short int)amp;
        if (diff > 0)
            *level_ptr = diff;
        else
            *level_ptr = 0;

        sum += diff * diff;

        level_ptr++;
    }

    sum = sum / 11;
    FLevelError = (int)sqrt(sum);

    return true;
}

/*##########################################################################
#
#   Name       : TAdcAna::FillUpData
#
#   Purpose....: Fill up data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::FillUpData(struct TFilterData *indata, struct TAnaData *outdata)
{
    struct TFilterEntry *ein;
    struct TAnaEntry *eout;
    int i;
    int count;
    long double freq;
    long double base_freq;
    long double val;
    int phase;

    outdata->Ns = indata->Time * 16 / 3;
    outdata->Freq = FCurrFreq;
    outdata->Amp = FCurrAmp;
    outdata->LevelError = FLevelError;

    count = indata->SizeArr[FOptChan];
    ein = indata->EntryArr[FOptChan];
    eout = outdata->EntryArr;
    base_freq = (long double)FFreqArr[FOptChan];

    outdata->Count = count;

    for (i = 0; i < count; i++)
    {
        val = (long double)ein->Amp[0] * FCurrAmpComp;
        eout->Amp[0] = (short int)val;

        val = (long double)ein->Amp[1] * FCurrAmpComp;
        eout->Amp[1] = (short int)val;

        eout->PhaseError = ein->Phase[1] - ein->Phase[0];

        phase = ein->Phase[0];
        phase += ein->Phase[1];
        phase = phase / 2;

        freq = (long double)phase * FDrift;
        freq *= base_freq;
        freq += base_freq;
        eout->Freq = (int)freq;

        phase = ein->PhaseDiff;
        val = (long double)phase / 65536.0;
        val = val / freq;
        val = SPEED_OF_LIGHT * val * 1000.0;
        eout->Distance = (int)val;

        ein++;
        eout++;
    }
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
    struct TAnaData outdata;

    if (FPeriods >= 25)
        ok = GetMultiOptChan(data);
    else
        ok = GetOptChan(data);

    if (ok)
        ok = CalcAmp(data);
    if (ok)
        FillUpData(data, &outdata);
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
