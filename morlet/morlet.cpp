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
# morlet.cpp
# Complex morlet class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "str.h"
#include "morlet.h"

#define PI              3.1415926535897932384626433832795028841971693993751

/*##########################################################################
#
#   Name       : TMorlet::TMorlet
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TMorlet::TMorlet(double f, double fs, int periods)
{
    int p;
    int size;
    int ival;
    long long lval;
    double dval;
    double rho;
    double mult;
    double gaus;
    double incr = 2.0 * PI * f / fs;
    double sum = 0.0;
    double norm;
    double i, r;

    dval = (double)periods * fs / f;
    size = (int)(dval + 0.5);
    if ((size % 2) == 0)
        size++;

    FSize = size / 2;

    rho = (double)periods / incr;
    mult = -0.5 / rho / rho;

    FCosArr = new int[FSize];
    FSinArr = new int[FSize];

    for (p = 0; p < FSize; p++)
    {
        dval = (double)(p + 1);
        gaus = exp(mult * dval * dval);
        r = gaus * cos(dval * incr);
        if (r >= 0.0)
            ival = (int)(262144.0 * r + 0.5);
        else
            ival = -(int)(-262144.0 * r + 0.5);

        FCosArr[p] = ival;
        sum += r * r;

        i = gaus * sin(dval * incr);
        if (i >= 0.0)
            ival = (int)(262144.0 * i + 0.5);
        else
            ival = -(int)(-262144.0 * i + 0.5);

        FSinArr[p] = ival;
        sum += i * i;
    }

    FScale = sqrt(2.0) / (1.0 + 2.0 * sum);
    FSampleFreq = fs;
    FPhaseDiff = 0.0;
    FCurrPhase = 0.0;
    FWraps = 0;
    FCount = 0;
}

/*##########################################################################
#
#   Name       : TMorlet::~TMorlet
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TMorlet::~TMorlet()
{
    delete FCosArr;
    delete FSinArr;
}

/*##########################################################################
#
#   Name       : TMorlet::GetSize
#
#   Purpose....: Get size
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TMorlet::GetSize() const
{
    return FSize;
}

/*##########################################################################
#
#   Name       : TMorlet::Calc
#
#   Purpose....: Calc amp & phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TMorlet::Calc(int *base, double *phase) const
{
    int p;
    long long r;
    long long i = 0;
    int ival;
    int pos, neg;
    double val;
    double dr, di;
    double diff;

    r = base[0];
    r = r << 18;

    for (p = 0; p < FSize; p++)
    {
        pos = base[1 + p];
        neg = base[-1 - p];
        ival = (pos + neg) * FCosArr[p];
        r += ival;

        ival = (neg - pos) * FSinArr[p];
        i += ival;
    }

    dr = (double)r / 262144.0;
    di = (double)i / 262144.0 ;

    if (phase)
        *phase = atan2(di, dr) / 2.0 / PI;

    val = dr * dr + di * di;
    val = FScale * sqrt(val);
    return (int)(val + 0.5);
}

/*##########################################################################
#
#   Name       : TMorlet::Calc
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TMorlet::Calc(int *base)
{
    int p;
    long long r;
    long long i = 0;
    int ival;
    int pos, neg;
    double val;
    double dr, di;
    double diff;

    r = base[0];
    r = r << 18;

    for (p = 0; p < FSize; p++)
    {
        pos = base[1 + p];
        neg = base[-1 - p];
        ival = (pos + neg) * FCosArr[p];
        r += ival;

        ival = (neg - pos) * FSinArr[p];
        i += ival;
    }

    dr = (double)r / 262144.0;
    di = (double)i / 262144.0 ;

    val = atan2(di, dr) / 2.0 / PI;

    diff = val - FCurrPhase;
    FPhaseDiff = val - FCurrPhase;
    FCurrPhase = val;

    if (diff > 0.5)
    {
        FWraps--;
        FPhaseDiff -= 1.0;
    }

    if (diff < -0.5)
    {
        FWraps++;
        FPhaseDiff += 1.0;
    }

    FCount++;

    val = dr * dr + di * di;
    val = FScale * sqrt(val);
    return (int)(val + 0.5);
}

/*##########################################################################
#
#   Name       : TMorlet::GetPhase
#
#   Purpose....: Get phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TMorlet::GetPhase()
{
    return FCurrPhase;
}

/*##########################################################################
#
#   Name       : TMorlet::GetPhaseDiff
#
#   Purpose....: Get phase difference
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TMorlet::GetPhaseDiff()
{
    return FPhaseDiff;
}

/*##########################################################################
#
#   Name       : TMorlet::SetupFreq
#
#   Purpose....: Setup freq estimation
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TMorlet::SetupFreq()
{
    FBasePhase = FCurrPhase;
    FWraps = 0;
    FCount = 0;
}

/*##########################################################################
#
#   Name       : TMorlet::GetFreq
#
#   Purpose....: Get freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TMorlet::GetFreq()
{
    double ph;

    if (FCount)
    {
        ph = FCurrPhase - FBasePhase + (double)FWraps;
        return ph / (double)FCount * FSampleFreq;
    }
    else
        return 0.0;
}
