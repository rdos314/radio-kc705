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
#include "pchart.h"

#define SPEED_OF_LIGHT  299792458

// A: 40-50 MHz
// B: 244-266 MHz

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
    hst4b(ha4, hb4)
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

    FMaxAVal = 0;
    FMaxBVal = 0;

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

        if (val > FMaxAVal)
        {
            FMaxAVal = val;
            FMaxAInd = i;
        }

        rval = FChanB[i];
        val = lst1b.Add(rval);
        val = lst2b.Add(val);
        val = lst3b.Add(val);
        val = lst4b.Add(val);

        FLowB[i] = val;

        if (val < 0)
            val = -val;

        if (val > FMaxBVal)
        {
            FMaxBVal = val;
            FMaxBInd = i;
        }

        rval = FChanA[i];
        val = hst1a.Add(rval);
        val = hst2a.Add(val);
        val = hst3a.Add(val);
        val = hst4a.Add(val);
        FHighA[i] = val;

        rval = FChanB[i];
        val = hst1b.Add(rval);
        val = hst2b.Add(val);
        val = hst3b.Add(val);
        val = hst4b.Add(val);
        FHighB[i] = val;
    }

    if (FMaxAVal >= FMaxBVal)
        FUseA = true;
    else
        FUseA = false;
}

/*##########################################################################
#
#   Name       : TPulse::Draw
#
#   Purpose....: Draw graph
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::Draw(TPulseChart *pchart)
{
    int i;
    int midpos;
    double x, y;
    TChart *chart = pchart->FChart;

    if (FUseA)
        midpos = FMaxAInd;
    else
        midpos = FMaxBInd;

    if (midpos < 500 || midpos > 7000)
        return;

    chart->Clear();

    for (i = -300; i <= 300; i++)
    {
        x = 4.0 / 3.0 * (double)i;

        if (FUseA)
        {
            y = FChanA[midpos+i];
            chart->Add(0, x, y);

            y = FLowA[midpos+i];
            chart->Add(1, x, y);

            y = FHighA[midpos+i];
            chart->Add(2, x, y);
        }
        else
        {
            y = FChanB[midpos+i];
            chart->Add(0, x, y);

            y = FLowB[midpos+i];
            chart->Add(1, x, y);

            y = FHighB[midpos+i];
            chart->Add(2, x, y);
        }
    }

    chart->Draw();
}

/*##########################################################################
#
#   Name       : TPulse::GetLowPower
#
#   Purpose....: Get low frequency power
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowPower(int index)
{
    int val;

    if (FUseA)
        val = FLowA[index];
    else
        val = FLowB[index];

    return val * val;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighPower
#
#   Purpose....: Get high frequency power
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetHighPower(int index)
{
    int val;

    if (FUseA)
        val = FHighA[index];
    else
        val = FHighB[index];

    return val * val;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowRelPower
#
#   Purpose....: Get low frequency power
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowRelPower(int index)
{
    int rel;
    int val;

    if (FUseA)
        rel = index + FMaxAInd;
    else
        rel = index + FMaxBInd;

    if (rel >= 128 && rel < 8128)
    {
        if (FUseA)
            val = FLowA[rel];
        else
            val = FLowB[rel];
    }
    else
        val = 0;

    return val * val;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighRelPower
#
#   Purpose....: Get high frequency power
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetHighRelPower(int index)
{
    int rel;
    int val;

    if (FUseA)
        rel = index + FMaxAInd;
    else
        rel = index + FMaxBInd;

    if (rel >= 128 && rel < 8128)
    {
        if (FUseA)
            val = FHighA[rel];
        else
            val = FHighB[rel];
    }
    else
        val = 0;

    return val * val;
}
