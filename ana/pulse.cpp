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
# pulse.cpp
# Pulse class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "str.h"
#include "pulse.h"
#include "sin.h"

#define SPEED_OF_LIGHT  299792458
#define PI              3.1415926535897932384626433832795028841971693993751

// A: 37.5-52.5 MHz
// B: 244-266 MHz
// control: 202-240 MHz

double la1[] = {1.0, 1.7463519993160523, -0.8878253358347052};
double lb1[] = {0.013220781647854075, 0.02644156329570815, 0.013220781647854075};

double la2[] = {1.0, 1.778494914214068, -0.896829078263865};
double lb2[] = {0.25, -0.5, 0.25};

double la3[] = {1.0, 1.738358195434566, -0.9107073228623197};
double lb3[] = {0.015625, 0.03125, 0.015625};

double la4[] = {1.0, 1.8311572862904428, -0.9309943657486258};
double lb4[] = {0.25, -0.5, 0.25};

double ha1[] = {1.0, -0.9498217373573206, -0.8401420775208915};
double hb1[] = {0.06116379266890102, -0.12232758533780204, 0.06116379266890102};

double ha2[] = {1.0, -1.0323199305754933, -0.8449096895938146};
double hb2[] = {0.125, 0.25, 0.125};

double ha3[] = {1.0, -0.8803426293975541, -0.8782314294083088};
double hb3[] = {0.0625, -0.125, 0.0625};

double ha4[] = {1.0, -1.135591492783289, -0.8891923664491059};
double hb4[] = {0.125, 0.25, 0.125};

double ca1[] = {1.0, -0.4198703151177198, -0.7469443380908365};
double cb1[] = {0.09955976703938907, -0.19911953407877814, 0.09955976703938907};

double ca2[] = {1.0, -0.5669975724155465, -0.752534167409702};
double cb2[] = {0.25, 0.5, 0.25};

double ca3[] = {1.0, -0.274349381457563, -0.8079107068706469};
double cb3[] = {0.125, -0.25, 0.125};

double ca4[] = {1.0, -0.7346925700987601, -0.8209030614081384};
double cb4[] = {0.125, 0.25, 0.125};

/*##########################################################################
#
#   Name       : TIir::TIir
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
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

/*##########################################################################
#
#   Name       : TIir::~TIir
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TIir::~TIir()
{
}

/*##########################################################################
#
#   Name       : TIir::Add
#
#   Purpose....: Add sample
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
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
#   Name       : TPulse::TPulse
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulse::TPulse(struct TFilterData *data, int base, int incr)
 :  lst1a(la1, lb1),
    lst2a(la2, lb2),
    lst3a(la3, lb3),
    lst4a(la4, lb4),
    lst1b(la1, lb1),
    lst2b(la2, lb2),
    lst3b(la3, lb3),
    lst4b(la4, lb4),
    hst1a(ha1, hb1),
    hst2a(ha2, hb2),
    hst3a(ha3, hb3),
    hst4a(ha4, hb4),
    hst1b(ha1, hb1),
    hst2b(ha2, hb2),
    hst3b(ha3, hb3),
    hst4b(ha4, hb4),
    cst1a(ca1, cb1),
    cst2a(ca2, cb2),
    cst3a(ca3, cb3),
    cst4a(ca4, cb4),
    cst1b(ca1, cb1),
    cst2b(ca2, cb2),
    cst3b(ca3, cb3),
    cst4b(ca4, cb4)
{
    int i;
    int max_amp = 0;
    int max_ind;
    struct TFilterRaw *raw = data->RawArr;
    struct TFilterChan *chan = data->ChanArr;

    for (i = 0; i < 8128; i++)
    {
        FChanA[i] = raw->AmpA;
        FChanB[i] = raw->AmpB;
        raw++;
    }

    for (i = 0; i < data->ChanCount; i++)
    {
        if (chan->Amp > max_amp)
        {
            max_amp = chan->Amp;
            max_ind = i;
        }
        chan++;
    }

    FLowFreq = base + data->ChanArr[max_ind].Chan * incr;
}

/*##########################################################################
#
#   Name       : TPulse::TPulse
#
#   Purpose....: Constructor for test data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulse::TPulse(int *data, int freq)
 :  lst1a(la1, lb1),
    lst2a(la2, lb2),
    lst3a(la3, lb3),
    lst4a(la4, lb4),
    lst1b(la1, lb1),
    lst2b(la2, lb2),
    lst3b(la3, lb3),
    lst4b(la4, lb4),
    hst1a(ha1, hb1),
    hst2a(ha2, hb2),
    hst3a(ha3, hb3),
    hst4a(ha4, hb4),
    hst1b(ha1, hb1),
    hst2b(ha2, hb2),
    hst3b(ha3, hb3),
    hst4b(ha4, hb4),
    cst1a(ca1, cb1),
    cst2a(ca2, cb2),
    cst3a(ca3, cb3),
    cst4a(ca4, cb4),
    cst1b(ca1, cb1),
    cst2b(ca2, cb2),
    cst3b(ca3, cb3),
    cst4b(ca4, cb4)
{
    int i;

    for (i = 0; i < 8128; i++)
    {
        FChanA[i] = data[i];
        FChanB[i] = data[i];
    }

    FLowFreq = freq;
}

/*##########################################################################
#
#   Name       : TPulse::~TPulse
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulse::~TPulse()
{
}

/*##########################################################################
#
#   Name       : TPulse::Filter
#
#   Purpose....: Filter data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::Filter()
{
    int i;
    int rval;
    int val;

    FMaxRawAVal = 0;
    FMaxRawBVal = 0;

    FMaxLowAVal = 0;
    FMaxLowBVal = 0;

    FMaxHighAVal = 0;
    FMaxHighBVal = 0;

    FHasLowFreq = false;
    FHasHighFreq = false;


    for (i = 0; i < 8128; i++)
    {
        rval = FChanA[i];

        val = rval;

        if (val < 0)
            val = -val;

        if (val > FMaxRawAVal)
        {
            FMaxRawAVal = val;
            FMaxRawAInd = i;
        }

        val = lst1a.Add(rval);
        val = lst2a.Add(val);
        val = lst3a.Add(val);
        val = lst4a.Add(val);
        FLowA[i] = val;

        if (i > 3300 && i < 4200)
        {
            if (val < 0)
                val = -val;

            if (val > FMaxLowAVal)
            {
                FMaxLowAVal = val;
                FMaxLowAInd = i;
            }
        }

        rval = FChanB[i];

        val = rval;

        if (val < 0)
            val = -val;

        if (val > FMaxRawBVal)
        {
            FMaxRawBVal = val;
            FMaxRawBInd = i;
        }

        val = lst1b.Add(rval);
        val = lst2b.Add(val);
        val = lst3b.Add(val);
        val = lst4b.Add(val);

        FLowB[i] = val;

        if (i > 3300 && i < 4200)
        {
            if (val < 0)
                val = -val;

            if (val > FMaxLowBVal)
            {
                FMaxLowBVal = val;
                FMaxLowBInd = i;
            }
        }

        rval = FChanA[i];
        val = hst1a.Add(rval);
        val = hst2a.Add(val);
        val = hst3a.Add(val);
        val = hst4a.Add(val);
        FHighA[i] = val;

        if (val < 0)
            val = -val;

        if (val > FMaxHighAVal)
        {
            FMaxHighAVal = val;
            FMaxHighAInd = i;
        }

        rval = FChanB[i];
        val = hst1b.Add(rval);
        val = hst2b.Add(val);
        val = hst3b.Add(val);
        val = hst4b.Add(val);
        FHighB[i] = val;

        if (val < 0)
            val = -val;

        if (val > FMaxHighBVal)
        {
            FMaxHighBVal = val;
            FMaxHighBInd = i;
        }

/*
        rval = FChanA[i];
        val = cst1a.Add(rval);
        val = cst2a.Add(val);
        val = cst3a.Add(val);
        val = cst4a.Add(val);
        FControlA[i] = val;

        rval = FChanB[i];
        val = cst1b.Add(rval);
        val = cst2b.Add(val);
        val = cst3b.Add(val);
        val = cst4b.Add(val);
        FControlB[i] = val;
*/
    }

    if (FMaxLowAVal >= FMaxLowBVal)
        FUseA = true;
    else
        FUseA = false;

    CalcLowFreq();
    CalcRawLowFreq();
    CalcHighFreq();
    CalcRawHighFreq();
}

/*##########################################################################
#
#   Name       : TPulse::GetRawLowPos
#
#   Purpose....: Get raw low pos
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRawLowPos()
{
    if (FUseA)
        return FMaxRawAInd;
    else
        return FMaxRawBInd;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowPos
#
#   Purpose....: Get low pos
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowPos()
{
    if (FUseA)
        return FMaxLowAInd;
    else
        return FMaxLowBInd;
}

/*##########################################################################
#
#   Name       : TPulse::IsValidRel
#
#   Purpose....: Check for valid rel data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::IsValidRel(int index)
{
    int rel;

    if (FUseA)
        rel = index + FMaxLowAInd;
    else
        rel = index + FMaxLowBInd;

    if (rel >= 128 && rel < 8128)
        return true;
    else
        return false;
}

/*##########################################################################
#
#   Name       : TPulse::GetRaw
#
#   Purpose....: Get raw data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRaw(int index)
{
    int val;

    if (FUseA)
        val = FChanA[index];
    else
        val = FChanB[index];

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelRaw
#
#   Purpose....: Get relative raw data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelRaw(int index)
{
    int rel;
    int val;

    if (FUseA)
        rel = index + FMaxLowAInd;
    else
        rel = index + FMaxLowBInd;

    if (rel >= 0 && rel < 8128)
    {
        if (FUseA)
            val = FChanA[rel];
        else
            val = FChanB[rel];
    }
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetLow
#
#   Purpose....: Get low frequency value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLow(int index)
{
    int val;

    if (FUseA)
        val = FLowA[index];
    else
        val = FLowB[index];

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetHig
#
#   Purpose....: Get high frequency value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetHigh(int index)
{
    int val;

    if (FUseA)
        val = FHighA[index];
    else
        val = FHighB[index];

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelLow
#
#   Purpose....: Get relative low frequency value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelLow(int index)
{
    int rel;
    int val;

    if (FUseA)
        rel = index + FMaxLowAInd;
    else
        rel = index + FMaxLowBInd;

    rel += 36;

    if (rel >= 128 && rel < 8128)
    {
        if (FUseA)
            val = FLowA[rel];
        else
            val = FLowB[rel];
    }
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelHigh
#
#   Purpose....: Get relative high frequency value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelHigh(int index)
{
    int rel;
    int val;

    if (FUseA)
        rel = index + FMaxLowAInd;
    else
        rel = index + FMaxLowBInd;

    rel += 36;

    if (rel >= 128 && rel < 8128)
    {
        if (FUseA)
            val = FHighA[rel];
        else
            val = FHighB[rel];
    }
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowFreq
#
#   Purpose....: Get low freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowFreq()
{
    if (FHasLowFreq)
        return FLowFreq;
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetRawLowFreq
#
#   Purpose....: Get low freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRawLowFreq()
{
    if (FHasRawLowFreq)
        return FRawLowFreq;
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowAmp
#
#   Purpose....: Get low amplitude
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowAmp(int index)
{
    if (FHasLowFreq && index >= -8 && index <= 8)
        return FLowAmpArr[8 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowPhase
#
#   Purpose....: Get low phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetLowPhase(int index)
{
    int val = 0;
    double dval;

    if (FHasLowFreq && index >= -8 && index <= 8)
        val = FLowPhaseArr[8 + index];

    dval = (double)val / (double)0x100000000L;
    return dval;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowError
#
#   Purpose....: Get low error
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowError(int index)
{
    if (FHasLowFreq && index >= -8 && index <= 8)
        return FLowErrorArr[8 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetRawLowAmp
#
#   Purpose....: Get low amplitude
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRawLowAmp(int index)
{
    if (FHasRawLowFreq && index >= -8 && index <= 8)
        return FRawLowAmpArr[8 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetRawLowPhase
#
#   Purpose....: Get low phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetRawLowPhase(int index)
{
    int val = 0;
    double dval;

    if (FHasRawLowFreq && index >= -8 && index <= 8)
        val = FRawLowPhaseArr[8 + index];

    dval = (double)val / (double)0x100000000L;
    return dval;
}

/*##########################################################################
#
#   Name       : TPulse::GetRawLowError
#
#   Purpose....: Get low error
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRawLowError(int index)
{
    if (FHasRawLowFreq && index >= -8 && index <= 8)
        return FRawLowErrorArr[8 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighFreq
#
#   Purpose....: Get high freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetHighFreq()
{
    if (FHasHighFreq)
        return FHighFreq;
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::CalcPower
#
#   Purpose....: Calc power
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::CalcPower(int *data, int samples)
{
    int i;
    int sum = 0;
    int val;
    double dval;

    for (i = 0; i < samples; i++)
    {
        val = data[i];
        sum += val * val;
    }

    dval = (double)sum / (double)samples;
    dval = sqrt(2.0 * dval);
    val = (int)(dval + 0.5);

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::CalcPhase
#
#   Purpose....: Calc phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::CalcPhase(int *data, int samples, int phase, int incr)
{
    double sval;
    double cval;
    double val;

    sval = (double)CalcSin(data, samples, phase, incr);
    cval = (double)CalcCos(data, samples, phase, incr);
    val = atan2(cval, sval) / PI;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::CalcAmp2
#
#   Purpose....: Calc squared amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::CalcAmp2(int *data, int samples, int incr)
{
    long long sval;
    long long cval;
    long long val;

    sval = CalcSin(data, samples, 0, incr);
    cval = CalcCos(data, samples, 0, incr);
    val = (sval * sval + cval * cval) / samples;

    return (int)val;
}

/*##########################################################################
#
#   Name       : TPulse::CalcAmp
#
#   Purpose....: Calc amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::CalcAmp(int *data, int samples, int incr)
{
    long long sval;
    long long cval;
    long long val;
    double dval;

    sval = CalcSin(data, samples, 0, incr);
    cval = CalcCos(data, samples, 0, incr);
    val = sval * sval + cval * cval;

    dval = (double)val / (double)samples;
    dval = sqrt(dval / 2.0);

    return (int)(dval + 0.5);
}

/*##########################################################################
#
#   Name       : TPulse::CalckHzAmp2
#
#   Purpose....: Calc squared amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::CalckHzAmp2(int *data, int samples, int f)
{
    double val;
    int incr;
    int periods;
    int size;

    val = (double)f / 750000.0;
    val = val * (double)0x100000000L;
    incr = (int)(val + 0.5);

    periods = samples * f / 750000;
    size = periods * 750000 / f;
    return CalcAmp2(data, size, incr);
}

/*##########################################################################
#
#   Name       : TPulse::CalcFreq
#
#   Purpose....: Calc freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::CalcFreq(int *data, int samples, int freq)
{
    int f;
    int amp;
    int max_amp;
    int diff;

    f = freq / 1000;
    diff = 2500;

    max_amp = CalckHzAmp2(data, samples, f);

    while (diff)
    {
        amp = CalckHzAmp2(data, samples, f + diff);
        if (amp > max_amp)
        {
            max_amp = amp;
            f += diff;
        }
        else
        {
            amp = CalckHzAmp2(data, samples, f - diff);
            if (amp > max_amp)
            {
                max_amp = amp;
                f -= diff;
            }
        }
        diff = diff * 2 / 3;
    }

    return 1000 * f;
}

/*##########################################################################
#
#   Name       : TPulse::Setup
#
#   Purpose....: Setup freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::Setup(int *data, int samples, int freq)
{
    double val;
    int f = freq / 1000;

    val = (double)f / 750000.0;
    val = val * (double)0x100000000L;
    FIncr = (int)(val + 0.5);

    val = CalcPhase(data, samples, 0, FIncr);
    val = val * (double)0x7FFFFFFF;
    return (int)val;
}

/*##########################################################################
#
#   Name       : TPulse::CalcAmp
#
#   Purpose....: Calc amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::CalcAmp(int *indata, int samples, int size, int intervals, int *amp, int *phase)
{
    int *data;
    int pos;
    int val;
    int diff;
    int base;
    int ph;
    double dval;
    int ref_phase;
    int i;
    int j;
    int incr = FIncr;

    data = indata;

    pos = size / 2;
    val = CalcAmp(data, pos, incr);
    for (i = 0; i < pos; i++)
        amp[i] = val;

    data += size;
    base = val;

    for (i = 0; i < intervals - 1; i++)
    {
        val = CalcAmp(data, size, incr);
        diff = val - base;

        for (j = 0; j < size; j++)
            amp[pos+j] = base + diff * j / size;

        base = val;
        pos += size;
        data += size;
    }

    for (i = pos; i < samples; i++)
        amp[i] = base;

    pos = 0;
    data = indata;

    dval = CalcPhase(data, samples, 0, incr);
    dval = dval * (double)0x7FFFFFFF;
    ref_phase = (int)dval;
;
    dval = CalcPhase(data, size, 0, incr);
    dval = dval * (double)0x7FFFFFFF;
    base = (int)dval;
    base -= ref_phase;

    for (i = 0; i < intervals; i++)
    {
        data += size;
        for (j = 0; j < size; j++)
            ref_phase += incr;

        dval = CalcPhase(data, size, 0, incr);
        dval = dval * (double)0x7FFFFFFF;
        val = (int)dval;
        val -= ref_phase;

        diff = val - base;
        diff = diff / size;
        ph = base;

        for (j = 0; j < size; j++)
        {
            phase[pos+j] = ph;
            ph += diff;
        }

        base = val;
        pos += size;
    }

     for (i = pos; i < samples; i++)
        phase[i] = base;
}

/*##########################################################################
#
#   Name       : TPulse::SetupPhase
#
#   Purpose....: Setup linear phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::SetupPhase(int *buf, int samples, int low, int high)
{
    int diff;
    int i;
    int ph;
    int size = samples - 1;

    if (size > 0)
    {
        diff = high - low;
        diff = diff / size;
        ph = low;

        for (i = 0; i < samples; i++)
        {
            buf[i] = ph;
            ph += diff;
        }
    }
}

/*##########################################################################
#
#   Name       : TPulse::SetupLinear
#
#   Purpose....: Setup linear
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::SetupLinear(int *buf, int samples, int low, int high)
{
    int diff;
    int i;
    int val;
    int size = samples - 1;

    if (size > 0)
    {
        diff = high - low;

        for (i = 0; i < samples; i++)
        {
            val = low + diff * i / size;
            if (val > 0)
               buf[i] = val;
            else
                buf[i] = 0;
        }
    }
}

/*##########################################################################
#
#   Name       : TPulse::SetupPeak
#
#   Purpose....: Setup peak
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::SetupPeak(int *buf, int samples, int mpos, int low, int mid, int high)
{
    int diff;
    int i;
    int val;

    if (mpos <= 0)
        SetupLinear(buf, samples, low, high);
    else
    {
        if (mpos >= samples)
            SetupLinear(buf, samples, low, high);
        else
        {
            diff = mid - low;

            for (i = 0; i < mpos; i++)
            {
                val = low + diff * i / mpos;
                if (val > 0)
                    buf[i] = val;
                else
                    buf[i] = 0;
            }

            diff = high - mid;

            for (i = mpos; i < samples; i++)
            {
                val = mid + diff * (i - mpos) / (samples - mpos);
                if (val > 0)
                    buf[i] = val;
                else
                    buf[i] = 0;
            }
        }
    }
}

/*##########################################################################
#
#   Name       : TPulse::SetupExp
#
#   Purpose....: Setup exp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::SetupExp(int *buf, int samples, int start, double fact)
{
    int i;
    double val = (double)start;

    for (i = 0; i < samples; i++)
    {
        if (val > 0 && fact <= 1.0)
            buf[i] = (int)(val + 0.5);
        else
            buf[i] = 0;

        val = val * fact;
    }
}

/*##########################################################################
#
#   Name       : TPulse::UpdatePhase
#
#   Purpose....: Update phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::UpdatePhase(int *data, int samples, int phase, int *amp, int *pherr)
{
    unsigned int err;
    unsigned int perr;
    unsigned int cerr;
    int diff;
    int low = pherr[0];
    int high = pherr[samples - 1];
    int incr = FIncr;
    int *tbuf = FTempArr;
    bool changed;

    perr = CalcFmMse(data, samples, amp, pherr, phase, incr);

    SetupPhase(tbuf, samples, low, high);
    cerr = CalcFmMse(data, samples, amp, tbuf, phase, incr);

    diff = 0x200000;

    while (diff > 0x4000)
    {
        changed = false;

        SetupPhase(tbuf, samples, low - diff, high);
        err = CalcFmMse(data, samples, amp, tbuf, phase, incr);
        if (err < cerr)
        {
            low -= diff;
            cerr = err;
            changed = true;
        }
        else
        {
            SetupPhase(tbuf, samples, low + diff, high);
            err = CalcFmMse(data, samples, amp, tbuf, phase, incr);
            if (err < cerr)
            {
                low += diff;
                cerr = err;
                changed = true;
            }
        }

        SetupPhase(tbuf, samples, low, high - diff);
        err = CalcFmMse(data, samples, amp, tbuf, phase, incr);
        if (err < cerr)
        {
            high -= diff;
            cerr = err;
            changed = true;
        }
        else
        {
            SetupPhase(tbuf, samples, low, high + diff);
            err = CalcFmMse(data, samples, amp, tbuf, phase, incr);
            if (err < cerr)
            {
                high += diff;
                cerr = err;
                changed = true;
            }
        }

        if (!changed)
            diff = diff >> 1;
    }

    if (cerr < perr)
    {
        SetupPhase(pherr, samples, low, high);
        return true;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : TPulse::UpdateLinearAmp
#
#   Purpose....: Update linear amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::UpdateLinearAmp(int *data, int samples, int phase, int *amp, int *pherr)
{
    int diff;
    unsigned int err;
    unsigned int cerr;
    unsigned int perr;
    int low = amp[0];
    int high = amp[samples - 1];
    double dval;
    int incr = FIncr;
    int *tbuf = FTempArr;

    perr = CalcFmMse(data, samples, amp, pherr, phase, incr);

    SetupLinear(tbuf, samples, low, high);
    cerr = CalcFmMse(data, samples, tbuf, pherr, phase, incr);

    dval = (double)cerr / (double)samples;
    dval = 2.0 * sqrt(dval);
    diff = (int)dval;

    while (diff)
    {
        SetupLinear(tbuf, samples, low - diff, high);
        err = CalcFmMse(data, samples, tbuf, pherr, phase, incr);
        if (err < cerr && low >= diff)
        {
            low -= diff;
            cerr = err;
        }
        else
        {
            SetupLinear(tbuf, samples, low + diff, high);
            err = CalcFmMse(data, samples, tbuf, pherr, phase, incr);
            if (err < cerr)
            {
                low += diff;
                cerr = err;
            }
        }

        SetupLinear(tbuf, samples, low, high - diff);
        err = CalcFmMse(data, samples, tbuf, pherr, phase, incr);
        if (err < cerr && high >= diff)
        {
            high -= diff;
            cerr = err;
        }
        else
        {
            SetupLinear(tbuf, samples, low, high + diff);
            err = CalcFmMse(data, samples, tbuf, pherr, phase, incr);
            if (err < cerr)
            {
                high += diff;
                cerr = err;
            }
        }
        diff = diff * 2 / 3;
    }

    if (cerr < perr)
    {
        SetupLinear(amp, samples, low, high);
        err = CalcFmMse(data, samples, amp, pherr, phase, incr);
        return true;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : TPulse::UpdatePeakAmp
#
#   Purpose....: Update peak amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::UpdatePeakAmp(int *data, int samples, int phase, int *amp)
{
    int sum;
    int val;
    int i;
    unsigned int err;
    unsigned int cerr;
    unsigned int perr;
    int diff;
    int low, high, mid;
    int mpos = samples / 2;
    double dval;
    bool changed;
    int incr = FIncr;
    int *tbuf = FTempArr;

    perr = CalcAmMse(data, samples, amp, phase, incr);

    sum = 0;

    for (i = 0; i < samples; i++)
        sum += amp[i];

    val = sum / samples;

    cerr = CalcMse(data, samples, val, phase, incr);

    dval = (double)cerr / (double)samples;
    dval = sqrt(dval);
    diff = (int)dval;

    while (diff)
    {
        err = CalcMse(data, samples, val - diff, phase, incr);
        if (err < cerr && val > diff)
        {
            val -= diff;
            cerr = err;
        }
        else
        {
            err = CalcMse(data, samples, val + diff, phase, incr);
            if (err < cerr)
            {
                val += diff;
                cerr = err;
            }
        }
        diff = diff * 2 / 3;
    }

    low = val;
    mid = val;
    high = val;

    dval = (double)cerr / (double)samples;
    dval = 2.0 * sqrt(dval);
    diff = (int)dval;

    while (diff)
    {
        changed = true;

        while (changed)
        {
            changed = false;

            if (mpos)
            {
                SetupPeak(tbuf, samples, mpos - 1, low, mid, high);
                err = CalcAmMse(data, samples, tbuf, phase, incr);
                if (err < cerr)
                {
                    mpos--;
                    cerr = err;
                    changed = true;
                }
            }

            if (mpos + 1 < samples)
            {
                SetupPeak(tbuf, samples, mpos + 1, low, mid, high);
                err = CalcAmMse(data, samples, tbuf, phase, incr);
                if (err < cerr)
                {
                    mpos++;
                    cerr = err;
                    changed = true;
                }
            }
        }

        SetupPeak(tbuf, samples, mpos, low - diff, mid + diff, high);
        err = CalcAmMse(data, samples, tbuf, phase, incr);
        if (err < cerr && low > diff)
        {
            low -= diff;
            mid += diff;
            cerr = err;
        }
        else
        {
            SetupPeak(tbuf, samples, mpos, low + diff, mid - diff, high);
            err = CalcAmMse(data, samples, tbuf, phase, incr);
            if (err < cerr && mid > diff)
            {
                low += diff;
                mid -= diff;
                cerr = err;
            }
        }

        SetupPeak(tbuf, samples, mpos, low - diff, mid, high + diff);
        err = CalcAmMse(data, samples, tbuf, phase, incr);
        if (err < cerr && low > diff)
        {
            low -= diff;
            high += diff;
            cerr = err;
        }
        else
        {
            SetupPeak(tbuf, samples, mpos, low + diff, mid, high - diff);
            err = CalcAmMse(data, samples, tbuf, phase, incr);
            if (err < cerr && high > diff)
            {
                low += diff;
                high -= diff;
                cerr = err;
            }
        }

        SetupPeak(tbuf, samples, mpos, low, mid - diff, high + diff);
        err = CalcAmMse(data, samples, tbuf, phase, incr);
        if (err < cerr && mid > diff)
        {
            mid -= diff;
            high += diff;
            cerr = err;
        }
        else
        {
            SetupPeak(tbuf, samples, mpos, low, mid + diff, high - diff);
            err = CalcAmMse(data, samples, tbuf, phase, incr);
            if (err < cerr && high > diff)
            {
                mid += diff;
                high -= diff;
                cerr = err;
            }
        }

        diff = diff * 2 / 3;
    }

    if (cerr < perr)
    {
        SetupPeak(amp, samples, mpos, low, mid, high);
        return true;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : TPulse::UpdateExpAmp
#
#   Purpose....: Update exponential amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::UpdateExpAmp(int *data, int samples, int phase, int *amp)
{
    unsigned int err;
    unsigned int cerr;
    unsigned int perr;
    int start;
    int diff;
    double fact;
    double mult;
    double dval;
    bool changed = true;
    int incr = FIncr;
    int *tbuf = FTempArr;

    perr = CalcAmMse(data, samples, amp, phase, incr);

    start = amp[0];
    fact = 1.0;

    SetupExp(tbuf, samples, start, fact);
    cerr = CalcAmMse(data, samples, tbuf, phase, incr);

    while (changed)
    {
        changed = false;
        mult = 0.5;

        dval = (double)cerr / (double)samples;
        dval = 2.0 * sqrt(dval);
        diff = (int)dval;

        while (diff)
        {
            SetupExp(tbuf, samples, start + diff, fact);
            err = CalcAmMse(data, samples, tbuf, phase, incr);
            if (err < cerr)
            {
                start += diff;
                cerr = err;
                changed = true;
            }
            else
            {
                SetupExp(tbuf, samples, start - diff, fact);
                err = CalcAmMse(data, samples, tbuf, phase, incr);
                if (err < cerr)
                {
                    start -= diff;
                    cerr = err;
                    changed = true;
                }
            }
            diff = diff * 2 / 3;

            SetupExp(tbuf, samples, start, fact * mult);
            err = CalcAmMse(data, samples, tbuf, phase, incr);
            if (err < cerr)
            {
                fact = fact * mult;
                cerr = err;
                changed = true;
            }
            else
            {
                if (fact <= mult)
                {
                    SetupExp(tbuf, samples, start, fact / mult);
                    err = CalcAmMse(data, samples, tbuf, phase, incr);
                    if (err < cerr)
                    {
                        fact = fact / mult;
                        cerr = err;
                        changed = true;
                    }
                }
            }
            mult = sqrt(mult);
        }
    }

    if (cerr < perr)
    {
        SetupExp(amp, samples, start, fact);
        return true;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : TPulse::FixedExpAmp
#
#   Purpose....: Fixed exponential amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::FixedExpAmp(int *data, int samples, int phase, int start, int *amp)
{
    unsigned int err;
    unsigned int cerr;
    unsigned int perr;
    double fact;
    double mult;
    int incr = FIncr;
    int *tbuf = FTempArr;

    perr = CalcAmMse(data, samples, amp, phase, incr);

    fact = 1.0;
    mult = 0.5;

    SetupExp(tbuf, samples, start, fact);
    cerr = CalcAmMse(data, samples, tbuf, phase, incr);

    while (mult < 0.99999)
    {
        SetupExp(tbuf, samples, start, fact * mult);
        err = CalcAmMse(data, samples, tbuf, phase, incr);
        if (err < cerr)
        {
            fact = fact * mult;
            cerr = err;
        }
        else
        {
            if (fact <= mult)
            {
                SetupExp(tbuf, samples, start, fact / mult);
                err = CalcAmMse(data, samples, tbuf, phase, incr);
                if (err < cerr)
                {
                    fact = fact / mult;
                    cerr = err;
                }
            }
        }
        mult = sqrt(mult);
    }

    if (cerr < perr)
    {
        SetupExp(amp, samples, start, fact);
        return true;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : TPulse::FindPeak
#
#   Purpose....: Find peek position
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int *TPulse::FindPeak(int *data)
{
    int i;
    int max_ind;
    int start;
    int val;
    int max_val = 0;

    for (i = 1900; i < 2000; i++)
        FTempArr[i] = 0;

    FLowFreq = CalcFreq(data, 2000, FLowFreq);
    Setup(data, 2000, FLowFreq);
    CalcAmp(data, 2000, 10, FLowFreq, FTempArr, FTempArr);

    for (i = 0; i < 2000; i++)
    {
        if (FTempArr[i] > max_val)
        {
            max_val = FTempArr[i];
            max_ind = i;
        }
    }

    max_val = 0;
    start = max_ind - 15;

    for (i = 0; i < 30; i++)
    {
        val = data[start + i];
        if (val < 0)
            val = -val;

        if (val > max_val)
        {
            max_val = val;
            max_ind = i;
        }
    }

    max_ind += start;
    max_ind -= 150;

    return data + max_ind;
}

/*##########################################################################
#
#   Name       : TPulse::SelectLowFreq
#
#   Purpose....: Select initial freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::SelectLowFreq(int *data, int samples)
{
    int f;
    double val;
    int incr;
    int amp;
    int max_amp;
    int freq;
    int periods;
    int size;

    max_amp = 0;

    for (f = 40; f <= 50; f++)
    {

        val = (double)f / 750.0;
        val = val * (double)0x100000000L;
        incr = (int)(val + 0.5);

        periods = samples * f / 750;
        size = periods * 750 / f;

        amp = CalcAmp2(data, size, incr);
        if (amp > max_amp)
        {
            max_amp = amp;
            freq = 1000 * f;
        }
    }

    return 1000 * freq;
}

/*##########################################################################
#
#   Name       : TPulse::CalcLowFreq
#
#   Purpose....: Calc low freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::CalcLowFreq()
{
    int *data;
    int phase;
    int ph;
    int pos;
    int i;
    int rel;
    int tries;
    unsigned int err;
    double dval;
    int val;
    int f;
    int size;
    int samples;
    int intervals;
    bool changed = true;
    int phsize;
    int *amp_arr;
    int *phase_arr;

    if (FUseA)
        rel = FMaxLowAInd;
    else
        rel = FMaxLowBInd;

    if (rel > 150 && rel < 7800)
    {
        FHasLowFreq = true;

        if (FUseA)
            data = FLowA + rel - 150;
        else
            data = FLowB + rel - 150;

        FLowFreq = SelectLowFreq(data, 301);
        FLowFreq = CalcFreq(data, 301, FLowFreq);

        f = FLowFreq / 1000;
        size = 750000 / f;
        intervals = 301 / size - 1;
        samples = size * intervals;

        if (FUseA)
            data = FLowA + rel - samples / 2;
        else
            data = FLowB + rel - samples / 2;

        amp_arr = new int[samples+1];
        phase_arr = new int[samples+1];

        phase = Setup(data, samples, FLowFreq);
        CalcAmp(data, samples + 1, size, intervals, amp_arr, phase_arr);

        phsize = 0;
        for (i = 0; i < size; i++)
            phsize += FIncr;

        for (tries = 0; tries < 100 && changed; tries++)
        {
            changed = false;

            pos = size / 2;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = size / 4;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = 3 * size / 4;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = 0;
            ph = phase;

            for (i = 0; i < intervals; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }
        }

        err = CalcFmMse(data, samples, amp_arr, phase_arr, phase, FIncr);
        dval = (double)err / (double)samples;
        dval = sqrt(dval);

        pos = samples / 2 - 127;
        ph = phase + pos * FIncr;

        phsize = 0;
        for (i = 0; i < 15; i++)
            phsize += FIncr;

        for (i = 0; i < 17; i++)
        {
            err = CalcFmMse(data + pos, size + 1, amp_arr + pos, phase_arr + pos, ph, FIncr);

            dval = (double)err / (double)size;
            dval = sqrt(dval);
            val = (int)(dval + 0.5);
            FLowErrorArr[i] = val;

            val = amp_arr[pos + 7];
            FLowAmpArr[i] = val;

            val = phase_arr[pos + 7];
            FLowPhaseArr[i] = val;

            ph += phsize;
            pos += 15;
        }

        delete amp_arr;
        delete phase_arr;
    }
}

/*##########################################################################
#
#   Name       : TPulse::CalcRawLowFreq
#
#   Purpose....: Calc low freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::CalcRawLowFreq()
{
    int *data;
    int phase;
    int ph;
    int pos;
    int i;
    int rel;
    int tries;
    unsigned int err;
    double dval;
    int val;
    int f;
    int size;
    int samples;
    int intervals;
    bool changed = true;
    int phsize;
    int *amp_arr;
    int *phase_arr;

    if (FUseA)
        rel = FMaxLowAInd - 43;
    else
        rel = FMaxLowBInd - 43;

    if (rel > 150 && rel < 7800)
    {
        FHasRawLowFreq = true;

        if (FUseA)
            data = FChanA + rel - 150;
        else
            data = FChanB + rel - 150;

        FRawLowFreq = SelectLowFreq(data, 301);
        FRawLowFreq = CalcFreq(data, 301, FRawLowFreq);

        f = FRawLowFreq / 1000;
        size = 750000 / f;
        intervals = 301 / size - 1;
        samples = size * intervals;

        if (FUseA)
            data = FChanA + rel - samples / 2;
        else
            data = FChanB + rel - samples / 2;

        amp_arr = new int[samples+1];
        phase_arr = new int[samples+1];

        phase = Setup(data, samples, FRawLowFreq);
        CalcAmp(data, samples + 1, size, intervals, amp_arr, phase_arr);

        phsize = 0;
        for (i = 0; i < size; i++)
            phsize += FIncr;

        for (tries = 0; tries < 100 && changed; tries++)
        {
            changed = false;

            pos = size / 2;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = size / 4;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = 3 * size / 4;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = 0;
            ph = phase;

            for (i = 0; i < intervals; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }
        }

        err = CalcFmMse(data, samples, amp_arr, phase_arr, phase, FIncr);
        dval = (double)err / (double)samples;
        dval = sqrt(dval);

        pos = samples / 2 - 127;
        ph = phase + pos * FIncr;

        phsize = 0;
        for (i = 0; i < 15; i++)
            phsize += FIncr;

        for (i = 0; i < 17; i++)
        {
            err = CalcFmMse(data + pos, size + 1, amp_arr + pos, phase_arr + pos, ph, FIncr);

            dval = (double)err / (double)size;
            dval = sqrt(dval);
            val = (int)(dval + 0.5);
            FRawLowErrorArr[i] = val;

            val = amp_arr[pos + 7];
            FRawLowAmpArr[i] = val;

            val = phase_arr[pos + 7];
            FRawLowPhaseArr[i] = val;

            ph += phsize;
            pos += 15;
        }

        delete amp_arr;
        delete phase_arr;
    }
}

/*##########################################################################
#
#   Name       : TPulse::SelectHighFreq
#
#   Purpose....: Select initial freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::SelectHighFreq(int *data, int samples)
{
    int f;
    double val;
    int incr;
    int amp;
    int max_amp;
    int freq;
    int periods;
    int size;

    max_amp = 0;

    for (f = 245; f <= 265; f++)
    {

        val = (double)f / 750.0;
        val = val * (double)0x100000000L;
        incr = (int)(val + 0.5);

        periods = samples * f / 750;
        size = periods * 750 / f;

        amp = CalcAmp2(data, size, incr);
        if (amp > max_amp)
        {
            max_amp = amp;
            freq = 1000 * f;
        }
    }

    return 1000 * freq;
}

/*##########################################################################
#
#   Name       : TPulse::CalcHighFreq
#
#   Purpose....: Calc high freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::CalcHighFreq()
{
    int *data;
    int phase;
    int ph;
    int pos;
    int i;
    int rel;
    int tries;
    unsigned int err;
    double dval;
    int val;
    int f;
    int size;
    int samples;
    int intervals;
    bool changed = true;
    int phsize;
    int *amp_arr;
    int *phase_arr;

    if (FUseA)
        rel = FMaxHighAInd;
    else
        rel = FMaxHighBInd;

    if (rel > 150 && rel < 7800)
    {
        FHasHighFreq = true;

        if (FUseA)
            data = FHighA + rel - 150;
        else
            data = FHighB + rel - 150;

        FHighFreq = SelectHighFreq(data, 301);
        FHighFreq = CalcFreq(data, 301, FHighFreq);

        f = FHighFreq / 5000;
        size = 750000 / f;
        intervals = 301 / size - 1;
        samples = size * intervals;

        if (FUseA)
            data = FHighA + rel - samples / 2;
        else
            data = FHighB + rel - samples / 2;

        amp_arr = new int[samples+1];
        phase_arr = new int[samples+1];

        phase = Setup(data, samples, FHighFreq);
        CalcAmp(data, samples + 1, size, intervals, amp_arr, phase_arr);

        phsize = 0;
        for (i = 0; i < size; i++)
            phsize += FIncr;

        for (tries = 0; tries < 100 && changed; tries++)
        {
            changed = false;

            pos = size / 2;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = size / 4;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = 3 * size / 4;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = 0;
            ph = phase;

            for (i = 0; i < intervals; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }
        }

        err = CalcFmMse(data, samples, amp_arr, phase_arr, phase, FIncr);
        dval = (double)err / (double)samples;
        dval = sqrt(dval);

        pos = samples / 2 - 127;
        ph = phase + pos * FIncr;

        phsize = 0;
        for (i = 0; i < 15; i++)
            phsize += FIncr;

        for (i = 0; i < 17; i++)
        {
            err = CalcFmMse(data + pos, size + 1, amp_arr + pos, phase_arr + pos, ph, FIncr);

            dval = (double)err / (double)size;
            dval = sqrt(dval);
            val = (int)(dval + 0.5);
            FHighErrorArr[i] = val;

            val = amp_arr[pos + 7];
            FHighAmpArr[i] = val;

            val = phase_arr[pos + 7];
            FHighPhaseArr[i] = val;

            ph += phsize;
            pos += 15;
        }

        delete amp_arr;
        delete phase_arr;
    }
}

/*##########################################################################
#
#   Name       : TPulse::CalcRawHighFreq
#
#   Purpose....: Calc raw high freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::CalcRawHighFreq()
{
    int *data;
    int phase;
    int ph;
    int pos;
    int i;
    int rel;
    int tries;
    unsigned int err;
    double dval;
    int val;
    int f;
    int size;
    int samples;
    int intervals;
    bool changed = true;
    int phsize;
    int *amp_arr;
    int *phase_arr;

    if (FUseA)
        rel = FMaxHighAInd;
    else
        rel = FMaxHighBInd;

    rel -= 35;

    if (rel > 150 && rel < 7800)
    {
        FHasRawHighFreq = true;

        if (FUseA)
            data = FChanA + rel - 150;
        else
            data = FChanB + rel - 150;

        FRawHighFreq = SelectHighFreq(data, 301);
        FRawHighFreq = CalcFreq(data, 301, FRawHighFreq);

        f = FRawHighFreq / 5000;
        size = 750000 / f;
        intervals = 301 / size - 1;
        samples = size * intervals;

        if (FUseA)
            data = FChanA + rel - samples / 2;
        else
            data = FChanB + rel - samples / 2;

        amp_arr = new int[samples+1];
        phase_arr = new int[samples+1];

        phase = Setup(data, samples, FRawHighFreq);
        CalcAmp(data, samples + 1, size, intervals, amp_arr, phase_arr);

        phsize = 0;
        for (i = 0; i < size; i++)
            phsize += FIncr;

        for (tries = 0; tries < 100 && changed; tries++)
        {
            changed = false;

            pos = size / 2;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = size / 4;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = 3 * size / 4;
            ph = phase + pos * FIncr;

            for (i = 0; i < intervals - 1; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }

            pos = 0;
            ph = phase;

            for (i = 0; i < intervals; i++)
            {
                changed |= UpdateLinearAmp(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                changed |= UpdatePhase(data + pos, size + 1, ph, amp_arr + pos, phase_arr + pos);
                ph += phsize;
                pos += size;
            }
        }

        err = CalcFmMse(data, samples, amp_arr, phase_arr, phase, FIncr);
        dval = (double)err / (double)samples;
        dval = sqrt(dval);

        pos = samples / 2 - 127;
        ph = phase + pos * FIncr;

        phsize = 0;
        for (i = 0; i < 15; i++)
            phsize += FIncr;

        for (i = 0; i < 17; i++)
        {
            err = CalcFmMse(data + pos, size + 1, amp_arr + pos, phase_arr + pos, ph, FIncr);

            dval = (double)err / (double)size;
            dval = sqrt(dval);
            val = (int)(dval + 0.5);
            FRawHighErrorArr[i] = val;

            val = amp_arr[pos + 7];
            FRawHighAmpArr[i] = val;

            val = phase_arr[pos + 7];
            FRawHighPhaseArr[i] = val;

            ph += phsize;
            pos += 15;
        }

        delete amp_arr;
        delete phase_arr;
    }
}

/*##########################################################################
#
#   Name       : TPulse::CalcFreqError
#
#   Purpose....: Calc freq error
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*

int TPulse::CalcFreqError(int *data, int samples, int incr)
{
    int amp;
    double val;
    int phase;
    int err;
    int perr;
    int diff;
    int i;
    bool change = true;

    amp = CalcPower(data, samples);
    FCurrAmp = amp;

    val = CalcPhase(data, samples, 0, incr);
    val = val * (double)0x7FFFFFFF;
    phase = (int)val;
    FCurrPhase = phase;

    for (i = 0; i < 5 && change; i++)
    {
        change = false;

        err = CalcMse(data, samples, amp, phase, incr);
        val = (double)err / (double)samples;
        val = sqrt(val);
        diff = (int)(val + 0.5);

        perr = err;

        while (diff)
        {
            err = CalcMse(data, samples, amp - diff, phase, incr);
            if (err < perr)
            {
                amp -= diff;
                FCurrAmp = amp;
                perr = err;
                change = true;
            }
            else
            {
                err = CalcMse(data, samples, amp + diff, phase, incr);
                if (err < perr)
                {
                    amp += diff;
                    FCurrAmp = amp;
                    perr = err;
                    change = true;
                }
            }
            diff = diff * 3 / 4;
        }

        diff = 0x20000000;

        while (diff >= 0x40000)
        {
            err = CalcMse(data, samples, amp, phase - diff, incr);
            if (err < perr)
            {
                phase -= diff;
                FCurrPhase = phase;
                perr = err;
                change = true;
            }
            else
            {
                err = CalcMse(data, samples, amp, phase + diff, incr);
                if (err < perr)
                {
                    phase += diff;
                    FCurrPhase = phase;
                    perr = err;
                    change = true;
                }
            }
            diff = diff >> 1;
        }
    }

    return perr;
}

*/

/*##########################################################################
#
#   Name       : TPulse::CalcFreq
#
#   Purpose....: Calc frequency
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/

/*
int TPulse::CalcFreq(int *data, int samples, int base, int count)
{
    int i;
    double val;
    int phase;
    int err;
    int perr;
    int freq;
    int incr;

    perr = CalcMse(data, samples, 0, 0, 0);

    for (i = 0; i < count; i++)
    {
        val = (double)(base + i) / 750.0;
        val = val * (double)0x100000000L;
        phase = (int)(val + 0.5);

        err = CalcFreqError(data, samples, phase);
        if (err < perr)
        {
            FAmp = FCurrAmp;
            FPhase = FCurrPhase;

            perr = err;
            freq = base + i;
        }
    }

    val = (double)freq / 750.0;
    val = val * (double)0x100000000L;
    phase = (int)(val + 0.5);

    incr = 0x80000000 / 500;

    while (incr > 0x10000 && perr > 1)
    {
        err = CalcFreqError(data, samples, phase + incr);
        if (err < perr)
        {
            FAmp = FCurrAmp;
            FPhase = FCurrPhase;

            perr = err;
            phase += incr;
        }
        else
        {
            err = CalcFreqError(data, samples, phase - incr);
            if (err < perr)
            {
                FAmp = FCurrAmp;
                FPhase = FCurrPhase;

                perr = err;
                phase -= incr;
            }
        }

        incr = incr * 2 / 3;
    }

    val = (double)perr / (double)samples;
    val = sqrt(val);
    FError = (int)(val + 0.5);

    return phase;
}

*/

/*##########################################################################
#
#   Name       : TPulse::AdjustFreq
#
#   Purpose....: Make small adjustments for new sample data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/

/*
int TPulse::AdjustFreq(int *data, int samples, int *amp, int *phase, int *incr)
{
    double val;
    int err;
    int perr;
    int diff;
    int i;
    bool change = true;

    val = CalcPhase(data, samples, 0, *incr);
    val = val * (double)0x7FFFFFFF;
    *phase = (int)val;

    for (i = 0; i < 5 && change; i++)
    {
        change = false;

        err = CalcMse(data, samples, *amp, *phase, *incr);
        val = (double)err / (double)samples;
        val = sqrt(val);
        diff = (int)(val + 0.5);

        perr = err;

        while (diff && perr > 1)
        {
            err = CalcMse(data, samples, *amp - diff, *phase, *incr);
            if (err < perr)
            {
                *amp -= diff;
                perr = err;
                change = true;
            }
            else
            {
                err = CalcMse(data, samples, *amp + diff, *phase, *incr);
                if (err < perr)
                {
                    *amp += diff;
                    perr = err;
                    change = true;
                }
            }
            diff = diff * 3 / 4;
        }

        diff = 0x20000000;

        while (diff >= 0x40000 && perr > 1)
        {
            err = CalcMse(data, samples, *amp, *phase - diff, *incr);
            if (err < perr)
            {
                *phase -= diff;
                perr = err;
                change = true;
            }
            else
            {
                err = CalcMse(data, samples, *amp, *phase + diff, *incr);
                if (err < perr)
                {
                    *phase += diff;
                    perr = err;
                    change = true;
                }
            }
            diff = diff >> 1;
        }

        diff = 0x1000000;

        while (diff >= 0x40000 && perr > 1)
        {
            err = CalcMse(data, samples, *amp, *phase, *incr - diff);
            if (err < perr)
            {
                *incr -= diff;
                perr = err;
                change = true;
            }
            else
            {
                err = CalcMse(data, samples, *amp, *phase, *incr + diff);
                if (err < perr)
                {
                    *incr += diff;
                    perr = err;
                    change = true;
                }
            }
            diff = diff >> 1;
        }
    }

    val = (double)perr / (double)samples;
    val = sqrt(val);
    return (int)(val + 0.5);
}

*/