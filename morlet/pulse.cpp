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

// low filt: 37.5-52.5 MHz
// high filt: 180.0-202.5 MHz

#define LOW_DELAY  61
#define HIGH_DELAY 48

double la1[] = {1.0, 1.7463519993160523, -0.8878253358347052};
double lb1[] = {0.013220781647854075, 0.02644156329570815, 0.013220781647854075};

double la2[] = {1.0, 1.778494914214068, -0.896829078263865};
double lb2[] = {0.25, -0.5, 0.25};

double la3[] = {1.0, 1.738358195434566, -0.9107073228623197};
double lb3[] = {0.015625, 0.03125, 0.015625};

double la4[] = {1.0, 1.8311572862904428, -0.9309943657486258};
double lb4[] = {0.25, -0.5, 0.25};

double ha1[] = {1.0, -0.01077374458966551, -0.8424048462509209};
double hb1[] = {0.12228115147709266, -0.24456230295418532, 0.12228115147709266};

double ha2[] = {1.0, -0.10542159124193924, -0.8426401926484688};
double hb2[] = {0.125, 0.25, 0.125};

double ha3[] = {1.0, 0.08849610909497047, -0.8834239113741228};
double hb3[] = {0.0625, -0.125, 0.0625};

double ha4[] = {1.0, -0.20667239595215095, -0.883965979357381};
double hb4[] = {0.0625, 0.125, 0.0625};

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

        a[i] = ac[i];
        b[i] = bc[i];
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
    double dval = (double)val;
    double acc;

    x[0] = dval;

    acc = x[2] * b[2];
    acc += x[1] * b[1];
    acc += x[0] * b[0];

    x[2] = x[1];
    x[1] = x[0];

    acc += y[2] * a[2];
    acc += y[1] * a[1];

    y[2] = y[1];
    y[1] = acc;

    return (int)(acc + 0.5);
}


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
int TMorlet::GetSize()
{
    return FSize;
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
TPulse::TPulse(int base, int incr, int limit)
{
    FDistance = 1.0;
    FAngle = 0.0;

    FFreqStart = base;
    FFreqEnd = base + 11 * incr;
    FAmpLimit = limit;
    FFreq = 0;
    NotifyDir = 0;
    NotifyAltDir = 0;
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
#   Name       : TPulse::SetupDirection
#
#   Purpose....: Setup direction
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::SetupDirection(double distance, double angle)
{
    FDistance = distance;
    FAngle = angle;
}

/*##########################################################################
#
#   Name       : TPulse::FindPulse
#
#   Purpose....: FindPulse
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::FindPulse(double cfreq, int periods, int MinAmp)
{
    bool ok = false;
    TMorlet *wave;
    int i;
    int *AmpA;
    int *AmpB;
    double *PhaseA;
    double *PhaseB;
    int val;
    int indA, indB;
    int maxA, maxB;
    double sp, cp, phase;
    double pdiff;
    double freqA, freqB;
    double freq;
    int wc;
    int start;
    int ps, pe, pl;
    double period;
    double psum, diff;
    int asum;
    double pinc;
    double pa, pb;

    AmpA = new int[900];
    AmpB = new int[900];

    PhaseA = new double[900];
    PhaseB = new double[900];

    wave = new TMorlet(cfreq, 750.0, periods);

    maxA = 0;
    maxB = 0;

    for (i = 0; i < 900; i++)
    {
        val = wave->Calc(FChanA + i + 3300);
        AmpA[i] = val;
        if (val > maxA)
        {
            indA = i;
            maxA = val;
        }
        PhaseA[i] = wave->GetPhase();

        val = wave->Calc(FChanB + i + 3300);
        AmpB[i] = val;
        if (val > maxB)
        {
            indB = i;
            maxB = val;
        }
        PhaseB[i] = wave->GetPhase();
    }

    FPulseStartA = 0;
    FPulseStartB = 0;
    FPulseLenA = 0;
    FPulseLenB = 0;

    for (i = indA; i >= 0; i--)
    {
        if (AmpA[i] > MinAmp)
            FPulseStartA = 3300 + i;
        else
            break;
    }

    for (i = indB; i >= 0; i--)
    {
        if (AmpB[i] > MinAmp)
            FPulseStartB = 3300 + i;
        else
            break;
    }

    if (FPulseStartA && FPulseStartB)
    {
        for (i = FPulseStartA - 3300; i < 900; i++)
        {
            if (AmpA[i] > MinAmp)
                FPulseLenA++;
            else
                break;
        }

        for (i = FPulseStartB - 3300; i < 900; i++)
        {
            if (AmpB[i] > MinAmp)
                FPulseLenB++;
            else
                break;
        }
    }

    if (FPulseLenA > 1 && FPulseLenB > 1)
    {
        start = FPulseStartA - 3300;
        sp = PhaseA[start];
        cp = sp;
        wc = 0;

        for (i = 1; i < FPulseLenA; i++)
        {
            phase = PhaseA[start + i];
            pdiff = phase - cp;

            if (pdiff > 0.5)
                wc--;

            if (pdiff < -0.5)
                wc++;

            cp = phase;
        }

        phase = phase - sp + (double)wc;
        freqA = phase / (double)(FPulseLenA - 1) * 750.0;

        start = FPulseStartB - 3300;
        sp = PhaseB[start];
        cp = sp;
        wc = 0;

        for (i = 1; i < FPulseLenB; i++)
        {
            phase = PhaseB[start + i];
            pdiff = phase - cp;

            if (pdiff > 0.5)
                wc--;

            if (pdiff < -0.5)
                wc++;

            cp = phase;
        }

        phase = phase - sp + (double)wc;
        freqB = phase / (double)(FPulseLenB - 1) * 750.0;

        freq = 1000000 * (freqA + freqB) / 2.0;
        FFreq = (int)(freq + 0.5);

        pinc = (freqA + freqB) / 2.0 / 750.0;
        phase = 0;

        for (i = 0; i < 900; i++)
        {
            pa = PhaseA[i];
            pdiff = pa - phase;
            if (pdiff > 0.5)
                pa -= 1.0;

            if (pdiff < -0.5)
                pa += 1.0;

            pb = PhaseB[i];
            pdiff = pb - phase;
            if (pdiff > 0.5)
                pb -= 1.0;

            if (pdiff < -0.5)
                pb += 1.0;

            FPulsePhase[i] = (pa + pb) / 2.0 - phase;
            phase += pinc;
            if (phase > 0.5)
                phase -= 1.0;
        }

        if (FPulseStartA > FPulseStartB)
            ps = FPulseStartA - 3300;
        else
            ps = FPulseStartB - 3300;

        if (FPulseStartA + FPulseLenA > FPulseStartB + FPulseLenB)
            pe = FPulseStartA + FPulseLenA - 3300;
        else
            pe = FPulseStartB + FPulseLenB - 3300;

        pl = pe - ps;

        if (pl > 0)
        {
            psum = 0;
            asum = 0;

            for (i = ps; i <= pe; i++)
            {
                diff = PhaseB[i] - PhaseA[i];

                while (diff > 0.5)
                    diff -= 1.0;

                while (diff < -0.5)
                    diff += 1.0;

                psum += diff;
                asum += (AmpA[i] + AmpB[i]) / 2;
            }

            FSlowAvg = (double)asum / (double)pl;

            diff = psum / pl;
            period = 1000000000.0 / freq;

            FChanDiffNs = diff * period;
            ok = true;
        }
    }

    if (!ok)
    {
        FFreq = 0;
        FChanDiffNs = 0.0;
    }

    delete wave;
    delete AmpA;
    delete AmpB;
    delete PhaseA;
    delete PhaseB;

    return ok;
}

/*##########################################################################
#
#   Name       : TPulse::CreateComposite
#
#   Purpose....: Create composite signal
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::CreateComposite(double freq, int periods, int MinAmp)
{
    bool ok = false;
    TMorlet *wave;
    double diff = FChanDiffNs * 0.75;
    int *Comp;
    int sum;
    int sd;
    int sa, sb;
    int ps, pe, pl;
    int adiff;
    int i;
    int val;
    int maxval;
    double p;
    double pdiff;
    double psum;
    double pval;

    Comp = new int[1300];

    wave = new TMorlet(freq, 750.0, periods);

    if (diff > 0.0)
        sd = (int)(diff + 0.5);
    else
        sd = -(int)(-diff + 0.5);

    sa = sd / 2;
    sb = -(sd - sa);

    for (i = 0; i < 1300; i++)
        Comp[i] = FChanA[i + 3100 + sa] + FChanB[i + 3100 + sb];

    for (i = 0; i < 900; i++)
        FPulseAmp[i] = wave->Calc(Comp + i + 200) / 2;

    if (FPulseStartA > FPulseStartB)
        ps = FPulseStartB - 3300;
    else
        ps = FPulseStartA - 3300;

    if (FPulseStartA + FPulseLenA > FPulseStartB + FPulseLenB)
        pe = FPulseStartB + FPulseLenB - 3300;
    else
        pe = FPulseStartA + FPulseLenA - 3300;

    pl = pe - ps;

    sum = 0;

    for (i = ps; i <= pe; i++)
        sum += FPulseAmp[i];

    FFastAvg = (double)sum / (double)pl;
    adiff = (int)(FFastAvg - FSlowAvg + 0.5);

    FPulseStart = -1;

    if (adiff >= 0)
    {
        maxval = 0;

        for (i = ps; i <= pe; i++)
        {
            val = FPulseAmp[i] - adiff;
            FPulseAmp[i] = val;

            if (val > MinAmp && val > maxval)
            {
                maxval = val;
                FPulseStart = i;
            }
        }
    }

    if (FPulseStart >= 0)
    {
        for (i = FPulseStart; i >= 0; i--)
        {
            if (FPulseAmp[i] > MinAmp)
                FPulseStart = i;
            else
                break;
        }

        FPulseSize = 0;

        for (i = FPulseStart; i < 900; i++)
        {
            if (FPulseAmp[i] > MinAmp)
                FPulseSize++;
            else
                break;
        }

        psum = 0;

        for (i = 0; i < FPulseSize; i++)
            psum += FPulsePhase[FPulseStart + i];

        pdiff = psum / (double)FPulseSize;

        for (i = 0; i < 900; i++)
        {
            pval = FPulsePhase[i] - pdiff;
            FPulsePhase[i] = 360.0 * pval;
        }
        ok = true;
    }

    delete wave;
    delete Comp;

    if (!ok)
    {
        FFreq = 0;
        FChanDiffNs = 0.0;
    }

    return ok;
}

/*##########################################################################
#
#   Name       : TPulse::InitFilter
#
#   Purpose....: Init filter
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::InitFilter()
{
    int i;

    FMaxRawVal = 0;
    FMaxFiltVal = 0;
    FChanDiffNs = 0.0;

    for (i = 0; i < 22; i++)
    {
        FFiltSectA[i] = 0.0;
        FFiltSectB[i] = 0.0;
        FFftSectA[i] = 0.0;
        FFftSectB[i] = 0.0;
    }
}

/*##########################################################################
#
#   Name       : TPulse::UpdateRawA
#
#   Purpose....: Update raw A
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::UpdateRawA(int index, int val)
{
    if (val < 0)
        val = -val;

    if (val > FMaxRawVal)
    {
        FMaxRawVal = val;
        FMaxRawInd = index;
        FUseA = true;
    }
}

/*##########################################################################
#
#   Name       : TPulse::UpdateRawB
#
#   Purpose....: Update raw B
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::UpdateRawB(int index, int val)
{
    if (val < 0)
        val = -val;

    if (val > FMaxRawVal)
    {
        FMaxRawVal = val;
        FMaxRawInd = index;
        FUseA = false;
    }
}

/*##########################################################################
#
#   Name       : TPulse::UpdateFiltA
#
#   Purpose....: Update filtered A
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::UpdateFiltA(int index, int val)
{
    FFiltA[index] = val;

    if (index > 3300 && index < 4200)
    {
        if (val < 0)
            val = -val;

        if (val > FMaxFiltVal)
        {
            FMaxFiltVal = val;
            FMaxFiltInd = index;
        }
    }
}

/*##########################################################################
#
#   Name       : TPulse::UpdateFiltB
#
#   Purpose....: Update filtered B
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::UpdateFiltB(int index, int val)
{
    FFiltB[index] = val;

    if (index > 3300 && index < 4200)
    {
        if (val < 0)
            val = -val;

        if (val > FMaxFiltVal)
        {
            FMaxFiltVal = val;
            FMaxFiltInd = index;
        }
    }
}

/*##########################################################################
#
#   Name       : TPulse::GetRawPos
#
#   Purpose....: Get raw pos
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRawPos()
{
    return FMaxRawInd;
}

/*##########################################################################
#
#   Name       : TPulse::GetFiltPos
#
#   Purpose....: Get filter pos
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetFiltPos()
{
    return FMaxFiltInd;
}

/*##########################################################################
#
#   Name       : TPulse::GetPulseRaw
#
#   Purpose....: Get pulse raw data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetPulseRaw(int index)
{
    int val;

    if (FPulseStart > 0 && index >= 0 && index < 900)
    {
        if (FUseA)
            val = FChanA[index + FPulseStart];
        else
            val = FChanB[index + FPulseStart];
    }
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetPulseAmp
#
#   Purpose....: Get pulse amplitude
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetPulseAmp(int index)
{
    int val;

    if (index >= 0 && index < 900)
        val = FPulseAmp[index];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetAltPulseAmp
#
#   Purpose....: Get alt pulse amplitude
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetAltPulseAmp(int index)
{
    return 0;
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

    rel = index + FMaxFiltInd;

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

    rel = index + FMaxFiltInd - LOW_DELAY;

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
#   Name       : TPulse::GetRelRawA
#
#   Purpose....: Get relative raw data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelRawA(int index)
{
    int rel;
    int val;

    rel = index + FMaxFiltInd - LOW_DELAY;

    if (rel >= 0 && rel < 8128)
        val = FChanA[rel];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelRawB
#
#   Purpose....: Get relative raw data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelRawB(int index)
{
    int rel;
    int val;

    rel = index + FMaxFiltInd - LOW_DELAY;

    if (rel >= 0 && rel < 8128)
        val = FChanB[rel];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetFilt
#
#   Purpose....: Get filtered value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetFilt(int index)
{
    int val;

    if (FUseA)
        val = FFiltA[index];
    else
        val = FFiltB[index];

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetMaxFilt
#
#   Purpose....: Get max filtered value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetMaxFilt()
{
    return FMaxFiltVal;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelFilt
#
#   Purpose....: Get relative filtered
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelFilt(int index)
{
    int rel;
    int val;

     rel = index + FMaxFiltInd;

    if (rel >= 128 && rel < 8128)
    {
        if (FUseA)
            val = FFiltA[rel];
        else
            val = FFiltB[rel];
    }
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelFiltA
#
#   Purpose....: Get relative filtered
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelFiltA(int index)
{
    int rel;
    int val;

     rel = index + FMaxFiltInd;

    if (rel >= 128 && rel < 8128)
        val = FFiltA[rel];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelFiltB
#
#   Purpose....: Get relative filtered
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelFiltB(int index)
{
    int rel;
    int val;

     rel = index + FMaxFiltInd;

    if (rel >= 128 && rel < 8128)
        val = FFiltB[rel];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetFiltSectA
#
#   Purpose....: Get filtered section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetFiltSectA(int index)
{
    if (index >= -9 && index <= 12)
        return FFiltSectA[index + 9];
    else
        return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::GetFiltSectB
#
#   Purpose....: Get filtered section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetFiltSectB(int index)
{
    if (index >= -9 && index <= 12)
        return FFiltSectB[index + 9];
    else
        return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::GetFftSectA
#
#   Purpose....: Get FFT section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetFftSectA(int index)
{
    if (index >= -9 && index <= 12)
        return FFftSectA[index + 9];
    else
        return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::GetFftSectB
#
#   Purpose....: Get FFT section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetFftSectB(int index)
{
    if (index >= -9 && index <= 12)
        return FFftSectB[index + 9];
    else
        return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::GetAltFilt
#
#   Purpose....: Get filtered value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetAltFilt(int index)
{
    return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetAltMaxFilt
#
#   Purpose....: Get max filtered value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetAltMaxFilt()
{
    return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelAltFilt
#
#   Purpose....: Get relative filtered
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelAltFilt(int index)
{
    return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelAltFiltA
#
#   Purpose....: Get relative filtered
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelAltFiltA(int index)
{
    return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetRelAltFiltB
#
#   Purpose....: Get relative filtered
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRelAltFiltB(int index)
{
    return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetAltFiltSectA
#
#   Purpose....: Get filtered section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetAltFiltSectA(int index)
{
    return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::GetAltFiltSectB
#
#   Purpose....: Get filtered section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetAltFiltSectB(int index)
{
    return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::GetAltFftSectA
#
#   Purpose....: Get FFT section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetAltFftSectA(int index)
{
    return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::GetAltFftSectB
#
#   Purpose....: Get FFT section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetAltFftSectB(int index)
{
    return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::GetFreq
#
#   Purpose....: Get freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetFreq()
{
    return FFreq;
}

/*##########################################################################
#
#   Name       : TPulse::GetAltFreq
#
#   Purpose....: Get alt freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetAltFreq()
{
    return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetCalcAmpA
#
#   Purpose....: Get calculated amplitude
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetCalcAmpA(int index)
{
    if (FFreq && index >= -150 && index <= 150)
        return FCalcAAmpArr[150 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetCalcPhaseA
#
#   Purpose....: Get calc phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetCalcPhaseA(int index)
{
    int val = 0;
    double dval;

    if (FFreq && index >= -150 && index <= 150)
        val = FCalcAPhaseArr[150 + index];

    dval = (double)val / (double)0x100000000L;
    return dval;
}

/*##########################################################################
#
#   Name       : TPulse::GetCalcAmpB
#
#   Purpose....: Get calc amplitude
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetCalcAmpB(int index)
{
    if (FFreq && index >= -150 && index <= 150)
        return FCalcBAmpArr[150 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetCalcPhaseB
#
#   Purpose....: Get calc phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetCalcPhaseB(int index)
{
    int val = 0;
    double dval;

    if (FFreq && index >= -150 && index <= 150)
        val = FCalcBPhaseArr[150 + index];

    dval = (double)val / (double)0x100000000L;
    return dval;
}

/*##########################################################################
#
#   Name       : TPulse::GetChanDiffNs
#
#   Purpose....: Get chan diff in ns
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetChanDiffNs()
{
    if (FFreq)
        return FChanDiffNs;
    else
        return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::GetAltChanDiffNs
#
#   Purpose....: Get chan diff in ns
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetAltChanDiffNs()
{
    return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::DoNotifyDir
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::DoNotifyDir(void *param, double angle)
{
    angle += FAngle - 90.0;

    while (angle < 0.0)
        angle += 360.0;

    while (angle >= 360.0)
        angle -= 360.0;

    if (NotifyDir)
        (*NotifyDir)(param, this, angle);
}

/*##########################################################################
#
#   Name       : TPulse::ReportDirection
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::ReportDirection(void *param)
{
    double pos;
    double wl;
    double val;
    bool reported = false;
    int freq = GetFreq();

    if (!freq)
        return;

    pos = GetChanDiffNs() / 1000000000.0 * (double)SPEED_OF_LIGHT;
    wl = (double)SPEED_OF_LIGHT / (double)freq;

    while (pos - wl > -FDistance)
        pos -= wl;

    for (;;)
    {
        if (pos <= -FDistance)
        {
            if (!reported && FDistance / pos < 1.4)
                DoNotifyDir(param, -90.0);
            break;
        }
        else
        {
            if (pos >= FDistance)
            {
                if (!reported && FDistance / pos < 1.4)
                    DoNotifyDir(param, 90.0);
                break;
            }
            else
            {
                reported = true;

                val = pos / FDistance;
                val = asin(val) * 180.0 / PI;

                DoNotifyDir(param, val);
                DoNotifyDir(param, 180.0 - val);
            }
        }

        if (pos + wl < FDistance)
            pos += wl;
        else
            break;
    }
}

/*##########################################################################
#
#   Name       : TPulse::ReportAltDirection
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::ReportAltDirection(void *param)
{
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
double TPulse::CalcPower(int *data, int samples)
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
    dval = sqrt(dval);

    return dval;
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
    int isval;
    int icval;
    double sval;
    double cval;
    double val;

    isval = CalcSin(data, samples, phase, incr);
    icval = CalcCos(data, samples, phase, incr);

    sval = (double)isval / (double)0x2000;
    cval = (double)icval / (double)0x2000;

    val = atan2(cval, sval) / (2.0 * PI);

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
double TPulse::CalcPhase(int *data, int samples, int freq)
{
    int isval;
    int icval;
    double sval;
    double cval;
    double val;
    int f;
    int incr;
    int periods;
    int size;

    f = freq / 1000;

    val = (double)f / 750000.0;
    val = val * (double)0x100000000L;
    incr = (int)(val + 0.5);

    periods = samples * f / 750000;
    size = periods * 750000 / f;

    isval = CalcSin(data, size, 0, incr);
    icval = CalcCos(data, size, 0, incr);

    sval = (double)isval / (double)0x2000;;
    cval = (double)icval / (double)0x2000;;

    val = atan2(cval, sval) / (2.0 * PI);

    return val;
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
double TPulse::CalcAmp(int *data, int samples, int incr)
{
    int sval;
    int cval;
    int val;
    double dval;

    sval = CalcSin(data, samples, 0, incr);
    cval = CalcCos(data, samples, 0, incr);
    val = sval * sval + cval * cval;

    dval = (double)val;
    dval = sqrt(dval);

    return dval;
}

/*##########################################################################
#
#   Name       : TPulse::CalcPeak
#
#   Purpose....: Calc peak value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::CalcPeak(int *data, int samples, int incr)
{
    int sval;
    int cval;
    int val;
    double dval;

    sval = CalcSin(data, samples, 0, incr);
    cval = CalcCos(data, samples, 0, incr);
    val = sval * sval + cval * cval;

    dval = (double)val;
    dval = sqrt(2.0 * dval);

    return (int)(dval + 0.5);
}

/*##########################################################################
#
#   Name       : TPulse::CalcCourseFreq
#
#   Purpose....: Calc course freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::CalcCourseFreq(int *data, int samples, int freq)
{
    int f;
    int df;
    double amp;
    double max_amp;
    int diff;
    double val;
    int incr;
    int periods;
    int size;

    f = freq / 1000;
    diff = 750;

    val = (double)f / 750000.0;
    val = val * (double)0x100000000L;
    incr = (int)(val + 0.5);

    periods = samples * f / 750000;
    size = periods * 750000 / f;

    max_amp = CalcAmp(data, size, incr);

    while (diff)
    {
        df = f + diff;
        val = (double)df / 750000.0;
        val = val * (double)0x100000000L;
        incr = (int)(val + 0.5);

        periods = samples * df / 750000;
        size = periods * 750000 / df;

        amp = CalcAmp(data, size, incr);
        if (amp > max_amp)
        {
            max_amp = amp;
            f = df;
        }
        else
        {
            df = f - diff;
            val = (double)df / 750000.0;
            val = val * (double)0x100000000L;
            incr = (int)(val + 0.5);

            periods = samples * df / 750000;
            size = periods * 750000 / df;

            amp = CalcAmp(data, size, incr);
            if (amp > max_amp)
            {
                max_amp = amp;
                f = df;
            }
        }
        diff = diff * 2 / 3;
    }

    return 1000 * f;
}

/*##########################################################################
#
#   Name       : TPulse::CalcFineFreq
#
#   Purpose....: Calc fine freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::CalcFineFreq(int *data, int size, int freq)
{
    int f;
    double amp;
    double max_amp;
    int diff;
    double val;
    int incr;

    f = freq / 1000;
    diff = 75;

    val = (double)f / 750000.0;
    val = val * (double)0x100000000L;
    incr = (int)(val + 0.5);

    max_amp = CalcAmp(data, size, incr);

    while (diff)
    {
        val = (double)(f + diff) / 750000.0;
        val = val * (double)0x100000000L;
        incr = (int)(val + 0.5);

        amp = CalcAmp(data, size, incr);
        if (amp > max_amp)
        {
            max_amp = amp;
            f += diff;
        }
        else
        {
            val = (double)(f - diff) / 750000.0;
            val = val * (double)0x100000000L;
            incr = (int)(val + 0.5);

            amp = CalcAmp(data, size, incr);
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
#   Name       : TPulse::GetIncr
#
#   Purpose....: Get incr
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetIncr(int freq)
{
    double val;
    int f = freq / 1000;

    val = (double)f / 750000.0;
    val = val * (double)0x100000000L;
    return (int)(val + 0.5);
}

/*##########################################################################
#
#   Name       : TPulse::GetPeriods
#
#   Purpose....: Get periods
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetPeriods(int freq, int samples)
{
    int f = freq / 1000;
    double size = 750000.0 / (double)f;
    double periods = (double)samples / size;

    return (int)(periods + 0.5);
}

/*##########################################################################
#
#   Name       : TPulse::GetSize
#
#   Purpose....: Get size
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetSize(int freq, int periods)
{
    int f = freq / 1000;
    double size = (double)periods * 750000.0 / (double)f;

    return (int)(size + 0.5);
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
    val = CalcPeak(data, pos, incr);
    for (i = 0; i < pos; i++)
        amp[i] = val;

    data += size;
    base = val;

    for (i = 0; i < intervals - 1; i++)
    {
        val = CalcPeak(data, size, incr);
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
    dval = dval * (double)0x100000000L;
    ref_phase = (int)dval;
;
    dval = CalcPhase(data, size, 0, incr);
    dval = dval * (double)0x100000000L;
    base = (int)dval;
    base -= ref_phase;

    for (i = 0; i < intervals; i++)
    {
        data += size;
        for (j = 0; j < size; j++)
            ref_phase += incr;

        dval = CalcPhase(data, size, 0, incr);
        dval = dval * (double)0x100000000L;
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

        return false;
    }
    else
        return true;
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
    val = val * (double)0x100000000L;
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
#   Name       : TPulse::SelectFreq
#
#   Purpose....: Select initial freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::SelectFreq(int *data, int samples)
{
    int f;
    double val;
    int incr;
    double amp;
    double max_amp;
    int freq;
    int periods;
    int size;
    int base = FFreqStart / 1000000;
    int end = FFreqEnd / 1000000;

    max_amp = 0;

    for (f = base; f <= end; f++)
    {
        val = (double)f / 750.0;
        val = val * (double)0x100000000L;
        incr = (int)(val + 0.5);

        periods = samples * f / 750;
        size = periods * 750 / f;

        amp = CalcAmp(data, size, incr);
        if (amp > max_amp)
        {
            max_amp = amp;
            freq = 1000 * f;
        }
    }

    if (max_amp > FAmpLimit / 10)
        return 1000 * freq;
    else
        return 0;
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
void TPulse::CalcFreq()
{
    int periods;
    int size;
    int *data;
    int rel;

    rel = FMaxFiltInd;

    if (FUseA)
        data = FFiltA + rel;
    else
        data = FFiltB + rel;

    FFreq = SelectFreq(data - 166, 333);
    if (FFreq)
        FFreq = CalcCourseFreq(data - 166, 333, FFreq);

    if (FFreq)
    {
        periods = GetPeriods(FFreq, 333);
        size = GetSize(FFreq, periods);
        FFreq = CalcFineFreq(data - size / 2, size, FFreq);

        if (FFreq < FFreqStart || FFreq > FFreqEnd)
            FFreq = 0;

    }
}

/*##########################################################################
#
#   Name       : TPulse::CalcSect
#
#   Purpose....: Calc section data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::CalcSect()
{
    int incr;
    int periods;
    int size;
    int *data;
    int rel;
    int pos;
    int i;

    rel = FMaxFiltInd;

    if (FUseA)
        data = FFiltA + rel;
    else
        data = FFiltB + rel;

    if (FFreq)
    {
        incr = GetIncr(FFreq);
        periods = GetPeriods(FFreq, 500);
        size = GetSize(FFreq, periods);

        rel = FMaxFiltInd;
        rel -= size / 2;

        for (i = -9; i <= 12; i++)
        {
            pos = rel + 250 * i;

            data = FFiltA + pos;
            FFiltSectA[i + 9] = CalcPower(data, size);

            data = FFiltB + pos;
            FFiltSectB[i + 9] = CalcPower(data, size);

            data = FChanA + pos - LOW_DELAY;
            FFftSectA[i + 9] = CalcAmp(data, size, incr);

            data = FChanB + pos - LOW_DELAY;
            FFftSectB[i + 9] = CalcAmp(data, size, incr);
        }
    }
}

/*##########################################################################
#
#   Name       : TPulse::CalcOpt
#
#   Purpose....: Calc opt params
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::CalcOpt()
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

    rel = FMaxFiltInd - LOW_DELAY;

    if (FUseA)
        data = FChanA + rel;
    else
        data = FChanB + rel;

    for (i = 0; i < 601; i++)
    {
        FTempAmp[i] = 0;
        FTempPhase[i] = 0;
    }

    SetupIncr(FFreq);

    f = FFreq / 1000;
    size = 750000 / f;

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
            FCalcAAmpArr[i] = val;

            val = phase_arr[pos];
            FCalcAPhaseArr[i] = val;
            pos++;
        }

        FCalcAPos = FMaxFiltInd + diff;
    }
    else
    {
        for (i = 0; i < 301; i++)
        {
            val = amp_arr[pos];;
            FCalcBAmpArr[i] = val;

            val = phase_arr[pos];
            FCalcBPhaseArr[i] = val;
            pos++;
        }

        FCalcBPos = FMaxFiltInd + diff;
    }

    if (FUseA)
    {
        rel = FCalcAPos + diff;
        data = FChanB + rel;
    }
    else
    {
        rel = FCalcBPos + diff;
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
            FCalcBAmpArr[i] = val;

            val = phase_arr[pos];
            FCalcBPhaseArr[i] = val;
            pos++;
        }

        FCalcBPos = FCalcAPos + diff;
    }
    else
    {
        for (i = 0; i < 301; i++)
        {
            val = amp_arr[pos];;
            FCalcAAmpArr[i] = val;

            val = phase_arr[pos];
            FCalcAPhaseArr[i] = val;
            pos++;
        }

        FCalcAPos = FCalcBPos + diff;
    }
}

/*##########################################################################
#
#   Name       : TPulse::CalcPhaseDiff
#
#   Purpose....: Calc phase difference
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::CalcPhaseDiff()
{
    int *data;
    double phaseA;
    double phaseB;
    double diff;
    double period;
    int f = FFreq / 1000;

    period = 1000000.0 / (double)f;

    data = FFiltA + FMaxFiltInd;
    phaseA = CalcPhase(data - 250, 500, FFreq);

    data = FFiltB + FMaxFiltInd;
    phaseB = CalcPhase(data - 250, 500, FFreq);
    diff = phaseB - phaseA;

    while (diff > 0.5)
        diff -= 1.0;

    while (diff < -0.5)
        diff += 1.0;

    FChanDiffNs = diff * period;
}

/*##########################################################################
#
#   Name       : TPulseTest::TPulseTest
#
#   Purpose....: Constructor for test data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseTest::TPulseTest(int *dataA, int *dataB, int freq)
 :  TPulse(freq - 5000000, 1000000, 1)
{
    int i;

    for (i = 0; i < 8128; i++)
    {
        FChanA[i] = dataA[i];
        FChanB[i] = dataB[i];
    }

    FFreq = freq;
}

/*##########################################################################
#
#   Name       : TPulseTest::~TPulseTest
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseTest::~TPulseTest()
{
}

/*##########################################################################
#
#   Name       : TPulseTest::Filter
#
#   Purpose....: Filter data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseTest::Filter()
{
    bool ok;

    ok = FindPulse(46.0, 20, 100);
    if (ok)
        ok = CreateComposite(46.0, 5, 100);
}

/*##########################################################################
#
#   Name       : TPulseLow::TPulseLow
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseCount::TPulseCount(struct TFilterData *data, int base, int incr, int limit)
 :  TPulse(base, incr, limit),
    st1a(la1, lb1),
    st2a(la2, lb2),
    st3a(la3, lb3),
    st4a(la4, lb4),
    st1b(la1, lb1),
    st2b(la2, lb2),
    st3b(la3, lb3),
    st4b(la4, lb4)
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

    FFreq = base + data->ChanArr[max_ind].Chan * incr;
}

/*##########################################################################
#
#   Name       : TPulseLow::~TPulseLow
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseCount::~TPulseCount()
{
}

/*##########################################################################
#
#   Name       : TPulseCount::Filter
#
#   Purpose....: Filter data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseCount::Filter()
{
    int i;
    int rval;
    int val;

    InitFilter();

    for (i = 0; i < 8128; i++)
    {
        rval = FChanA[i];
        UpdateRawA(i, rval);

        val = st1a.Add(rval);
        val = st2a.Add(val);
        val = st3a.Add(val);
        val = st4a.Add(val);
        UpdateFiltA(i, val);

        rval = FChanB[i];
        UpdateRawB(i, rval);

        val = st1b.Add(rval);
        val = st2b.Add(val);
        val = st3b.Add(val);
        val = st4b.Add(val);
        UpdateFiltB(i, val);
    }

    CalcFreq();

    if (FFreq)
        CalcPhaseDiff();
}

/*##########################################################################
#
#   Name       : TPulseLow::TPulseLow
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseLow::TPulseLow(struct TFilterData *data, int base, int incr, int limit)
 :  TPulse(base, incr, limit),
    st1a(la1, lb1),
    st2a(la2, lb2),
    st3a(la3, lb3),
    st4a(la4, lb4),
    st1b(la1, lb1),
    st2b(la2, lb2),
    st3b(la3, lb3),
    st4b(la4, lb4)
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

    FFreq = base + data->ChanArr[max_ind].Chan * incr;
}

/*##########################################################################
#
#   Name       : TPulseLow::~TPulseLow
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseLow::~TPulseLow()
{
}

/*##########################################################################
#
#   Name       : TPulseLow::Filter
#
#   Purpose....: Filter data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseLow::Filter()
{
    int i;
    int rval;
    int val;

    InitFilter();

    for (i = 0; i < 8128; i++)
    {
        rval = FChanA[i];
        UpdateRawA(i, rval);

        val = st1a.Add(rval);
        val = st2a.Add(val);
        val = st3a.Add(val);
        val = st4a.Add(val);
        UpdateFiltA(i, val);

        rval = FChanB[i];
        UpdateRawB(i, rval);

        val = st1b.Add(rval);
        val = st2b.Add(val);
        val = st3b.Add(val);
        val = st4b.Add(val);
        UpdateFiltB(i, val);
    }

    CalcFreq();

    if (FFreq)
    {
        CalcSect();
        CalcOpt();
        CalcPhaseDiff();
    }
}

/*##########################################################################
#
#   Name       : TPulseHigh::TPulseHigh
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseHigh::TPulseHigh(struct TFilterData *data, int base, int incr, int limit)
 :  TPulse(base, incr, limit),
    st1a(ha1, hb1),
    st2a(ha2, hb2),
    st3a(ha3, hb3),
    st4a(ha4, hb4),
    st1b(ha1, hb1),
    st2b(ha2, hb2),
    st3b(ha3, hb3),
    st4b(ha4, hb4)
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

    FFreq = base + data->ChanArr[max_ind].Chan * incr;
}

/*##########################################################################
#
#   Name       : TPulseHigh::~TPulseHigh
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseHigh::~TPulseHigh()
{
}

/*##########################################################################
#
#   Name       : TPulseHigh::Filter
#
#   Purpose....: Filter data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseHigh::Filter()
{
    int i;
    int rval;
    int val;

    InitFilter();

    for (i = 0; i < 8128; i++)
    {
        rval = FChanA[i];
        UpdateRawA(i, rval);

        val = st1a.Add(rval);
        val = st2a.Add(val);
        val = st3a.Add(val);
        val = st4a.Add(val);
        UpdateFiltA(i, val);

        rval = FChanB[i];
        UpdateRawB(i, rval);

        val = st1b.Add(rval);
        val = st2b.Add(val);
        val = st3b.Add(val);
        val = st4b.Add(val);
        UpdateFiltB(i, val);
    }

    CalcFreq();

    if (FFreq)
    {
        CalcSect();
        CalcOpt();
        CalcPhaseDiff();
    }
}

/*##########################################################################
#
#   Name       : TPulseBoth::TPulseBoth
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseBoth::TPulseBoth(struct TFilterData *data, int lowbase, int lowincr, int lowlimit, int highbase, int highincr, int highlimit)
 :  TPulse(lowbase, lowincr, lowlimit),
    st1a(la1, lb1),
    st2a(la2, lb2),
    st3a(la3, lb3),
    st4a(la4, lb4),
    st1b(la1, lb1),
    st2b(la2, lb2),
    st3b(la3, lb3),
    st4b(la4, lb4),
    ast1a(ha1, hb1),
    ast2a(ha2, hb2),
    ast3a(ha3, hb3),
    ast4a(ha4, hb4),
    ast1b(ha1, hb1),
    ast2b(ha2, hb2),
    ast3b(ha3, hb3),
    ast4b(ha4, hb4)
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

    FAltFreqStart = highbase;
    FAltFreqEnd = highbase + 11 * highincr;
    FAltAmpLimit = highlimit;

    FFreq = lowbase + data->ChanArr[max_ind].Chan * lowincr;
}

/*##########################################################################
#
#   Name       : TPulseBoth::~TPulseBoth
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseBoth::~TPulseBoth()
{
}

/*##########################################################################
#
#   Name       : TPulseBoth::InitAltFilter
#
#   Purpose....: Init alt filter
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseBoth::InitAltFilter()
{
    int i;

    InitFilter();

    FMaxAltFiltVal = 0;
    FAltFreq = 0;
    FAltChanDiffNs = 0.0;

    for (i = 0; i < 22; i++)
    {
        FAltFiltSectA[i] = 0.0;
        FAltFiltSectB[i] = 0.0;
        FAltFftSectA[i] = 0.0;
        FAltFftSectB[i] = 0.0;
    }
}

/*##########################################################################
#
#   Name       : TPulseBoth::UpdateAltFiltA
#
#   Purpose....: Update alt filter
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseBoth::UpdateAltFiltA(int index, int val)
{
    FAltFiltA[index] = val;

    if (index > 3300 && index < 4200)
    {
        if (val < 0)
            val = -val;

        if (val > FMaxAltFiltVal)
        {
            FMaxAltFiltVal = val;
            FMaxAltFiltInd = index;
        }
    }
}

/*##########################################################################
#
#   Name       : TPulseBoth::UpdateAltFiltB
#
#   Purpose....: Update alt filter
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseBoth::UpdateAltFiltB(int index, int val)
{
    FAltFiltB[index] = val;

    if (index > 3300 && index < 4200)
    {
        if (val < 0)
            val = -val;

        if (val > FMaxAltFiltVal)
        {
            FMaxAltFiltVal = val;
            FMaxAltFiltInd = index;
        }
    }
}

/*##########################################################################
#
#   Name       : TPulseBoth::Filter
#
#   Purpose....: Filter data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseBoth::Filter()
{
    int i;
    int rval;
    int val;

    InitAltFilter();

    for (i = 0; i < 8128; i++)
    {
        rval = FChanA[i];
        UpdateRawA(i, rval);

        val = st1a.Add(rval);
        val = st2a.Add(val);
        val = st3a.Add(val);
        val = st4a.Add(val);
        UpdateFiltA(i, val);

        val = ast1a.Add(rval);
        val = ast2a.Add(val);
        val = ast3a.Add(val);
        val = ast4a.Add(val);
        UpdateAltFiltA(i, val);

        rval = FChanB[i];
        UpdateRawB(i, rval);

        val = st1b.Add(rval);
        val = st2b.Add(val);
        val = st3b.Add(val);
        val = st4b.Add(val);
        UpdateFiltB(i, val);

        val = ast1b.Add(rval);
        val = ast2b.Add(val);
        val = ast3b.Add(val);
        val = ast4b.Add(val);
        UpdateAltFiltB(i, val);
    }

    CalcFreq();

    if (FFreq)
    {
        CalcSect();
        CalcOpt();
        CalcPhaseDiff();

        CalcAltFreq();

        if (FAltFreq)
        {
            CalcAltSect();
            CalcAltPhaseDiff();
        }
    }
}

/*##########################################################################
#
#   Name       : TPulseBoth::GetAltFilt
#
#   Purpose....: Get filtered value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulseBoth::GetAltFilt(int index)
{
    int val;

    if (FUseA)
        val = FAltFiltA[index];
    else
        val = FAltFiltB[index];

    return val;
}

/*##########################################################################
#
#   Name       : TPulseBoth::GetAltMaxFilt
#
#   Purpose....: Get max filtered value
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulseBoth::GetAltMaxFilt()
{
    return FMaxAltFiltVal;
}

/*##########################################################################
#
#   Name       : TPulseBoth::GetRelAltFilt
#
#   Purpose....: Get relative filtered
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulseBoth::GetRelAltFilt(int index)
{
    int rel;
    int val;

     rel = index + FMaxAltFiltInd;

    if (rel >= 128 && rel < 8128)
    {
        if (FUseA)
            val = FAltFiltA[rel];
        else
            val = FAltFiltB[rel];
    }
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulseBoth::GetRelAltFiltA
#
#   Purpose....: Get relative filtered
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulseBoth::GetRelAltFiltA(int index)
{
    int rel;
    int val;

     rel = index + FMaxAltFiltInd;

    if (rel >= 128 && rel < 8128)
        val = FAltFiltA[rel];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulseBoth::GetRelAltFiltB
#
#   Purpose....: Get relative filtered
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulseBoth::GetRelAltFiltB(int index)
{
    int rel;
    int val;

     rel = index + FMaxAltFiltInd;

    if (rel >= 128 && rel < 8128)
        val = FAltFiltB[rel];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulseBoth::GetAltFiltSectA
#
#   Purpose....: Get filtered section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulseBoth::GetAltFiltSectA(int index)
{
    if (index >= -9 && index <= 12)
        return FAltFiltSectA[index + 9];
    else
       return 0.0;
}

/*##########################################################################
#
#   Name       : TPulseBoth::GetAltFiltSectB
#
#   Purpose....: Get filtered section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulseBoth::GetAltFiltSectB(int index)
{
    if (index >= -9 && index <= 12)
        return FAltFiltSectB[index + 9];
    else
        return 0.0;
}

/*##########################################################################
#
#   Name       : TPulseBoth::GetAltFftSectA
#
#   Purpose....: Get FFT section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulseBoth::GetAltFftSectA(int index)
{
    if (index >= -9 && index <= 12)
        return FAltFftSectA[index + 9];
    else
        return 0.0;
}

/*##########################################################################
#
#   Name       : TPulseBoth::GetAltFftSectB
#
#   Purpose....: Get FFT section
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulseBoth::GetAltFftSectB(int index)
{
    if (index >= -9 && index <= 12)
        return FAltFftSectB[index + 9];
    else
        return 0.0;
}

/*##########################################################################
#
#   Name       : TPulseBoth::GetAltFreq
#
#   Purpose....: Get alt freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulseBoth::GetAltFreq()
{
    return FAltFreq;
}

/*##########################################################################
#
#   Name       : TPulseBoth::GetAltChanDiffNs
#
#   Purpose....: Get chan diff in ns
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulseBoth::GetAltChanDiffNs()
{
    return FAltChanDiffNs;
}

/*##########################################################################
#
#   Name       : TPulseBoth::SelectAltFreq
#
#   Purpose....: Select initial freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulseBoth::SelectAltFreq(int *data, int samples)
{
    int f;
    double val;
    int incr;
    double amp;
    double max_amp;
    int freq;
    int periods;
    int size;
    int base = FAltFreqStart / 1000000;
    int end = FAltFreqEnd / 1000000;

    max_amp = 0;

    for (f = base; f <= end; f++)
    {
        val = (double)f / 750.0;
        val = val *(double)0x100000000L;
        incr = (int)(val + 0.5);

        periods = samples * f / 750;
        size = periods * 750 / f;

        amp = CalcAmp(data, size, incr);
        if (amp > max_amp)
        {
            max_amp = amp;
            freq = 1000 * f;
        }
    }

    if (max_amp > 5.0)
        return 1000 * freq;
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulseBoth::CalcAltFreq
#
#   Purpose....: Calc alt freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseBoth::CalcAltFreq()
{
    int incr;
    int periods;
    int size;
    int *data;
    int pos;
    int i;

    if (FUseA)
        data = FAltFiltA + FMaxAltFiltInd;
    else
        data = FAltFiltB + FMaxAltFiltInd;

    FAltFreq = SelectAltFreq(data - 250, 501);
    if (FAltFreq)
        FAltFreq = CalcCourseFreq(data - 250, 501, FAltFreq);

    if (FAltFreq)
    {
        incr = GetIncr(FAltFreq);
        periods = GetPeriods(FAltFreq, 500);
        size = GetSize(FAltFreq, periods);

        FAltFreq = CalcFineFreq(data - size / 2, size, FAltFreq);

        if (FAltFreq < FAltFreqStart || FAltFreq > FAltFreqEnd)
            FAltFreq = 0;
    }
}

/*##########################################################################
#
#   Name       : TPulseBoth::CalcAltSect
#
#   Purpose....: Calc section data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseBoth::CalcAltSect()
{
    int incr;
    int periods;
    int size;
    int *data;
    int rel;
    int pos;
    int i;

    if (FAltFreq)
    {
        incr = GetIncr(FAltFreq);
        periods = GetPeriods(FAltFreq, 500);
        size = GetSize(FAltFreq, periods);

        rel = FMaxAltFiltInd;
        rel -= size / 2;

        for (i = -9; i <= 12; i++)
        {
            pos = rel + 250 * i;

            data = FAltFiltA + pos;
            FAltFiltSectA[i + 9] = CalcPower(data, size);

            data = FAltFiltB + pos;
            FAltFiltSectB[i + 9] = CalcPower(data, size);

            data = FChanA + pos - HIGH_DELAY;
            FAltFftSectA[i + 9] = CalcAmp(data, size, incr);

            data = FChanB + pos - HIGH_DELAY;
            FAltFftSectB[i + 9] = CalcAmp(data, size, incr);
        }
    }
}

/*##########################################################################
#
#   Name       : TPulseBoth::CalcAltPhaseDiff
#
#   Purpose....: Calc phase difference
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseBoth::CalcAltPhaseDiff()
{
    int *data;
    double phaseA;
    double phaseB;
    double diff;
    double ref;
    double period;
    int f = FAltFreq / 1000;

    period = 1000000.0 / (double)f;

    data = FAltFiltA + FMaxAltFiltInd;
    phaseA = CalcPhase(data - 250, 500, FAltFreq);

    data = FAltFiltB + FMaxAltFiltInd;
    phaseB = CalcPhase(data - 250, 500, FAltFreq);
    diff = phaseB - phaseA;

    ref = FChanDiffNs / period;

    while (diff - ref > 0.5)
        diff -= 1.0;

    while (diff - ref < -0.5)
        diff += 1.0;

    diff = diff * period;

    FAltChanDiffNs = diff;
}

/*##########################################################################
#
#   Name       : TPulseBoth::DoNotifyAltDir
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseBoth::DoNotifyAltDir(void *param, double angle)
{
    angle += FAngle - 90.0;

    while (angle < 0.0)
        angle += 360.0;

    while (angle >= 360.0)
        angle -= 360.0;

    if (NotifyAltDir)
        (*NotifyAltDir)(param, this, angle);
}

/*##########################################################################
#
#   Name       : TPulseBoth::ReportAltDirection
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseBoth::ReportAltDirection(void *param)
{
    double pos;
    double wl;
    double val;
    bool reported = false;
    int freq = GetAltFreq();

    if (!freq)
        return;

    pos = GetAltChanDiffNs() / 1000000000.0 * (double)SPEED_OF_LIGHT;
    wl = (double)SPEED_OF_LIGHT / (double)freq;

    while (pos - wl > -FDistance)
        pos -= wl;

    for (;;)
    {
        if (pos <= -FDistance)
        {
            if (!reported && FDistance / pos < 1.4)
                DoNotifyAltDir(param, -90.0);
            break;
        }
        else
        {
            if (pos >= FDistance)
            {
                if (!reported && FDistance / pos < 1.4)
                    DoNotifyAltDir(param, 90.0);
                break;
            }
            else
            {
                reported = true;

                val = pos / FDistance;
                val = asin(val) * 180.0 / PI;

                DoNotifyAltDir(param, val);
                DoNotifyAltDir(param, 180.0 - val);
            }
        }

        if (pos + wl < FDistance)
            pos += wl;
        else
            break;
    }
}

/*##########################################################################
#
#   Name       : TPulseCountBoth::TPulseCountBoth
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseCountBoth::TPulseCountBoth(struct TFilterData *data, int lowbase, int lowincr, int lowlimit, int highbase, int highincr, int highlimit)
 :  TPulseBoth(data, lowbase, lowincr, lowlimit, highbase, highincr, highlimit)
{
}

/*##########################################################################
#
#   Name       : TPulseCountBoth::~TPulseCountBoth
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseCountBoth::~TPulseCountBoth()
{
}

/*##########################################################################
#
#   Name       : TPulseCountBoth::CalcAltPhaseDiff
#
#   Purpose....: Calc phase difference
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseCountBoth::CalcAltPhaseDiff()
{
    int *data;
    double phaseA;
    double phaseB;
    double diff;
    double period;
    int f = FAltFreq / 1000;

    period = 1000000.0 / (double)f;

    data = FAltFiltA + FMaxAltFiltInd;
    phaseA = CalcPhase(data - 250, 500, FAltFreq);

    data = FAltFiltB + FMaxAltFiltInd;
    phaseB = CalcPhase(data - 250, 500, FAltFreq);
    diff = phaseB - phaseA;

    while (diff > 0.5)
        diff -= 1.0;

    while (diff < -0.5)
        diff += 1.0;

    diff = diff * period;

    FAltChanDiffNs = diff;
}

/*##########################################################################
#
#   Name       : TPulseCountBoth::Filter
#
#   Purpose....: Filter data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulseCountBoth::Filter()
{
    bool ok;

    ok = FindPulse(46.0, 20, 100);
    if (ok)
        ok = CreateComposite(46.0, 5, 100);
}
