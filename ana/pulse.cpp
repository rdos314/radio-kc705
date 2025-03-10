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

double la1[] = {1.0, 1.7463519993160523, -0.8878253358347052};
double lb1[] = {0.013220781647854075, 0.02644156329570815, 0.013220781647854075};

double la2[] = {1.0, 1.778494914214068, -0.896829078263865};
double lb2[] = {0.25, -0.5, 0.25};

double la3[] = {1.0, 1.738358195434566, -0.9107073228623197};
double lb3[] = {0.015625, 0.03125, 0.015625};

double la4[] = {1.0, 1.8311572862904428, -0.9309943657486258};
double lb4[] = {0.25, -0.5, 0.25};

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
    lst4b(la4, lb4)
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
    }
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
    bool useA;
    TChart *chart = pchart->FChart;

    if (FMaxAVal >= FMaxBVal)
    {
        midpos = FMaxAInd;
        useA = true;
    }
    else
    {
        midpos = FMaxBInd;
        useA = false;
    }

    if (midpos < 350 || midpos > 7500)
        return;

    chart->Clear();

    for (i = -250; i <= 250; i++)
    {
        x = (double)i;
        if (useA)
            y = FChanA[midpos+i];
        else
            y = FChanB[midpos+i];
        chart->Add(0, x, y);

        if (useA)
            y = FLowA[midpos+i+50];
        else
            y = FLowA[midpos+i+50];
        chart->Add(1, x, y);
    }

    chart->Draw();
}
