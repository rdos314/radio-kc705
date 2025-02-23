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
# adcraw.cpp
# ADC raw thread class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "str.h"
#include "adcraw.h"

/*##########################################################################
#
#   Name       : TAdcRaw::TAdcRaw
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRaw::TAdcRaw()
 : FLogFile("c:/ana/log.txt", 0)
{
    int i;

    FReadIndex = 0;
    FWriteIndex = 0;

    for (i = 0; i < ANA_COUNT; i++)
        FDataArr[i] = (struct TAdcRawData *)malloc(sizeof(struct TAdcRawData));

    Start("Adc Raw", 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcRaw::~TAdcRaw
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRaw::~TAdcRaw()
{
    int i;

    for (i = 0; i < ANA_COUNT; i++)
        free(FDataArr[i]);
}

/*##########################################################################
#
#   Name       : TAdcRaw::Setup
#
#   Purpose....: Setup
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRaw::Setup(int StartFreq, int Incr, int Periods)
{
    int i;
    int freq;
    long double dval;

    FSdFact = 0.9 * (long double)Periods;

    FPeriods = Periods;
    FIncr = Incr;
    FDrift = 1.0 / (long double)Periods / 32768.0;
    FStartFreq = (long double)StartFreq;
    FChanDiff = (long double)Incr;

    for (i = 0; i < 11; i++)
    {
        freq = StartFreq + i * Incr;
        FFreqArr[i] = freq;
    }

    dval = 1000000000.0 / (long double)FFreqArr[5] * (long double)FPeriods;
    FScanNs = (int)(dval + 0.5);
}

/*##########################################################################
#
#   Name       : TAdcRaw::Get
#
#   Purpose....: Get data entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
struct TAdcRawData *TAdcRaw::Get()
{
    int next = (FWriteIndex + 1) % ANA_COUNT;

    if (next == FReadIndex)
        return 0;
    else
        return FDataArr[FWriteIndex];
}

/*##########################################################################
#
#   Name       : TAdcRaw::Post
#
#   Purpose....: Post data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRaw::Post()
{
    int next = (FWriteIndex + 1) % ANA_COUNT;

    if (FReadIndex == FWriteIndex)
    {
        FWriteIndex = next;
        FSigDev.Signal();
    }
    else
        FWriteIndex = next;
}

/*##########################################################################
#
#   Name       : TAdcRaw::GetParams
#
#   Purpose....: Get params
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TAdcRaw::GetParams(struct TAdcRawData *data, int start_diff)
{
    int chan;
    int count;
    int i;
    struct TAdcRawEntry *e;
    struct TAdcFreqEntry *d;
    int used_diff;
    int diff;
    long double dval;
    long double phase;
    long double base_freq;
    long double freq;
    long double fact;
    long double period;
    bool has_data = false;
    int use_a;
    int UsedCount = 0;
    int SumA = 0;
    int SumB = 0;
    int WSumA = 0;
    int WSumB = 0;
    int cfreq;
    int cperiod;

    for (chan = 0; chan < 11; chan++)
    {
        e = data->EntryPtr[chan];
        count = data->SizeArr[chan];
        for (i = 0; i < count; i++)
        {
            if (e->DiffTime >= start_diff)
            {
                if (has_data)
                {
                    if (used_diff > e->DiffTime)
                        used_diff = e->DiffTime;
                }
                else
                {
                    used_diff = e->DiffTime;
                    has_data = true;
                }
                break;
            }
            e++;
        }
    }

    if (!has_data)
        return 0;

    for (chan = 0; chan < 11; chan++)
    {
        e = data->EntryPtr[chan];
        count = data->SizeArr[chan];
        for (i = 0; i < count; i++)
        {
            diff = e->DiffTime - used_diff;
            if (diff >= 0 && diff <= FScanNs)
            {
                UsedCount++;
                SumA += e->Data.Amp[0];
                SumB += e->Data.Amp[1];
                WSumA += chan * e->Data.Amp[0];
                WSumB += chan * e->Data.Amp[1];
            }
            e++;
        }
    }

    if (UsedCount >= 3)
    {
        if (SumA >= SumB)
        {
            use_a = true;
            dval = (long double)WSumA / (long double)SumA;
        }
        else
        {
            use_a = false;
            dval = (long double)WSumB / (long double)SumB;
        }

        chan = (int)(dval + 0.5);

        dval = FStartFreq + FChanDiff * dval;
        FCurrFreq = (int)(dval + 0.5);

        dval = 1000000000.0 / 2.0 / (long double)FFreqArr[chan] * (long double)FPeriods;
        FCurrNs = (int)(dval + 0.5);

        FCurrUseA = use_a;

        FCurrCount = 0;
        d = FCurrArr;

        for (chan = 0; chan < 11; chan++)
        {
            e = data->EntryPtr[chan];
            count = data->SizeArr[chan];

            if (count)
            {
                base_freq = (long double)FFreqArr[chan];
                fact = FDrift * base_freq;
                period = fact * 65536.0;

                for (i = 0; i < count; i++)
                {
                    diff = e->DiffTime - used_diff;
                    if (diff >= 0 && diff <= FCurrNs)
                    {
                        d->Used = true;
                        d->DiffNs = e->DiffTime;
                        d->Chan = chan;
                        d->PhaseDiff = e->Data.PhaseDiff;
                        if (use_a)
                        {
                            d->UseA = true;
                            d->Amp = e->Data.Amp[0];
                            phase = (long double)e->Data.Phase[0];
                        }
                        else
                        {
                            d->UseA = false;
                            d->Amp = e->Data.Amp[1];
                            phase = (long double)e->Data.Phase[1];
                        }

                        freq = base_freq + phase * fact;

                        cfreq = (int)(freq + 0.5);
                        cperiod = (int)(period + 0.5);

                        if (cfreq > FCurrFreq)
                        {
                            while (cfreq - cperiod >= FCurrFreq)
                                cfreq -= cperiod;

                            if (cfreq - FCurrFreq > cperiod / 2)
                                cfreq -= cperiod;
                        }
                        else
                        {
                            while (cfreq + cperiod <= FCurrFreq)
                                cfreq += cperiod;

                            if (FCurrFreq - cfreq > cperiod / 2)
                                cfreq += cperiod;
                        }

                        d->Freq = cfreq;
                        d->FreqPeriod = cperiod;

                        FCurrCount++;
                        d++;
                    }
                    e++;
                }
            }
        }

        FCurrUsed = FCurrCount;

        return used_diff;
    }
    else
        return 0;

}

/*##########################################################################
#
#   Name       : TAdcRaw::UpdateFreq
#
#   Purpose....: Update frequencies
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcRaw::UpdateFreq()
{
    int i;
    int sum = 0;
    long long wsum = 0;
    int freq;
    int cfreq;
    int cperiod;
    struct TAdcFreqEntry *d;
    int count = FCurrCount;
    bool changed = false;

    d = FCurrArr;

    for (i = 0; i < count; i++)
    {
        if (d->Used)
        {
            sum += d->Amp;
            wsum += (long long)d->Freq *(long long)d->Amp;
        }
        d++;
    }

    freq = (int)(wsum / sum);
    FCurrFreq = freq;

    d = FCurrArr;

    for (i = 0; i < count; i++)
    {
        if (d->Used)
        {
            cfreq = d->Freq;
            cperiod = d->FreqPeriod;

            if (cfreq > FCurrFreq)
            {
                while (cfreq - cperiod >= FCurrFreq)
                    cfreq -= cperiod;

                if (cfreq - FCurrFreq > cperiod / 2)
                    cfreq -= cperiod;
            }
            else
            {
                while (cfreq + cperiod <= FCurrFreq)
                    cfreq += cperiod;

                if (FCurrFreq - cfreq > cperiod / 2)
                    cfreq += cperiod;
            }

            if (d->Freq != cfreq)
            {
                d->Freq = cfreq;
                changed = true;
            }
        }
        d++;
    }

    return changed;
}

/*##########################################################################
#
#   Name       : TAdcRaw::UpdateDiff
#
#   Purpose....: Update phase differences
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcRaw::UpdateDiff()
{
    int i;
    struct TAdcFreqEntry *d;
    int count;
    long double dval;
    int val;
    int sum;
    int wsum;
    int diff;
    int max_diff;
    int max_index;

    d = FCurrArr;
    count = FCurrCount;
    sum = 0;
    wsum = 0;

    for (i = 0; i < count; i++)
    {
        if (d->Used)
        {
            dval = (long double)d->PhaseDiff / 65536.0;
            dval = 10000000000.0 * dval / FCurrFreq;
            val = (int)(dval + 0.5);
            d->Diff = val;
            sum += d->Amp;
            wsum += d->Amp * val;
        }
        d++;
    }

    diff = wsum / sum;
    FCurrDiff = diff;

    d = FCurrArr;
    max_diff = 0;
    max_index = -1;

    for (i = 0; i < count; i++)
    {
        if (d->Used)
        {
            val = d->Diff - diff;
            if (val > 0)
            {
                if (val > max_diff)
                {
                    max_diff = val;
                    max_index = i;
                }
            }
            else
            {
                val = -val;
                if (val > max_diff)
                {
                    max_diff = val;
                    max_index = i;
                }
            }
        }
        d++;
    }

    if (max_diff > 10)
    {
        FCurrArr[max_index].Used = false;
        FCurrUsed--;
        return true;
    }
    else
        return false;
}

/*##########################################################################
#
#   Name       : TAdcRaw::HandleData
#
#   Purpose....: Handle data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRaw::HandleData(struct TAdcRawData *data)
{
    TString str;
    int i;
    long long sec = data->Ns / 1000000000;
    int ns = (int)(data->Ns % 1000000000);
    int diff;
    int pdiff;
    struct TAdcFreqEntry *d;
    int count;

    diff = GetParams(data, 0);
    while (diff)
    {
        for (i = 0; i < 10; i++)
            if (!UpdateFreq())
                break;

        while (FCurrUsed >= 3)
        {
            if (UpdateDiff())
            {
                for (i = 0; i < 10; i++)
                    if (!UpdateFreq())
                        break;
            }
            else
                break;
        }

        if (FCurrUsed >= 3)
        {
            str.printf("%lld.%09d ", sec, ns + diff);
            FLogFile.Write(str.GetData(), str.GetSize());

            pdiff = FCurrDiff;

            if (FCurrUseA)
            {
                if (pdiff >= 0)
                    str.printf("0 %d.%06d %d.%01d\r\n", FCurrFreq / 1000000, FCurrFreq % 1000000, pdiff / 10, pdiff % 10);
                else
                {
                    pdiff = -pdiff;
                    str.printf("0 %d.%06d -%d.%01d\r\n", FCurrFreq / 1000000, FCurrFreq % 1000000, pdiff / 10, pdiff % 10);
                }
            }
            else
            {
                if (pdiff >= 0)
                    str.printf("1 %d.%06d %d.%01d\r\n", FCurrFreq / 1000000, FCurrFreq % 1000000, pdiff / 10, pdiff % 10);
                else
                {
                    pdiff = -pdiff;
                    str.printf("1 %d.%06d -%d.%01d\r\n", FCurrFreq / 1000000, FCurrFreq % 1000000, pdiff / 10, pdiff % 10);
                }
            }
            FLogFile.Write(str.GetData(), str.GetSize());

/*

            d = FCurrArr;
            count = FCurrCount;

            for (i = 0; i < count; i++)
            {
                if (d->Used)
                {
                    pdiff = d->Diff;
                    if (pdiff >= 0)
                        str.printf("    %d: %d %d %d.%06d MHz %d.%01d ns \r\n", d->Chan, d->DiffNs, d->Amp, d->Freq / 1000000, d->Freq % 1000000, pdiff / 10, pdiff % 10);
                    else
                    {
                        pdiff = -pdiff;
                        str.printf("    %d: %d %d %d.%06d MHz -%d.%01d ns \r\n", d->Chan, d->DiffNs, d->Amp, d->Freq / 1000000, d->Freq % 1000000, pdiff / 10, pdiff % 10);
                    }
                    FLogFile.Write(str.GetData(), str.GetSize());
                }
                d++;
            }
*/

        }
        diff = GetParams(data, diff + FCurrNs);
    }
}

/*##########################################################################
#
#   Name       : TAdcRaw::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRaw::Execute()
{
    struct TAdcRawData *data;

    RdosMoveToNewCore();

    for (;;)
    {
        if (FReadIndex == FWriteIndex)
            FSigDev.WaitForever();
        else
        {
            data = FDataArr[FReadIndex];
            HandleData(data);
            FReadIndex = (FReadIndex + 1) % ANA_COUNT;
        }
    }

}
