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
    int count;
    int chan;
    struct TAdcRawEntry *e;
    long long sec = data->Ns / 1000000000;
    int ns = (int)(data->Ns % 1000000000);
    int us = ns / 1000;
    long double base_freq;
    long double freq1;
    long double freq2;
    long double freq;
    long double fact;
    long double dval;
    int val;

    str.printf("%lld.%06d: \r\n", sec, us);
    FLogFile.Write(str.GetData(), str.GetSize());

    for (chan = 0; chan < 11; chan++)
    {
        count = data->SizeArr[chan];

        if (count)
        {
            base_freq = (long double)FFreqArr[chan];
            fact = FDrift * base_freq;
            e = data->EntryPtr[chan];

            for (i = 0; i < count; i++)
            {
                str.printf("  %d: %d %d/%d ", chan, e->DiffTime, e->Data.Amp[0], e->Data.Amp[1]);
                FLogFile.Write(str.GetData(), str.GetSize());

                freq1 = (long double)e->Data.Phase[0] * fact;
                freq1 += base_freq;
                val = (int)(freq1 + 0.5);

                str.printf("%d.%06d/", val / 1000000, val % 1000000);
                FLogFile.Write(str.GetData(), str.GetSize());

                freq2 = (long double)e->Data.Phase[1] * fact;
                freq2 += base_freq;
                val = (int)(freq2 + 0.5);

                str.printf("%d.%06d MHz ", val / 1000000, val % 1000000);
                FLogFile.Write(str.GetData(), str.GetSize());

                freq = (freq1 + freq2) / 2.0;

                dval = (long double)e->Data.PhaseDiff / 65536.0;
                dval = dval / freq;
                dval *= 10000000000.0;
                val = (int)(dval + 0.5);

                str.printf("%d.%01d ns ", val / 10, val % 10);
                FLogFile.Write(str.GetData(), str.GetSize());

                e++;
            }
        }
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
