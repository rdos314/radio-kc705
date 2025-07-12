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
TPulse::TPulse(struct TFilterData *data, TMorlet *low_narrow, TMorlet *low_wide, TMorlet *high_wide , int low_limit, int high_limit)
{
    int i;
    struct TFilterRaw *raw = data->RawArr;

    FDistance = 1.0;
    FAngle = 0.0;

    FLowNarrow = low_narrow;
    FLowWide = low_wide;
    FHighWide = high_wide;

    FLowLimit = low_limit;
    FHighLimit = high_limit;

    FLowFreq = 0;
    FHighFreq = 0;
    NotifyLowDir = 0;
    NotifyHighDir = 0;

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
#   Name       : TPulse::Analyze
#
#   Purpose....: Analyze
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::Analyze()
{
    bool ok;

    ok = FindLowPulse();
    if (ok)
        ok = CreateLowComposite();
    if (ok)
        ok = FindHighPulse();

    return ok;
}

/*##########################################################################
#
#   Name       : TPulse::FindLowPulse
#
#   Purpose....: FindLowPulse
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::FindLowPulse()
{
    bool ok = false;
    TMorlet *wave = FLowNarrow;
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

    FLowStartA = 0;
    FLowStartB = 0;
    FLowLenA = 0;
    FLowLenB = 0;

    for (i = indA; i >= 0; i--)
    {
        if (AmpA[i] > FLowLimit)
            FLowStartA = 3300 + i;
        else
            break;
    }

    for (i = indB; i >= 0; i--)
    {
        if (AmpB[i] > FLowLimit)
            FLowStartB = 3300 + i;
        else
            break;
    }

    if (FLowStartA && FLowStartB)
    {
        for (i = FLowStartA - 3300; i < 900; i++)
        {
            if (AmpA[i] > FLowLimit)
                FLowLenA++;
            else
                break;
        }

        for (i = FLowStartB - 3300; i < 900; i++)
        {
            if (AmpB[i] > FLowLimit)
                FLowLenB++;
            else
                break;
        }
    }

    if (FLowLenA > 1 && FLowLenB > 1)
    {
        start = FLowStartA - 3300;
        sp = PhaseA[start];
        cp = sp;
        wc = 0;

        for (i = 1; i < FLowLenA; i++)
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
        freqA = phase / (double)(FLowLenA - 1) * 750.0;

        start = FLowStartB - 3300;
        sp = PhaseB[start];
        cp = sp;
        wc = 0;

        for (i = 1; i < FLowLenB; i++)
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
        freqB = phase / (double)(FLowLenB - 1) * 750.0;

        freq = 1000000 * (freqA + freqB) / 2.0;
        FLowFreq = (int)(freq + 0.5);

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

            FLowPhase[i] = (pa + pb) / 2.0 - phase;
            phase += pinc;
            if (phase > 0.5)
                phase -= 1.0;
        }

        if (FLowStartA > FLowStartB)
            ps = FLowStartA - 3300;
        else
            ps = FLowStartB - 3300;

        if (FLowStartA + FLowLenA > FLowStartB + FLowLenB)
            pe = FLowStartA + FLowLenA - 3300;
        else
            pe = FLowStartB + FLowLenB - 3300;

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

            FLowNarrowAvg = (double)asum / (double)pl;

            diff = psum / pl;
            period = 1000000000.0 / freq;

            FLowChanDiffNs = diff * period;
            ok = true;
        }
    }

    if (!ok)
    {
        FLowFreq = 0;
        FLowChanDiffNs = 0.0;
    }

    delete AmpA;
    delete AmpB;
    delete PhaseA;
    delete PhaseB;

    return ok;
}

/*##########################################################################
#
#   Name       : TPulse::CreateLowComposite
#
#   Purpose....: Create low composite signal
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::CreateLowComposite()
{
    bool ok = false;
    TMorlet *wave = FLowWide;
    double diff = FLowChanDiffNs * 0.75;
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

    if (diff > 0.0)
        sd = (int)(diff + 0.5);
    else
        sd = -(int)(-diff + 0.5);

    sa = sd / 2;
    sb = -(sd - sa);

    for (i = 0; i < 1300; i++)
        FLowComp[i] = FChanA[i + 3100 + sa] + FChanB[i + 3100 + sb];

    for (i = 0; i < 900; i++)
        FLowAmp[i] = wave->Calc(FLowComp + i + 200) / 2;

    if (FLowStartA > FLowStartB)
        ps = FLowStartB - 3300;
    else
        ps = FLowStartA - 3300;

    if (FLowStartA + FLowLenA > FLowStartB + FLowLenB)
        pe = FLowStartB + FLowLenB - 3300;
    else
        pe = FLowStartA + FLowLenA - 3300;

    pl = pe - ps;

    sum = 0;

    for (i = ps; i <= pe; i++)
        sum += FLowAmp[i];

    FLowNarrowAvg = (double)sum / (double)pl;
    adiff = (int)(FLowWideAvg - FLowNarrowAvg + 0.5);

    FLowStart = -1;

    if (adiff >= 0)
    {
        maxval = 0;

        for (i = ps; i <= pe; i++)
        {
            val = FLowAmp[i] - adiff;
            FLowAmp[i] = val;

            if (val > FLowLimit && val > maxval)
            {
                maxval = val;
                FLowStart = i;
            }
        }
    }

    if (FLowStart >= 0)
    {
        for (i = FLowStart; i >= 0; i--)
        {
            if (FLowAmp[i] > FLowLimit)
                FLowStart = i;
            else
                break;
        }

        FLowSize = 0;

        for (i = FLowStart; i < 900; i++)
        {
            if (FLowAmp[i] > FLowLimit)
                FLowSize++;
            else
                break;
        }

        psum = 0;

        for (i = 0; i < FLowSize; i++)
            psum += FLowPhase[FLowStart + i];

        pdiff = psum / (double)FLowSize;

        for (i = 0; i < 900; i++)
        {
            pval = FLowPhase[i] - pdiff;
            FLowPhase[i] = 360.0 * pval;
        }
        ok = true;
    }

    if (!ok)
    {
        FLowFreq = 0;
        FLowChanDiffNs = 0.0;
    }

    return ok;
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
    int val;

    if (index >= 0 && index < 900)
        val = FLowAmp[index];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighAmp
#
#   Purpose....: Get high amplitude
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetHighAmp(int index)
{
    int val;

    if (index >= 0 && index < 900)
        val = FHighAmp[index];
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
    return FLowFreq;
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
    return FHighFreq;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowChanDiffNs
#
#   Purpose....: Get low chan diff in ns
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetLowChanDiffNs()
{
    if (FLowFreq)
        return FLowChanDiffNs;
    else
        return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighChanDiffNs
#
#   Purpose....: Get high chan diff in ns
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetHighChanDiffNs()
{
    if (FHighFreq)
        return FHighChanDiffNs;
    else
        return 0.0;
}

/*##########################################################################
#
#   Name       : TPulse::DoNotifyLowDir
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::DoNotifyLowDir(void *param, double angle)
{
    angle += FAngle - 90.0;

    while (angle < 0.0)
        angle += 360.0;

    while (angle >= 360.0)
        angle -= 360.0;

    if (NotifyLowDir)
        (*NotifyLowDir)(param, this, angle);
}

/*##########################################################################
#
#   Name       : TPulse::DoNotifyHighDir
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::DoNotifyHighDir(void *param, double angle)
{
    angle += FAngle - 90.0;

    while (angle < 0.0)
        angle += 360.0;

    while (angle >= 360.0)
        angle -= 360.0;

    if (NotifyHighDir)
        (*NotifyHighDir)(param, this, angle);
}

/*##########################################################################
#
#   Name       : TPulse::ReportLowDirection
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::ReportLowDirection(void *param)
{
    double pos;
    double wl;
    double val;
    bool reported = false;
    int freq = GetLowFreq();

    if (!freq)
        return;

    pos = GetLowChanDiffNs() / 1000000000.0 * (double)SPEED_OF_LIGHT;
    wl = (double)SPEED_OF_LIGHT / (double)freq;

    while (pos - wl > -FDistance)
        pos -= wl;

    for (;;)
    {
        if (pos <= -FDistance)
        {
            if (!reported && FDistance / pos < 1.4)
                DoNotifyLowDir(param, -90.0);
            break;
        }
        else
        {
            if (pos >= FDistance)
            {
                if (!reported && FDistance / pos < 1.4)
                    DoNotifyLowDir(param, 90.0);
                break;
            }
            else
            {
                reported = true;

                val = pos / FDistance;
                val = asin(val) * 180.0 / PI;

                DoNotifyLowDir(param, val);
                DoNotifyLowDir(param, 180.0 - val);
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
#   Name       : TPulse::ReportHighDirection
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TPulse::ReportHighDirection(void *param)
{
    double pos;
    double wl;
    double val;
    bool reported = false;
    int freq = GetHighFreq();

    if (!freq)
        return;

    pos = GetHighChanDiffNs() / 1000000000.0 * (double)SPEED_OF_LIGHT;
    wl = (double)SPEED_OF_LIGHT / (double)freq;

    while (pos - wl > -FDistance)
        pos -= wl;

    for (;;)
    {
        if (pos <= -FDistance)
        {
            if (!reported && FDistance / pos < 1.4)
                DoNotifyHighDir(param, -90.0);
            break;
        }
        else
        {
            if (pos >= FDistance)
            {
                if (!reported && FDistance / pos < 1.4)
                    DoNotifyHighDir(param, 90.0);
                break;
            }
            else
            {
                reported = true;

                val = pos / FDistance;
                val = asin(val) * 180.0 / PI;

                DoNotifyHighDir(param, val);
                DoNotifyHighDir(param, 180.0 - val);
            }
        }

        if (pos + wl < FDistance)
            pos += wl;
        else
            break;
    }
}
