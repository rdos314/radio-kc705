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
# signal.cpp
# Signal analysator
#
########################################################################*/

#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "rdos.h"
#include "adcana.h"
#include "sin.h"

#define PI 3.1415926373

/*##########################################################################
#
#   Name       : CreateSignal
#
#   Purpose....: Create signal
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void CreateSignal(int *data, int samples, int amp, int phase, int incr)
{
    int i;
    double val;
    double rel;
    double p;
    double d;
    double a = (double)amp;

    rel = (double)phase / (double)0x7FFFFFFF;
    p = rel * PI;

    rel = (double)incr / (double)0x7FFFFFFF;
    d = rel * PI;

    for (i = 0; i < samples; i++)
    {
        val = a * sin(p);
        data[i] = (int)(val + 0.5);
        p += d;
    }
}

/*##########################################################################
#
#   Name       : CalcPower
#
#   Purpose....: Calc power
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int CalcPower(int *data, int samples)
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
#   Name       : CalcPhase
#
#   Purpose....: Calc phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double CalcPhase(int *data, int samples, int phase, int incr)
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
#   Name       : CalcFreqError
#
#   Purpose....: Calc freq error
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int CalcFreqError(int *data, int samples, int incr)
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
    val = CalcPhase(data, samples, 0, incr);    
    val = val * (double)0x7FFFFFFF;
    phase = (int)val;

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
                perr = err;
                change = true;
            }
            else
            {
                err = CalcMse(data, samples, amp + diff, phase, incr);
                if (err < perr)
                {
                    amp += diff;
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
                perr = err;
                change = true;
            }
            else
            {
                err = CalcMse(data, samples, amp, phase + diff, incr);
                if (err < perr)
                {
                    phase += diff;
                    perr = err;
                    change = true;
                }
            }
            diff = diff >> 1;
        }
    }

    return perr;
}

/*##########################################################################
#
#   Name       : Calc
#
#   Purpose....: Calc optimal params
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int Calc(int *data, int samples)
{
    int f;
    double val;
    int phase;
    int err;
    int perr;
    int freq;
    int incr;    

    perr = CalcMse(data, samples, 0, 0, 0);

    for (f = 40; f <= 50; f++)
    {
        val = (double)f / 750.0;
        val = val * (double)0x100000000L;
        phase = (int)(val + 0.5);

        err = CalcFreqError(data, samples, phase);
        if (err < perr)
        {
            perr = err;
            freq = 1000000 * f;
        }
    }

    val = (double)freq / 750000000.0;
    val = val * (double)0x100000000L;
    phase = (int)(val + 0.5);

    val = 750000.0 / 750000000.0;
    val = val * (double)0x100000000L;
    incr = (int)(val + 0.5);

    while (incr > 0x10000 && perr > 1)
    {
        err = CalcFreqError(data, samples, phase + incr);
        if (err < perr)
        {
            perr = err;
            phase += incr;
        }
        else
        {
            err = CalcFreqError(data, samples, phase - incr);
            if (err < perr)
            {
                perr = err;
                phase -= incr;
            }
        }

        incr = incr * 2 / 3;
    }

    val = (double)phase / (double)0x100000000L;
    val = val * 750000.0;
    freq = (int)(val + 0.5);
    freq = 1000 * freq;

    return freq;
}

/*##########################################################################
#
#   Name       : TestSin
#
#   Purpose....: Test sin functions
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TestSin()
{
    int data[17];
    int incr;
    int phase = 0;
    double val;
    int i;
    int samples = 11;

    val = 44.367 / 750.0;
    val = val * (double)0x100000000L;
    incr = (int)(val + 0.5);

    for (i = 0; i < 8; i++)
    {
        CreateSignal(data, samples, 500, phase, incr);
        Calc(data, samples);

        phase += 0x20000000;
    }
}

/*##########################################################################
#
#   Name       : main
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int main(int argc, char **argv)
{
    TAdcAna ana(0);
    int Start = 40000000;
    int Incr =   1000000;

    TestSin();

    RdosSetAdcAmpLimit(0, 250);
    RdosSetAdcPhaseLimit(0, 3500);
    RdosSetAdcChannels(0, 3);

    ana.StartUp(Start, Incr, 30);

    for(;;)
        RdosWaitMilli(500);
}
