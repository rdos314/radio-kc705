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

//        if (i > 3300 && i < 4200)
        {
            if (val < 0)
                val = -val;

            if (val > FMaxHighAVal)
            {
                FMaxHighAVal = val;
                FMaxHighAInd = i;
            }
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
    CalcHighFreq();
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
        rel = index + FMaxLowAInd - 43;
    else
        rel = index + FMaxLowBInd - 43;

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
#   Name       : TPulse::GetLowAmpA
#
#   Purpose....: Get low amplitude
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowAmpA(int index)
{
    if (FHasLowFreq && index >= -150 && index <= 150)
        return FLowAAmpArr[150 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowPhaseA
#
#   Purpose....: Get low phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetLowPhaseA(int index)
{
    int val = 0;
    double dval;

    if (FHasLowFreq && index >= -150 && index <= 150)
        val = FLowAPhaseArr[150 + index];

    dval = (double)val / (double)0x100000000L;
    return dval;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowAmpB
#
#   Purpose....: Get low amplitude
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowAmpB(int index)
{
    if (FHasLowFreq && index >= -150 && index <= 150)
        return FLowBAmpArr[150 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowPhaseB
#
#   Purpose....: Get low phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetLowPhaseB(int index)
{
    int val = 0;
    double dval;

    if (FHasLowFreq && index >= -150 && index <= 150)
        val = FLowBPhaseArr[150 + index];

    dval = (double)val / (double)0x100000000L;
    return dval;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowDiff
#
#   Purpose....: Get low chan diff
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetLowDiff()
{
    if (FHasLowFreq)
        return FLowDiff;
    else
        return 0.0;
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
#   Name       : TPulse::GetHighAmpA
#
#   Purpose....: Get high amplitude
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetHighAmpA(int index)
{
    if (FHasHighFreq && index >= -150 && index <= 150)
        return FHighAAmpArr[150 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighPhaseA
#
#   Purpose....: Get high phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetHighPhaseA(int index)
{
    int val = 0;
    double dval;

    if (FHasHighFreq && index >= -150 && index <= 150)
        val = FHighAPhaseArr[150 + index];

    dval = (double)val / (double)0x100000000L;
    return dval;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighAmpB
#
#   Purpose....: Get high amplitude
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetHighAmpB(int index)
{
    if (FHasHighFreq && index >= -150 && index <= 150)
        return FHighBAmpArr[150 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighPhaseB
#
#   Purpose....: Get high phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetHighPhaseB(int index)
{
    int val = 0;
    double dval;

    if (FHasHighFreq && index >= -150 && index <= 150)
        val = FHighBPhaseArr[150 + index];

    dval = (double)val / (double)0x100000000L;
    return dval;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighDiff
#
#   Purpose....: Get high chan diff
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetHighDiff()
{
    if (FHasHighFreq)
        return FHighDiff;
    else
        return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelHighAmp
#
#   Purpose....: Get relative high amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelHighAmp(int index)
{
    if (FUseA)
        index = index - FMaxHighAInd + FMaxLowAInd;
    else
        index = index - FMaxHighBInd + FMaxLowBInd;

    if (FHasHighFreq && index >= -150 && index <= 150)
    {
        if (FUseA)
            return FHighAAmpArr[150 + index];
        else
            return FHighBAmpArr[150 + index];
    }
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelHighPhase
#
#   Purpose....: Get relative high phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetRelHighPhase(int index)
{
    int val = 0;
    double dval;

    if (FUseA)
        index = index - FMaxHighAInd + FMaxLowAInd;
    else
        index = index - FMaxHighBInd + FMaxLowBInd;

    if (FHasHighFreq && index >= -150 && index <= 150)
    {
        if (FUseA)
            val = FHighAPhaseArr[150 + index];
        else
            val = FHighBPhaseArr[150 + index];
    }

    dval = (double)val / (double)0x100000000L;
    return dval;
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
#   Name       : TPulse::SetupIncr
#
#   Purpose....: Setup freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::SetupIncr(int freq)
{
    double val;
    int f = freq / 1000;

    val = (double)f / 750000.0;
    val = val * (double)0x100000000L;
    FIncr = (int)(val + 0.5);

    FPeriod = 1000000.0 / (double)f;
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
void TPulse::CalcAmp(int *indata, int samples, int size, int *amp, int *phase)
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
    int intervals = samples / size - 1;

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
#   Name       : TPulse::SetupSmoothAmp
#
#   Purpose....: Smooth smooth amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::SetupSmoothAmp(int *amp, int *buf, int samples, int diff, int size)
{
    int i;
    int j;
    int w;
    int lsum;
    int vsum;

    for (i = 0; i < samples; i++)
    {
        w = 128;
        lsum = w;
        vsum = w * amp[i];

        for (j = 1; j <= size; j++)
        {
            w -= diff;

            if (w > 0)
            {
                if (i - j >= 0)
                {
                    lsum += w;
                    vsum += w * amp[i - j];
                }

                if (i + j < samples)
                {
                    lsum += w;
                    vsum += w * amp[i + j];
                }
            }
            else
                break;
        }
        buf[i] = vsum / lsum;
    }
}

/*##########################################################################
#
#   Name       : TPulse::SetupSmoothPhase
#
#   Purpose....: Smooth smooth phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::SetupSmoothPhase(int *phase, int *buf, int samples, int diff, int size)
{
    int i;
    int j;
    int w;
    int lsum;
    long long vsum;

    for (i = 0; i < samples; i++)
    {
        w = 128;
        lsum = w;
        vsum = (long long)w * (long long)phase[i];

        for (j = 1; j <= size; j++)
        {
            w -= diff;

            if (w > 0)
            {
                if (i - j >= 0)
                {
                    lsum += w;
                    vsum += (long long)w * (long long)phase[i - j];
                }

                if (i + j < samples)
                {
                    lsum += w;
                    vsum += (long long)w * (long long)phase[i + j];
                }
            }
            else
                break;
        }

        vsum = vsum / lsum;
        buf[i] = (int)vsum;
    }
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
#   Name       : TPulse::SmoothAmp
#
#   Purpose....: Smooth amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::SmoothAmp(int *data, int samples, int phase, int *amp, int *pherr, int index)
{
    int *tbuf = FTempArr;
    int incr = FIncr;
    unsigned int perr;
    unsigned int cerr;
    int i;
    int diff;
    int count;

    perr = CalcFmMse(data, samples, amp, pherr, phase, incr);
    perr += perr / 8;

    for (i = 0; i < 16; i++)
    {
        diff = 4 * (i + index + 2);
        count = 128 / diff;

        if (count > 1)
        {
            SetupSmoothAmp(amp, tbuf, samples, diff, count);
            cerr = CalcFmMse(data, samples, tbuf, pherr, phase, incr);
            if (cerr < perr)
                break;
        }
        else
            break;
    }

    if (cerr < perr)
        for (i = 0; i < samples; i++)
            amp[i] = tbuf[i];
}

/*##########################################################################
#
#   Name       : TPulse::SmoothPhase
#
#   Purpose....: Smooth phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::SmoothPhase(int *data, int samples, int phase, int *amp, int *pherr, int index)
{
    int *tbuf = FTempArr;
    int incr = FIncr;
    unsigned int perr;
    unsigned int cerr;
    int i;
    int diff;
    int count;

    perr = CalcFmMse(data, samples, amp, pherr, phase, incr);
    perr += perr / 8;

    for (i = 0; i < 16; i++)
    {
        diff = 4 * (i + index + 2);
        count = 128 / diff;

        if (count > 1)
        {
            SetupSmoothPhase(pherr, tbuf, samples, diff, count);
            cerr = CalcFmMse(data, samples, amp, tbuf, phase, incr);
            if (cerr < perr)
                break;
        }
        else
            break;
    }

    if (cerr < perr)
        for (i = 0; i < samples; i++)
            pherr[i] = tbuf[i];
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
    int i;

    for (i = 0; i < samples; i++)
        tbuf[i] = amp[i];

    perr = CalcFmMse(data, samples, amp, pherr, phase, incr);

    SetupLinear(amp, samples, low, high);
    cerr = CalcFmMse(data, samples, amp, pherr, phase, incr);

    dval = (double)cerr / (double)samples;
    dval = 2.0 * sqrt(dval);
    diff = (int)dval;

    while (diff)
    {
        SetupLinear(amp, samples, low - diff, high);
        err = CalcFmMse(data, samples, amp, pherr, phase, incr);
        if (err < cerr && low >= diff)
        {
            low -= diff;
            cerr = err;
        }
        else
        {
            SetupLinear(amp, samples, low + diff, high);
            err = CalcFmMse(data, samples, amp, pherr, phase, incr);
            if (err < cerr)
            {
                low += diff;
                cerr = err;
            }
        }

        SetupLinear(amp, samples, low, high - diff);
        err = CalcFmMse(data, samples, amp, pherr, phase, incr);
        if (err < cerr && high >= diff)
        {
            high -= diff;
            cerr = err;
        }
        else
        {
            SetupLinear(amp, samples, low, high + diff);
            err = CalcFmMse(data, samples, amp, pherr, phase, incr);
            if (err < cerr)
            {
                high += diff;
                cerr = err;
            }
        }
        diff = diff * 2 / 3;
    }

    if (cerr > perr)
    {
        for (i = 0; i < samples; i++)
            amp[i] = tbuf[i];

        return true;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : TPulse::ScaleAmp
#
#   Purpose....: Scale amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::ScaleAmp(int *amp, int samples, int ref, int curr)
{
    int i;
    int val;

    for (i = 0; i < samples; i++)
    {
        val = amp[i];
        val = val * curr / ref;
        amp[i] = val;
    }
}

/*##########################################################################
#
#   Name       : TPulse::CalcPhaseDiff
#
#   Purpose....: Calculate phase difference
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::CalcPhaseDiff(int *data, int samples, int phase, int *amp, int *pherr)
{
    unsigned int perr;
    unsigned int err;
    int incr = FIncr;
    int sdiff = 0;
    int pdiff;
    int ph = phase;
    double val;
    bool changed;

    perr = CalcFmMse(data, samples, amp, pherr, phase, incr);
    err = CalcFmMse(data - 1, samples, amp, pherr, phase, incr);

    if (err < perr)
    {
        while (err < perr)
        {
            data--;
            sdiff--;
            perr = err;
            err = CalcFmMse(data - 1, samples, amp, pherr, phase, incr);
        }
    }
    else
    {
        err = CalcFmMse(data + 1, samples, amp, pherr, phase, incr);

        if (err < perr)
        {
            while (err < perr)
            {
                data++;
                sdiff++;
                perr = err;
                err = CalcFmMse(data + 1, samples, amp, pherr, phase, incr);
            }
        }
    }

    ph = phase;

    pdiff = 0x200000;

    while (pdiff > 0x4000)
    {
        changed = false;

        err = CalcFmMse(data, samples, amp, pherr, ph + pdiff, incr);
        if (err < perr)
        {
            ph += pdiff;
            perr = err;
            changed = true;
        }
        else
        {
            err = CalcFmMse(data, samples, amp, pherr, ph - pdiff, incr);
            if (err < perr)
            {
                ph -= pdiff;
                perr = err;
                changed = true;
            }
        }

        if (!changed)
            pdiff = pdiff >> 1;
    }

    pdiff = ph - phase;
    val = FPeriod * (double)pdiff / (double)FIncr;
    val += 4.0 / 3.0 * (double)sdiff;

    return val;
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
#   Name       : TPulse::Update
#
#   Purpose....: Update amp & phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::Update(int *data, int size)
{
    int *amp_arr;
    int *phase_arr;
    int phase;
    int phsize;
    int tries;
    int i;
    int pos;
    int ph;
    double val;
    int intervals = 451 / size - 1;
    int samples = size * intervals;
    bool changed = true;
    unsigned int err;

    data -= samples / 2;

    val = CalcPhase(data, samples, 0, FIncr);
    val = val * (double)0x7FFFFFFF;
    phase = (int)val;

    amp_arr = FTempAmp + 300 - samples / 2;
    phase_arr = FTempPhase + 300 - samples / 2;

    phsize = 0;
    for (i = 0; i < size; i++)
        phsize += FIncr;

    for (tries = 0; tries < 10 && changed; tries++)
    {
        changed = false;

        SmoothAmp(data, samples, phase, amp_arr, phase_arr, tries);
        SmoothPhase(data, samples, phase, amp_arr, phase_arr, tries);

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

    return phase;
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
    int pos;
    int i;
    int rel;
    int val;
    int f;
    int size;
    int maxval;
    int diff;
    int *amp_arr;
    int *phase_arr;

    if (FUseA)
        rel = FMaxLowAInd;
    else
        rel = FMaxLowBInd;

    rel -= 43;

    if (rel > 250 && rel < 7800)
    {
        FHasLowFreq = true;

        if (FUseA)
            data = FLowA + rel;
        else
            data = FLowB + rel;

        FLowFreq = CalcFreq(data - 150, 301, FLowFreq);

        for (i = 0; i < 601; i++)
        {
            FTempAmp[i] = 0;
            FTempPhase[i] = 0;
        }

        SetupIncr(FLowFreq);

        f = FLowFreq / 1000;
        size = 750000 / f;

        if (FUseA)
            data = FChanA + rel;
        else
            data = FChanB + rel;

        amp_arr = FTempAmp + 300 - 451 / 2;
        phase_arr = FTempPhase + 300 - 451 / 2;
        CalcAmp(data - 450 / 2, 451, size, amp_arr, phase_arr);

        Update(data, size);

        amp_arr = FTempAmp + 300 - 31;
        phase_arr = FTempPhase + 300 - 31;

        maxval = 0;
        diff = 0;

        for (i = 0; i < 63; i++)
        {
            val = amp_arr[i];
            if (val > maxval)
            {
                maxval = val;
                diff = i - 31;
            }
        }

        amp_arr = FTempAmp;
        phase_arr = FTempPhase;

        pos = 150 + diff;

        if (FUseA)
        {
            for (i = 0; i < 301; i++)
            {
                val = amp_arr[pos];;
                FLowAAmpArr[i] = val;

                val = phase_arr[pos];
                FLowAPhaseArr[i] = val;
                pos++;
            }

            FLowAPos = FMaxLowAInd + diff;
        }
        else
        {
            for (i = 0; i < 301; i++)
            {
                val = amp_arr[pos];;
                FLowBAmpArr[i] = val;

                val = phase_arr[pos];
                FLowBPhaseArr[i] = val;
                pos++;
            }

            FLowBPos = FMaxLowBInd + diff;
        }

        if (FUseA)
        {
            rel = FLowAPos + diff;
            data = FChanB + rel;
        }
        else
        {
            rel = FLowBPos + diff;
            data = FChanA + rel;
        }

        amp_arr = FTempAmp + 300 - 451 / 2;
        phase_arr = FTempPhase + 300 - 451 / 2;
        CalcAmp(data - 450 / 2, 451, size, amp_arr, phase_arr);

        Update(data, size);

        amp_arr = FTempAmp + 300 - 31;
        phase_arr = FTempPhase + 300 - 31;

        maxval = 0;
        diff = 0;

        for (i = 0; i < 63; i++)
        {
            val = amp_arr[i];
            if (val > maxval)
            {
                maxval = val;
                diff = i - 31;
            }
        }

        amp_arr = FTempAmp;
        phase_arr = FTempPhase;

        pos = 150 + diff;

        if (FUseA)
        {
            for (i = 0; i < 301; i++)
            {
                val = amp_arr[pos];;
                FLowBAmpArr[i] = val;

                val = phase_arr[pos];
                FLowBPhaseArr[i] = val;
                pos++;
            }

            FLowBPos = FLowAPos + diff;
        }
        else
        {
            for (i = 0; i < 301; i++)
            {
                val = amp_arr[pos];;
                FLowAAmpArr[i] = val;

                val = phase_arr[pos];
                FLowAPhaseArr[i] = val;
                pos++;
            }

            FLowAPos = FLowBPos + diff;
        }

        if (FUseA)
            FLowDiff = 4.0 / 3.0 * (double)diff;
        else
            FLowDiff = -4.0 / 3.0 * (double)diff;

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
    int pos;
    int i;
    int rel;
    int val;
    double dval;
    int f;
    int size;
    int maxval;
    int diff;
    double phase;
    int *amp_arr;
    int *phase_arr;
    unsigned int err;

    if (FUseA)
        rel = FMaxHighAInd;
    else
        rel = FMaxHighBInd;

    rel -= 35;

    if (rel > 250 && rel < 7800)
    {
        FHasHighFreq = true;

        if (FUseA)
            data = FHighA + rel;
        else
            data = FHighB + rel;

        FHighFreq = SelectHighFreq(data - 150, 301);
        FHighFreq = CalcFreq(data - 150, 301, FHighFreq);

        for (i = 0; i < 601; i++)
        {
            FTempAmp[i] = 0;
            FTempPhase[i] = 0;
        }

        SetupIncr(FHighFreq);

        f = FHighFreq / 5000;
        size = 750000 / f;

        if (FUseA)
            data = FChanA + rel;
        else
            data = FChanB + rel;

        amp_arr = FTempAmp + 300 - 451 / 2;
        phase_arr = FTempPhase + 300 - 451 / 2;
        CalcAmp(data - 450 / 2, 451, size, amp_arr, phase_arr);

        Update(data, size);

        data = FChanA + rel;
        phase = CalcPhase(data - 60, 121, 0, FIncr);

        data = FChanB + rel;
        dval = CalcPhase(data - 60, 121, 0, FIncr);

        phase -= dval;
        FHighDiff = (double)SPEED_OF_LIGHT / (double)FHighFreq * phase;

        amp_arr = FTempAmp + 150;
        phase_arr = FTempPhase + 150;
        err = CalcFmMse(data - 150, 301, amp_arr, phase_arr, phase, FIncr);

        amp_arr = FTempAmp + 300 - 31;
        phase_arr = FTempPhase + 300 - 31;

        maxval = 0;
        diff = 0;

        for (i = 0; i < 63; i++)
        {
            val = amp_arr[i];
            if (val > maxval)
            {
                maxval = val;
                diff = i - 31;
            }
        }

        amp_arr = FTempAmp;
        phase_arr = FTempPhase;

        pos = 150 + diff;

        if (FUseA)
        {
            for (i = 0; i < 301; i++)
            {
                val = amp_arr[pos];;
                FHighAAmpArr[i] = val;

                val = phase_arr[pos];
                FHighAPhaseArr[i] = val;
                pos++;
            }

            FHighAPos = FMaxHighAInd + diff;
        }
        else
        {
            for (i = 0; i < 301; i++)
            {
                val = amp_arr[pos];;
                FHighBAmpArr[i] = val;

                val = phase_arr[pos];
                FHighBPhaseArr[i] = val;
                pos++;
            }

            FHighBPos = FMaxHighBInd + diff;
        }

        if (FUseA)
        {
            rel = FHighAPos + diff;
            data = FChanB + rel;
        }
        else
        {
            rel = FHighBPos + diff;
            data = FChanA + rel;
        }

        amp_arr = FTempAmp + 300 - 451 / 2;
        phase_arr = FTempPhase + 300 - 451 / 2;
        CalcAmp(data - 450 / 2, 451, size, amp_arr, phase_arr);

        Update(data, size);

        amp_arr = FTempAmp + 300 - 31;
        phase_arr = FTempPhase + 300 - 31;

        maxval = 0;
        diff = 0;

        for (i = 0; i < 63; i++)
        {
            val = amp_arr[i];
            if (val > maxval)
            {
                maxval = val;
                diff = i - 31;
            }
        }

        amp_arr = FTempAmp;
        phase_arr = FTempPhase;

        pos = 150 + diff;

        if (FUseA)
        {
            for (i = 0; i < 301; i++)
            {
                val = amp_arr[pos];;
                FHighBAmpArr[i] = val;

                val = phase_arr[pos];
                FHighBPhaseArr[i] = val;
                pos++;
            }

            FHighBPos = FHighAPos + diff;
        }
        else
        {
            for (i = 0; i < 301; i++)
            {
                val = amp_arr[pos];;
                FHighAAmpArr[i] = val;

                val = phase_arr[pos];
                FHighAPhaseArr[i] = val;
                pos++;
            }

            FHighAPos = FHighBPos + diff;
        }

        if (FUseA)
            FHighDiff = 4.0 / 3.0 * (double)diff;
        else
            FHighDiff = -4.0 / 3.0 * (double)diff;

    }
}
