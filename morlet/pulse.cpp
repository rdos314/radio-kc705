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
#   Name       : TPulse::TPulse
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulse::TPulse(struct TFilterData *data, TMorlet *low_narrow, TMorlet *low_wide, TMorlet *high_wide , int low_narrow_limit, int low_wide_limit, int high_limit)
{
    int i;
    struct TFilterRaw *raw = data->RawArr;

    FDistance = 1.0;
    FAngle = 0.0;

    FLowNarrow = low_narrow;
    FLowWide = low_wide;
    FHighWide = high_wide;

    FLowNarrowLimit = low_narrow_limit;
    FLowWideLimit = low_wide_limit;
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
    if (ok)
        ok = CreateHighComposite();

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

    maxA = 0;
    maxB = 0;

    for (i = 0; i < 900; i++)
    {
        val = wave->Calc(FChanA + i + 3300, FLowPhaseA + i);
        FLowAmpA[i] = val;
        if (val > maxA)
        {
            indA = i;
            maxA = val;
        }

        val = wave->Calc(FChanB + i + 3300, FLowPhaseB + i);
        FLowAmpB[i] = val;
        if (val > maxB)
        {
            indB = i;
            maxB = val;
        }
    }

    FLowStartA = 0;
    FLowStartB = 0;
    FLowLenA = 0;
    FLowLenB = 0;

    for (i = indA; i >= 0; i--)
    {
        if (FLowAmpA[i] > FLowNarrowLimit)
            FLowStartA = 3300 + i;
        else
            break;
    }

    for (i = indB; i >= 0; i--)
    {
        if (FLowAmpB[i] > FLowNarrowLimit)
            FLowStartB = 3300 + i;
        else
            break;
    }

    if (FLowStartA && FLowStartB)
    {
        for (i = FLowStartA - 3300; i < 900; i++)
        {
            if (FLowAmpA[i] > FLowNarrowLimit)
                FLowLenA++;
            else
                break;
        }

        for (i = FLowStartB - 3300; i < 900; i++)
        {
            if (FLowAmpB[i] > FLowNarrowLimit)
                FLowLenB++;
            else
                break;
        }
    }

    if (FLowLenA > 1 && FLowLenB > 1)
    {
        start = FLowStartA - 3300;
        sp = FLowPhaseA[start];
        cp = sp;
        wc = 0;

        for (i = 1; i < FLowLenA; i++)
        {
            phase = FLowPhaseA[start + i];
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
        sp = FLowPhaseB[start];
        cp = sp;
        wc = 0;

        for (i = 1; i < FLowLenB; i++)
        {
            phase = FLowPhaseB[start + i];
            pdiff = phase - cp;

            if (pdiff > 0.5)
                wc--;

            if (pdiff < -0.5)
                wc++;

            cp = phase;
        }

        phase = phase - sp + (double)wc;
        freqB = phase / (double)(FLowLenB - 1) * 750.0;

        ok = true;

        if (freqA > 40.0 && freqA < 50.0)
        {
            if (freqB > 40.0 && freqB < 50.0)
                freq = 1000000 * (freqA + freqB) / 2.0;
            else
                freq = 1000000 * freqA;
        }
        else
        {
            if (freqB > 40.0 && freqB < 50.0)
                freq = 1000000 * freqB;
            else
                ok = false;
        }
    }

    if (ok)
    {
        FLowFreq = (int)(freq + 0.5);

        pinc = freq / 750.0 / 1000000.0;
        phase = 0;

        for (i = 0; i < 900; i++)
        {
            pa = FLowPhaseA[i];
            pdiff = pa - phase;
            if (pdiff > 0.5)
                pa -= 1.0;

            if (pdiff < -0.5)
                pa += 1.0;

            pb = FLowPhaseB[i];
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
                diff = FLowPhaseB[i] - FLowPhaseA[i];

                while (diff > 0.5)
                    diff -= 1.0;

                while (diff < -0.5)
                    diff += 1.0;

                psum += diff;
                asum += (FLowAmpA[i] + FLowAmpB[i]) / 2;
            }

            FLowNarrowAvg = (double)asum / (double)pl;

            diff = psum / pl;
            period = 1000000000.0 / freq;

            FLowChanDiffNs = diff * period;
        }
        else
            ok = false;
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
    int i;
    int val;
    int maxval;
    double p;
    double pdiff;
    double psum;
    double pval;
    int count;

    if (diff > 0.0)
        sd = (int)(diff + 0.5);
    else
        sd = -(int)(-diff + 0.5);

    sa = sd / 2;
    sb = -(sd - sa);

    for (i = 0; i < 1300; i++)
        FLowComp[i] = FChanA[i + 3100 + sa] + FChanB[i + 3100 + sb];

    for (i = 0; i < 900; i++)
        FLowAmp[i] = wave->Calc(FLowComp + i + 200, 0) / 2;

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

    FLowWideAvg = (double)sum / (double)pl;

    FLowStart = -1;

    maxval = 0;

    for (i = ps; i <= pe; i++)
    {
        val = FLowAmp[i];

        if (val > FLowWideLimit && val > maxval)
        {
            maxval = val;
            FLowStart = i;
        }
    }

    if (FLowStart >= 0)
    {
        for (i = FLowStart; i >= 0; i--)
        {
            if (FLowAmp[i] > FLowWideLimit)
                FLowStart = i;
            else
                break;
        }

        FLowSize = 0;
        count = 0;

        for (i = FLowStart; i < 900; i++)
        {
            if (FLowAmp[i] > FLowWideLimit)
            {
                FLowSize++;
                count = 0;
            }
            else
            {
                if (count > 10)
                    break;
                else
                    count++;
            }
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
#   Name       : TPulse::FindHighPulse
#
#   Purpose....: FindHighPulse
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::FindHighPulse()
{
    bool ok = false;
    TMorlet *wave = FHighWide;
    int i;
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

    maxA = 0;
    maxB = 0;

    for (i = 0; i < 900; i++)
    {
        val = wave->Calc(FChanA + i + 3300, FHighPhaseA + i);
        FHighAmpA[i] = val;
        if (val > maxA)
        {
            indA = i;
            maxA = val;
        }

        val = wave->Calc(FChanB + i + 3300, FHighPhaseB + i);
        FHighAmpB[i] = val;
        if (val > maxB)
        {
            indB = i;
            maxB = val;
        }
    }

    FHighStartA = 0;
    FHighStartB = 0;
    FHighLenA = 0;
    FHighLenB = 0;

    for (i = indA; i >= 0; i--)
    {
        if (FHighAmpA[i] > FHighLimit)
            FHighStartA = 3300 + i;
        else
            break;
    }

    for (i = indB; i >= 0; i--)
    {
        if (FHighAmpB[i] > FHighLimit)
            FHighStartB = 3300 + i;
        else
            break;
    }

    if (FHighStartA && FHighStartB)
    {
        for (i = FHighStartA - 3300; i < 900; i++)
        {
            if (FHighAmpA[i] > FHighLimit)
                FHighLenA++;
            else
                break;
        }

        for (i = FHighStartB - 3300; i < 900; i++)
        {
            if (FHighAmpB[i] > FHighLimit)
                FHighLenB++;
            else
                break;
        }
    }

    if (FHighLenA > 1 && FHighLenB > 1)
    {
        start = FHighStartA - 3300;
        sp = FHighPhaseA[start];
        cp = sp;
        wc = 0;

        for (i = 1; i < FHighLenA; i++)
        {
            phase = FHighPhaseA[start + i];
            pdiff = phase - cp;

            if (pdiff > 0.5)
                wc--;

            if (pdiff < -0.5)
                wc++;

            cp = phase;
        }

        phase = phase - sp + (double)wc;
        freqA = phase / (double)(FHighLenA - 1) * 750.0;

        start = FHighStartB - 3300;
        sp = FHighPhaseB[start];
        cp = sp;
        wc = 0;

        for (i = 1; i < FHighLenB; i++)
        {
            phase = FHighPhaseB[start + i];
            pdiff = phase - cp;

            if (pdiff > 0.5)
                wc--;

            if (pdiff < -0.5)
                wc++;

            cp = phase;
        }

        phase = phase - sp + (double)wc;
        freqB = phase / (double)(FHighLenB - 1) * 750.0;

        ok = true;

        if (freqA > 185.0 && freqA < 195.0)
        {
            if (freqB > 185.0 && freqB < 195.0)
                freq = 1000000 * (freqA + freqB) / 2.0;
            else
                freq = 1000000 * freqA;
        }
        else
        {
            if (freqB > 185.0 && freqB < 195.0)
                freq = 1000000 * freqB;
            else
                ok = false;
        }
    }

    if (ok)
    {
        FHighFreq = (int)(freq + 0.5);

        pinc = freq / 750.0 / 1000000.0;
        phase = 0;

        for (i = 0; i < 900; i++)
        {
            pa = FHighPhaseA[i];
            pdiff = pa - phase;
            if (pdiff > 0.5)
                pa -= 1.0;

            if (pdiff < -0.5)
                pa += 1.0;

            pb = FHighPhaseB[i];
            pdiff = pb - phase;
            if (pdiff > 0.5)
                pb -= 1.0;

            if (pdiff < -0.5)
                pb += 1.0;

            FHighPhase[i] = (pa + pb) / 2.0 - phase;
            phase += pinc;
            if (phase > 0.5)
                phase -= 1.0;
        }

        if (FHighStartA > FHighStartB)
            ps = FHighStartA - 3300;
        else
            ps = FHighStartB - 3300;

        if (FHighStartA + FHighLenA > FHighStartB + FHighLenB)
            pe = FHighStartA + FHighLenA - 3300;
        else
            pe = FHighStartB + FHighLenB - 3300;

        pl = pe - ps;

        if (pl > 0)
        {
            psum = 0;
            asum = 0;

            for (i = ps; i <= pe; i++)
            {
                diff = FHighPhaseB[i] - FHighPhaseA[i];

                while (diff > 0.5)
                    diff -= 1.0;

                while (diff < -0.5)
                    diff += 1.0;

                psum += diff;
                asum += (FHighAmpA[i] + FHighAmpB[i]) / 2;
            }

            FHighWideAvg = (double)asum / (double)pl;

            diff = psum / pl;
            period = 1000000000.0 / freq;

            FHighChanDiffNs = diff * period;

            while (FHighChanDiffNs - FLowChanDiffNs > 0.5 * period)
                FHighChanDiffNs -= period;

            while (FHighChanDiffNs - FLowChanDiffNs < -0.5 * period)
                FHighChanDiffNs += period;
        }
        else
            ok = false;
    }

    if (!ok)
    {
        FHighFreq = 0;
        FHighChanDiffNs = 0.0;
    }

    return ok;
}

/*##########################################################################
#
#   Name       : TPulse::CreateHighComposite
#
#   Purpose....: Create high composite signal
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TPulse::CreateHighComposite()
{
    bool ok = false;
    TMorlet *wave = FHighWide;
    double diff = FHighChanDiffNs * 0.75;
    int sum;
    int sd;
    int sa, sb;
    int ps, pe, pl;
    int i;
    int val;
    int maxval;
    double p;
    double pdiff;
    double psum;
    double pval;
    int count;

    if (diff > 0.0)
        sd = (int)(diff + 0.5);
    else
        sd = -(int)(-diff + 0.5);

    sa = sd / 2;
    sb = -(sd - sa);

    for (i = 0; i < 1300; i++)
        FHighComp[i] = FChanA[i + 3100 + sa] + FChanB[i + 3100 + sb];

    for (i = 0; i < 900; i++)
        FHighAmp[i] = wave->Calc(FHighComp + i + 200, 0) / 2;

    if (FHighStartA > FHighStartB)
        ps = FHighStartB - 3300;
    else
        ps = FHighStartA - 3300;

    if (FHighStartA + FHighLenA > FHighStartB + FHighLenB)
        pe = FHighStartB + FHighLenB - 3300;
    else
        pe = FHighStartA + FHighLenA - 3300;

    pl = pe - ps;

    sum = 0;

    for (i = ps; i <= pe; i++)
        sum += FHighAmp[i];

    FHighWideAvg = (double)sum / (double)pl;

    FHighStart = -1;

    maxval = 0;

    for (i = ps; i <= pe; i++)
    {
        val = FHighAmp[i];

        if (val > FHighLimit && val > maxval)
        {
            maxval = val;
            FHighStart = i;
        }
    }

    if (FHighStart >= 0)
    {
        for (i = FHighStart; i >= 0; i--)
        {
            if (FHighAmp[i] > FHighLimit)
                FHighStart = i;
            else
                break;
        }

        FHighSize = 0;
        count = 0;

        for (i = FHighStart; i < 900; i++)
        {
            if (FHighAmp[i] > FHighLimit)
            {
                FHighSize++;
                count = 0;
            }
            else
            {
                if (count > 10)
                    break;
                else
                    count++;
            }
        }
        ok = true;
    }

    if (!ok)
    {
        FHighFreq = 0;
        FHighChanDiffNs = 0.0;
    }

    return ok;
}

/*##########################################################################
#
#   Name       : TPulse::GetRawA
#
#   Purpose....: Get raw A channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRawA(int index)
{
    int val;

    if (index >= 0 && index < 900)
        return FChanA[3300 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetRawB
#
#   Purpose....: Get raw B channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetRawB(int index)
{
    int val;

    if (index >= 0 && index < 900)
        return FChanB[3300 + index];
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowNarrowAmp
#
#   Purpose....: Get low narrow amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowNarrowAmp()
{
    return (int)(FLowNarrowAvg + 0.5);
}

/*##########################################################################
#
#   Name       : TPulse::GetLowWideAmp
#
#   Purpose....: Get low wide amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowWideAmp()
{
    return (int)(FLowWideAvg + 0.5);
}

/*##########################################################################
#
#   Name       : TPulse::GetHighWideAmp
#
#   Purpose....: Get high wide amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetHighWideAmp()
{
    return (int)(FHighWideAvg + 0.5);
}

/*##########################################################################
#
#   Name       : TPulse::GetLowAmpA
#
#   Purpose....: Get low amp A
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowAmpA(int index)
{
    int val;

    if (index >= 0 && index < 900)
        val = FLowAmpA[index];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowAmpB
#
#   Purpose....: Get low amp B
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowAmpB(int index)
{
    int val;

    if (index >= 0 && index < 900)
        val = FLowAmpB[index];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetLowComp
#
#   Purpose....: Get low composite
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetLowComp(int index)
{
    int val;

    if (index >= 0 && index < 900)
        val = FLowComp[index + 200];
    else
        val = 0;

    return val;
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

    if (index >= FLowStart && index < FLowStart + FLowSize)
        val = FLowAmp[index];
    else
        val = 0;

    return val;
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
    double val;

    if (index >= FLowStart && index < FLowStart + FLowSize)
        val = 360.0 * FLowPhase[index];
    else
        val = 0.0;

    return val;
}


/*##########################################################################
#
#   Name       : TPulse::GetHighAmpA
#
#   Purpose....: Get high amp A
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetHighAmpA(int index)
{
    int val;

    if (index >= 0 && index < 900)
        val = FHighAmpA[index];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighAmpB
#
#   Purpose....: Get high amp B
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetHighAmpB(int index)
{
    int val;

    if (index >= 0 && index < 900)
        val = FHighAmpB[index];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighComp
#
#   Purpose....: Get high composite
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TPulse::GetHighComp(int index)
{
    int val;

    if (index >= 0 && index < 900)
        val = FHighComp[index + 200];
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

    if (index >= FHighStart && index < FHighStart + FHighSize)
        val = FHighAmp[index];
    else
        val = 0;

    return val;
}

/*##########################################################################
#
#   Name       : TPulse::GetHighPhase
#
#   Purpose....: Get high phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TPulse::GetHighPhase(int index)
{
    double val;

    if (index >= FHighStart && index < FHighStart + FHighSize)
        val = 360.0 * FHighPhase[index];
    else
        val = 0.0;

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
