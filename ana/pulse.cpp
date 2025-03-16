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
#define PI              3.1415926

// A: 40-50 MHz
// B: 244-266 MHz
// control: 202-240 MHz

double la1[] = {1.0, 1.6410733812092972, -0.777479477722733};
double lb1[] = {0.022155931940104887, 0.04431186388020977, 0.022155931940104887};

double la2[] = {1.0, 1.6067747530387229, -0.8103483015411304};
double lb2[] = {0.03125, 0.0625, 0.03125};

double la3[] = {1.0, 1.719906817847679, -0.8130603353040622};
double lb3[] = {0.5, -1, 0.5};

double la4[] = {1.0, 1.8223620633817972, -0.8878849828577842};
double lb4[] = {0.5, -1, 0.5};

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
TPulse::TPulse(struct TFilterData *data)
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
    struct TFilterRaw *raw = data->RawArr;

    for (i = 0; i < 8128; i++)
    {
        FChanA[i] = raw->AmpA;
        FChanB[i] = raw->AmpB;
        raw++;
    }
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

    FMaxLowAVal = 0;
    FMaxLowBVal = 0;

    FMaxHighAVal = 0;
    FMaxHighBVal = 0;

    for (i = 0; i < 8128; i++)
    {
        rval = FChanA[i];
        val = lst1a.Add(rval);
        val = lst2a.Add(val);
        val = lst3a.Add(val);
        val = lst4a.Add(val);
        FLowA[i] = val;

        if (val < 0)
            val = -val;

        if (val > FMaxLowAVal)
        {
            FMaxLowAVal = val;
            FMaxLowAInd = i;
        }

        rval = FChanB[i];
        val = lst1b.Add(rval);
        val = lst2b.Add(val);
        val = lst3b.Add(val);
        val = lst4b.Add(val);

        FLowB[i] = val;

        if (val < 0)
            val = -val;

        if (val > FMaxLowBVal)
        {
            FMaxLowBVal = val;
            FMaxLowBInd = i;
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
    }

    if (FMaxLowAVal >= FMaxLowBVal)
        FUseA = true;
    else
        FUseA = false;

     Calc18();
     Calc17();
     Calc16();
     Calc15();
     CalcLowFreq();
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
#   Name       : TPulse::GetControl
#
#   Purpose....: Get control frequency value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetControl(int index)
{
    int val;

    if (FUseA)
        val = FControlA[index];
    else
        val = FControlB[index];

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
#   Name       : TPulse::GetRelControl
#
#   Purpose....: Get relative control frequency value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelControl(int index)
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
            val = FControlA[rel];
        else
            val = FControlB[rel];
    }
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::Calc18
#
#   Purpose....: Get freq 18
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::Calc18()
{
    long long temp;
    int incr;
    int rel;
    int *data;
    int pos = 0;
    int i;
    double sval;
    double cval;
    double val;
    double pval;

    temp = 0x100000000 / 18;
    incr = (int)temp;

    if (FUseA)
        rel = FMaxLowAInd;
    else
        rel = FMaxLowBInd;

    if (rel > 300 && rel < 7500)
    {
        if (FUseA)
            data = FLowA + rel - 300;
        else
            data = FLowB + rel - 300;

        pval = 0.5;
        for (i = -300; i <= 300; i++)
        {
           sval = (double)CalcSin(data, 18, pos, incr);
           cval = (double)CalcCos(data, 18, pos, incr);
           val = atan2(cval, sval) / PI;
           if (val < 0)
               val += 1.0;

           while (val - pval > 0.5)
               val -= 1.0;

           while (val - pval < -0.5)
               val += 1.0;

           FPhase18[i + 300] = val;
           pval = val;

           val = (sval * sval + cval * cval) / 18;
           FPower18[i + 300] = sqrt(val);

           pos += incr;
           data++;
        }
    }
}

/*##########################################################################
#
#   Name       : TPulse::Calc17
#
#   Purpose....: Get freq 17
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::Calc17()
{
    long long temp;
    int incr;
    int rel;
    int *data;
    int pos = 0;
    int i;
    double sval;
    double cval;
    double val;
    double pval;

    temp = 0x100000000 / 17;
    incr = (int)temp;

    if (FUseA)
        rel = FMaxLowAInd;
    else
        rel = FMaxLowBInd;

    if (rel > 300 && rel < 7500)
    {
        if (FUseA)
            data = FLowA + rel - 300;
        else
            data = FLowB + rel - 300;

        pval = 0.5;
        for (i = -300; i <= 300; i++)
        {
           sval = (double)CalcSin(data, 17, pos, incr);
           cval = (double)CalcCos(data, 17, pos, incr);
           val = atan2(cval, sval) / PI;
           if (val < 0)
               val += 1.0;

           while (val - pval > 0.5)
               val -= 1.0;

           while (val - pval < -0.5)
               val += 1.0;

           FPhase17[i + 300] = val;
           pval = val;

           val = (sval * sval + cval * cval) / 17;
           FPower17[i + 300] = sqrt(val);

           pos += incr;
           data++;
        }
    }
}

/*##########################################################################
#
#   Name       : TPulse::Calc16
#
#   Purpose....: Get freq 16
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::Calc16()
{
    long long temp;
    int incr;
    int rel;
    int *data;
    int pos = 0;
    int i;
    double sval;
    double cval;
    double val;
    double pval;

    temp = 0x100000000 / 16;
    incr = (int)temp;

    if (FUseA)
        rel = FMaxLowAInd;
    else
        rel = FMaxLowBInd;

    if (rel > 300 && rel < 7500)
    {
        if (FUseA)
            data = FLowA + rel - 300;
        else
            data = FLowB + rel - 300;

        pval = 0.5;
        for (i = -300; i <= 300; i++)
        {
           sval = (double)CalcSin(data, 16, pos, incr);
           cval = (double)CalcCos(data, 16, pos, incr);
           val = atan2(cval, sval) / PI;
           if (val < 0)
               val += 1.0;

           while (val - pval > 0.5)
               val -= 1.0;

           while (val - pval < -0.5)
               val += 1.0;

           FPhase16[i + 300] = val;
           pval = val;

           val = (sval * sval + cval * cval) / 16;
           FPower16[i + 300] = sqrt(val);

           pos += incr;
           data++;
        }
    }
}

/*##########################################################################
#
#   Name       : TPulse::Calc15
#
#   Purpose....: Get freq 15
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::Calc15()
{
    long long temp;
    int incr;
    int rel;
    int *data;
    int pos = 0;
    int i;
    double sval;
    double cval;
    double val;
    double pval;

    temp = 0x100000000 / 15;
    incr = (int)temp;

    if (FUseA)
        rel = FMaxLowAInd;
    else
        rel = FMaxLowBInd;

    if (rel > 300 && rel < 7500)
    {
        if (FUseA)
            data = FLowA + rel - 300;
        else
            data = FLowB + rel - 300;

        pval = 0.5;
        for (i = -300; i <= 300; i++)
        {
           sval = (double)CalcSin(data, 15, pos, incr);
           cval = (double)CalcCos(data, 15, pos, incr);
           val = atan2(cval, sval) / PI;
           if (val < 0)
               val += 1.0;

           while (val - pval > 0.5)
               val -= 1.0;

           while (val - pval < -0.5)
               val += 1.0;

           FPhase15[i + 300] = val;
           pval = val;

           val = (sval * sval + cval * cval) / 15;
           FPower15[i + 300] = sqrt(val);

           pos += incr;
           data++;
        }
    }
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
    double *p18 = FPhase18 + 5;
    double *p17 = FPhase17 + 5;
    double *p16 = FPhase16 + 5;
    double *p15 = FPhase15 + 5;
    double arr[4];
    int i;

    for (i = -59; i < 59; i++)
    {
        arr[0] = p18[5] - p18[0];
        arr[1] = p17[5] - p17[0];
        arr[2] = p16[5] - p16[0];
        arr[3] = p15[5] - p15[0];

        p18 += 5;
        p17 += 5;
        p16 += 5;
        p15 += 5;
    }
}
