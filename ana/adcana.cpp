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
#include "str.h"
#include "adcana.h"
#include "base.h"

#define SPEED_OF_LIGHT  299792458


double a1[] = {1.0, 1.7463519993160523, -0.8878253358347052};
double b1[] = {0.013220781647854075, 0.02644156329570815, 0.013220781647854075};

double a2[] = {1.0, 1.778494914214068, -0.896829078263865};
double b2[] = {0.25, -0.5, 0.25};

double a3[] = {1.0, 1.738358195434566, -0.9107073228623197};
double b3[] = {0.015625, 0.03125, 0.015625};

double a4[] = {1.0, 1.8311572862904428, -0.9309943657486258};
double b4[] = {0.25, -0.5, 0.25};

TIir::TIir(double ac[3], double bc[3])
{
    int i;

    for (i = 0; i < 3; i++)
    {
        x[i] = 0;
        y[i] = 0;

        a[i] = (int)(ac[i] * (double)0x40000);
        b[i] = (int)(bc[i] * (double)0x40000);
    }
}

TIir::~TIir()
{
}

int TIir::Add(int val)
{
    int acc;

    x[0] = val;

    acc = x[2] * b[2];
    acc += x[1] * b[1];
    acc += x[0] * b[0];

    x[2] = x[1];
    x[1] = x[0];

    acc += y[2] * a[2];
    acc += y[1] * a[1];

    acc = acc / 0x40000;

    y[2] = y[1];
    y[1] = acc;

    return acc;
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
TAdcAna::TAdcAna(int device)
 :  st1(a1, b1),
    st2(a2, b2),
    st3(a3, b3),
    st4(a4, b4)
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

    for (i = 0; i < 11; i++)
    {
        freq = StartFreq + i * Incr;
        FTimeArr[i] = RdosConfigAdcChannel(FDevice, i, freq, Periods);
    }

    Start("Adc IRQ", 0x4000);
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
    int i;
    int rval;
    int val;
    struct TFilterRaw *raw = data->RawArr;
    char str[30];
    double raw_sum = 0;
    double filt_sum = 0;
    TFile file("log.txt", 0);

    for (i = 0; i < 8128; i++)
    {
        if (data->UseA)
            rval = raw->AmpA;
        else
            rval = raw->AmpB;

        raw_sum += rval * rval;

        val = st1.Add(rval);
        val = st2.Add(val);
        val = st3.Add(val);
        val = st4.Add(val);

        filt_sum += val * val;

        raw++;
        sprintf(str, "%d: %d, %d\r\n", i, val, rval);

/*
        switch (i % 10)
        {
            case 0:
                sprintf(str, "%d: %d, ", i, val);
                break;

            case 9:
                sprintf(str, "%d\r\n", val);
                break;

            default:
                sprintf(str, "%d, ", val);
                break;
        }

*/
        file.Write(str, strlen(str));
    }

    raw_sum = raw_sum / 8128.0;
    raw_sum = sqrt(raw_sum);
    val = (int)raw_sum;
    sprintf(str, "\r\nRaw: %d\r\n", val);
    file.Write(str, strlen(str));

    filt_sum = filt_sum / 8128.0;
    filt_sum = sqrt(filt_sum);
    val = (int)filt_sum;
    sprintf(str, "Filt: %d\r\n", val);
    file.Write(str, strlen(str));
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


// this is only here for reference!


/*##########################################################################
#
#   Name       : TAdcAna::HandleBase
#
#   Purpose....: Handle base data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
void TAdcAna::HandleBase(struct TFilterData *indata, struct TAdcRawData *outdata)
{
    int chan;
    int count;
    int size;
    int i;
    int base_time;
    int rel_time;
    struct TFilterEntry *e;
    struct TAdcRawEntry *d = outdata->EntryArr;

    outdata->Ns = indata->Time * 16 / 3;

    for (chan = 0; chan < 11; chan++)
    {
        base_time = indata->TimeArr[chan] * 16 / 3;
        count = indata->SizeArr[chan];
        e = indata->EntryArr[chan];
        size = 0;

        outdata->EntryPtr[chan] = d;

        for (i = 0; i < count; i++)
        {
            rel_time = base_time + (2 * i * FTimeArr[chan]) / 3;

            if (rel_time >= 0)
            {
                if (e->Amp[0] >= FCutOff || e->Amp[1] >= FCutOff)
                {
                    memcpy(&d->Data, e, sizeof(struct TFilterEntry));
                    d->DiffTime = rel_time;
                    d++;
                    size++;
                }
            }
            e++;
        }

        d++;
        outdata->SizeArr[chan] = size;
    }
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::HandleExt
#
#   Purpose....: Handle ext data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
void TAdcAna::HandleExt(struct TFilterData *indata, struct TAdcRawData *outdata)
{
    int chan;
    int count;
    int base_time;
    int diff_time;
    struct TFilterEntry *e;
    struct TAdcRawEntry *d;

    for (chan = 0; chan < 11; chan++)
    {
        base_time = indata->TimeArr[chan] * 16 / 3;
        count = indata->SizeArr[chan];

        if (count)
        {
            if (base_time < 0)
            {
                e = indata->EntryArr[chan];

                if (e->Amp[0] >= FCutOff || e->Amp[1] >= FCutOff)
                {
                    d = outdata->EntryPtr[chan];
                    d += outdata->SizeArr[chan];

                    memcpy(&d->Data, e, sizeof(struct TFilterEntry));
                    diff_time = (int)(indata->Time * 16 / 3 - outdata->Ns);
                    d->DiffTime = diff_time + base_time;
                    outdata->SizeArr[chan]++;
                }
            }
        }
    }
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::CheckPost
#
#   Purpose....: Check for post
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
struct TAdcRawData *TAdcAna::CheckPost(struct TAdcRawData *outdata)
{
    int i;
    int count = 0;
    struct TAdcRawData *res = outdata;

    for (i = 0; i < 11; i++)
        if (outdata->SizeArr[i])
            count++;

    if (count >= 3)
    {
       FRaw->Post();
       res = FRaw->Get();
    }

    return res;
}

*/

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
/*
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
*/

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
/*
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
*/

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
/*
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
*/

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
/*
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
*/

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
/*
long double TAdcAna::CalcRelAmp(int chan)
{

    long double q;
    long double f = (long double)chan * FChanDiff + FStartFreq;

    q = FSdFact * (f - (long double)FCurrFreq) / f;
    q = exp(-q*q);
    return q;


    return 0;
}
*/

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
/*
bool TAdcAna::CalcAmp(struct TFilterData *data)
{
    int chan;
    int amp;
    int diff;
    int sum = 0;
    int i;
    int count;
    struct TFilterEntry *e;
    int a_sum = 0;
    int b_sum = 0;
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
    level_ptr = data->LevelArr;

    for (chan = 0; chan < 11; chan++)
    {
        amp = (int)(conv * arr[chan]);
        diff = *level_ptr - (short int)(amp + 0.5);
        if (diff > 0)
            *level_ptr = diff;
        else
            *level_ptr = 0;

        sum += diff * diff;

        level_ptr++;
    }

    sum = sum / 11;
    FLevelError = (int)sqrt(sum);

    count = data->SizeArr[FOptChan];
    e = data->EntryArr[FOptChan];

    for (i = 0; i < count; i++)
    {
        a_sum += e->Amp[0];
        b_sum += e->Amp[1];
        e++;
    }

    FCurrAmp[0] = a_sum / count;
    FCurrAmp[1] = b_sum / count;

    sum = (a_sum + b_sum) / 2 / count;

    if (sum / FLevelError < 2)
        return false;

    if (a_sum > 10 * b_sum || b_sum > 10 * a_sum)
        return false;
    else

        return true;
}
*/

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
/*
void TAdcAna::FillUpData(struct TFilterData *indata)
{

    struct TAnaData *outdata = FCurrAna;
    struct TFilterEntry *ein;
    struct TAnaEntry *eout;
    int i;
    int count;
    long double freq;
    long double base_freq;
    long double val;
    long double rel;
    long double comp;
    long double amp_fact;
    long double phase_fact;
    bool a_top;

    outdata->Ns = indata->Time * 16 / 3;
    outdata->Freq = FCurrFreq;
    outdata->LevelError = FLevelError;

    val = (long double)FCurrAmp[0] * FCurrAmpComp;
    outdata->Amp[0] = (short int)(val + 0.5);

    val = (long double)FCurrAmp[1] * FCurrAmpComp;
    outdata->Amp[1] = (short int)(val + 0.5);

    count = indata->SizeArr[FOptChan];
    ein = indata->EntryArr[FOptChan];
    eout = outdata->EntryArr;
    base_freq = (long double)FFreqArr[FOptChan];

    outdata->Count = count;

    if (FCurrAmp[0] > FCurrAmp[1])
    {
        rel = (long double)FCurrAmp[1] / (long double)FCurrAmp[0];
        a_top = true;
    }
    else
    {
        rel = (long double)FCurrAmp[0] / (long double)FCurrAmp[1];
        a_top = false;
    }

    comp = 1.0 / (1.0 + rel);
    amp_fact = comp * FCurrAmpComp;
    phase_fact = comp * FDrift * base_freq;

    for (i = 0; i < count; i++)
    {
        val = (long double)(ein->Amp[0] + ein->Amp[1]) * amp_fact;
        eout->Amp = (short int)(val + 0.5);

        eout->AmpError = ein->Amp[1] - ein->Amp[0];

        freq = (long double)ein->Phase[0] * phase_fact;
        freq += base_freq;
        eout->Freq[0] = (int)(freq + 0.5);

        freq = (long double)ein->Phase[1] * phase_fact;
        freq += base_freq;
        eout->Freq[1] = (int)(freq + 0.5);

        val = (long double)ein->PhaseDiff / 65536.0;
        val = val / freq;
        val = SPEED_OF_LIGHT * val * 1000.0;
        eout->Distance = (short int)(val + 0.5);

        ein++;
        eout++;
    }

    FPendAna = outdata;
    FCurrAna = 0;

}
*/
