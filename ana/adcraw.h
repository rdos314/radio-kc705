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
# adcraw.h
# ADC raw class
#
########################################################################*/

#ifndef _ADCRAW_H
#define _ADCRAW_H

#include "thread.h"
#include "sigdev.h"
#include "adcana.h"

#define ANA_COUNT       1024

struct TAdcRawEntry
{
    int DiffTime;
    struct TFilterEntry Data;
};

struct TAdcRawData
{
    long long Ns;
    int SizeArr[11];
    struct TAdcRawEntry *EntryPtr[11];
    struct TAdcRawEntry EntryArr[200];
};

struct TAdcFreqEntry
{
    bool Used;
    int DiffNs;
    int Chan;
    bool UseA;
    int Amp;
    int Freq;
    int FreqPeriod;
    int PhaseDiff;
    int Diff;
};

class TAdcRaw : public TThread
{
public:
    TAdcRaw();
    virtual ~TAdcRaw();

    void Setup(int Start, int Incr, int Periods);

    struct TAdcRawData *Get();
    void Post();

protected:
    int GetParams(struct TAdcRawData *data, int start_diff);
    bool UpdateFreq();
    bool UpdateDiff();
    void HandleData(struct TAdcRawData *data);
    virtual void Execute();

    TFile FLogFile;

    int FIncr;
    int FFreqArr[11];
    int FPeriods;
    long double FDrift;
    long double FSdFact;
    long double FChanDiff;
    long double FStartFreq;
    int FScanNs;

    bool FCurrUseA;
    int FCurrNs;
    int FCurrFreq;
    int FCurrDiff;
    int FCurrCount;
    int FCurrUsed;
    struct TAdcFreqEntry FCurrArr[32];

    int FReadIndex;
    int FWriteIndex;
    struct TAdcRawData *FDataArr[ANA_COUNT];

    TSignalDevice FSigDev;

};

#endif
