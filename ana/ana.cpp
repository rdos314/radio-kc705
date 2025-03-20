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

        if (i < 205)
            a += 1.56;
        else
            a -= 0.62;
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
#   Name       : CalcAmp2
#
#   Purpose....: Calc squared amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int CalcAmp2(int *data, int samples, int incr)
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
#   Name       : CalcAmp
#
#   Purpose....: Calc amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int CalcAmp(int *data, int samples, int incr)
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
#   Name       : CalckHzAmp2
#
#   Purpose....: Calc squared amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int CalckHzAmp2(int *data, int samples, int f)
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
#   Name       : SelectFreq
#
#   Purpose....: Select initial freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int SelectFreq(int *data, int samples)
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
#   Name       : FindPeak
#
#   Purpose....: Find peek position
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int *FindPeak(int *data, int *amp, int samples)
{
    int i;
    int max_ind;
    int start;
    int val;
    int max_val = 0;

    for (i = 0; i < samples; i++)
    {
        if (amp[i] > max_val)
        {
            max_val = amp[i];
            max_ind = i;
        }
    }

    max_val = 0;
    start = max_ind - 100;

    for (i = 0; i < 200; i++)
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
    max_ind -= 10;

    return data + max_ind;
}

/*##########################################################################
#
#   Name       : CalcFreq
#
#   Purpose....: Calc freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int CalcFreq(int *data, int samples, int freq)
{
    int f;
    double val;
    int incr;
    int amp;
    int max_amp;
    int diff;

    f = freq / 1000;
    diff = 750;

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
#   Name       : FreqToIncr
#
#   Purpose....: Convert freq to incr
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int FreqToIncr(int freq)
{
    double val;
    int f = freq / 1000;

    val = (double)f / 750000.0;
    val = val * (double)0x100000000L;
    return (int)(val + 0.5);
}

/*##########################################################################
#
#   Name       : AdjustSamples
#
#   Purpose....: Adjust samples to nearest period
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int AdjustSamples(int samples, int freq)
{
    int periods;
    int f = freq / 1000;

    periods = samples * f / 750000;
    return periods * 750000 / f;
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
int CalcPhase(int *data, int samples, int incr)
{
    double val;

    val = CalcPhase(data, samples, 0, incr);
    val = val * (double)0x7FFFFFFF;
    return (int)val;
}

/*##########################################################################
#
#   Name       : CalcAmp
#
#   Purpose....: Calc amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void CalcAmp(int *data, int samples, int freq, int phase, int incr, int *amp)
{
    int size;
    int pos;
    int intervals;
    int val;
    int diff;
    int base;
    int i;
    int j;
    int f = freq / 1000;

    size = 750000 / f / 2;
    intervals = samples / size - 1;

    pos = size / 2;
    val = CalcAmp(data, pos, incr);
    for (i = 0; i < pos; i++)
        amp[i] = val;

    data += size;
    base = val;

    for (i = 0; i < intervals; i++)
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

}

/*##########################################################################
#
#   Name       : SetupLinear
#
#   Purpose....: Setup linear
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void SetupLinear(int *buf, int samples, int low, int high)
{
    int diff;
    int i;
    int val;

    diff = high - low;
                 
    for (i = 0; i < samples; i++)
    {
        val = low + diff * i / samples;
        if (val > 0)
            buf[i] = val;
        else
            buf[i] = 0;
    }
}

/*##########################################################################
#
#   Name       : SetupPeak
#
#   Purpose....: Setup peak
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void SetupPeak(int *buf, int samples, int mpos, int low, int mid, int high)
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
#   Name       : SetupExp
#
#   Purpose....: Setup exp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void SetupExp(int *buf, int samples, int start, double fact)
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
#   Name       : UpdateLinearAmp
#
#   Purpose....: Update linear amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool UpdateLinearAmp(int *data, int samples, int phase, int incr, int *amp, int *tbuf)
{
    int sum;
    int val;
    int i;
    int err;
    int cerr;
    int perr;
    int diff;
    int low, high;
    double dval;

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
        if (err < cerr)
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
    high = val;

    dval = (double)cerr / (double)samples;
    dval = 2.0 * sqrt(dval);
    diff = (int)dval;

    while (diff)
    {
        SetupLinear(tbuf, samples, low - diff, high + diff);
        err = CalcAmMse(data, samples, tbuf, phase, incr);
        if (err < cerr)
        {
            low -= diff;
            high += diff;
            cerr = err;
        }
        else
        {
            SetupLinear(tbuf, samples, low + diff, high - diff);
            err = CalcAmMse(data, samples, tbuf, phase, incr);
            if (err < cerr)
            {
                low += diff;
                high -= diff;
                cerr = err;
            }
        }
        diff = diff * 2 / 3;
    }

    if (cerr < perr)
    {
        SetupLinear(amp, samples, low, high);
        return true;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : UpdatePeakAmp
#
#   Purpose....: Update peak amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool UpdatePeakAmp(int *data, int samples, int phase, int incr, int *amp, int *tbuf)
{
    int sum;
    int val;
    int i;
    int err;
    int cerr;
    int perr;
    int diff;
    int low, high, mid;
    int mpos = samples / 2;
    double dval;
    bool changed;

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
        if (err < cerr)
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
        if (err < cerr)
        {
            low -= diff;
            mid += diff;
            cerr = err;
        }
        else
        {
            SetupPeak(tbuf, samples, mpos, low + diff, mid - diff, high);
            err = CalcAmMse(data, samples, tbuf, phase, incr);
            if (err < cerr)
            {
                low += diff;
                mid -= diff;
                cerr = err;
            }
        }

        SetupPeak(tbuf, samples, mpos, low - diff, mid, high + diff);
        err = CalcAmMse(data, samples, tbuf, phase, incr);
        if (err < cerr)
        {
            low -= diff;
            high += diff;
            cerr = err;
        }
        else
        {
            SetupPeak(tbuf, samples, mpos, low + diff, mid, high - diff);
            err = CalcAmMse(data, samples, tbuf, phase, incr);
            if (err < cerr)
            {
                low += diff;
                high -= diff;
                cerr = err;
            }
        }

        SetupPeak(tbuf, samples, mpos, low, mid - diff, high + diff);
        err = CalcAmMse(data, samples, tbuf, phase, incr);
        if (err < cerr)
        {
            mid -= diff;
            high += diff;
            cerr = err;
        }
        else
        {
            SetupPeak(tbuf, samples, mpos, low, mid + diff, high - diff);
            err = CalcAmMse(data, samples, tbuf, phase, incr);
            if (err < cerr)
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
        SetupPeak(tbuf, samples, mpos, low, mid, high);
        return true;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : FixedLinearAmp
#
#   Purpose....: Fixed linear amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool FixedLinearAmp(int *data, int samples, int phase, int incr, int *amp, int *tbuf, int start)
{
    int val;
    int i;
    int err;
    int cerr;
    int perr;
    int diff;
    int high;
    double dval;

    perr = CalcAmMse(data, samples, amp, phase, incr);

    cerr = CalcMse(data, samples, start, phase, incr);

    high = start;

    dval = (double)cerr / (double)samples;
    dval = 2.0 * sqrt(dval);
    diff = (int)dval;

    while (diff)
    {
        SetupLinear(tbuf, samples, start, high + diff);
        err = CalcAmMse(data, samples, tbuf, phase, incr);
        if (err < cerr)
        {
            high += diff;
            cerr = err;
        }
        else
        {
            SetupLinear(tbuf, samples, start, high - diff);
            err = CalcAmMse(data, samples, tbuf, phase, incr);
            if (err < cerr)
            {
                high -= diff;
                cerr = err;
            }
        }
        diff = diff * 2 / 3;
    }

    if (cerr < perr)
    {
        SetupLinear(amp, samples, start, high);
        return true;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : UpdateExpAmp
#
#   Purpose....: Update exponential amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool UpdateExpAmp(int *data, int samples, int phase, int incr, int *amp, int *tbuf)
{
    int val;
    int i;
    int err;
    int cerr;
    int perr;
    int start;
    int diff;
    double fact;
    double mult;
    double dval;
    bool changed = true;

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
#   Name       : FixedExpAmp
#
#   Purpose....: Fixed exponential amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool FixedExpAmp(int *data, int samples, int phase, int incr, int *amp, int *tbuf, int start)
{
    int val;
    int i;
    int err;
    int cerr;
    int perr;
    double fact;
    double mult;
    double dval;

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
    static int data[601];
    static int amp[601];
    static int tbuf[601];
    int incr;
    int phase = 0;
    double val;
    int i;
    int samples = 601;
    int freq;
    int finc;
    int size;
    int ph;
    int *dptr;
    int diff;

    val = 44.367 / 750.0;
    val = val * (double)0x100000000L;
    incr = (int)(val + 0.5);

    for (i = 0; i < 8; i++)
    {
        CreateSignal(data, 601, 500, phase, incr);
        freq = SelectFreq(data, samples);
        freq = CalcFreq(data, samples, freq);
        size = AdjustSamples(samples, freq);
        finc = FreqToIncr(freq);
        ph = CalcPhase(data, size, finc);
        CalcAmp(data, samples, freq, ph, finc, amp);
        dptr = FindPeak(data, amp, 601);
        diff = dptr - data;
        ph += diff * finc;
        UpdatePeakAmp(dptr, 20, ph, finc, amp, tbuf);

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

//    TestSin();

    RdosSetAdcAmpLimit(0, 250);
    RdosSetAdcPhaseLimit(0, 3500);
    RdosSetAdcChannels(0, 3);

    ana.StartUp(Start, Incr, 30);

    for(;;)
        RdosWaitMilli(500);
}
