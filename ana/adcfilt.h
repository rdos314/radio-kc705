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
# adcfilt.h
# ADC filter class
#
########################################################################*/

#ifndef _ADCFILT_H
#define _ADCFILT_H

#include "thread.h"
#include "sigdev.h"
#include "adcana.h"

#define FILT_AVG_COUNT       16

struct TAdcAnaData
{
    short int Amp[2];
    int Phase[2];
    short int Level;
    short int Diff;
};

struct TAdcChanAnaData
{
    int Count;
    int AmpMean;
    int AmpSd;
    int PhaseMean[2];
    int PhaseSd[2];
    struct TAdcAnaData Data[2 * FILT_AVG_COUNT];
};

struct TAdcAnaEntry
{
    long long time;
    struct TAdcChanAnaData Chan[11];
};

class TAdcFilter : public TThread
{
public:
    TAdcFilter(int index, int freq[11], int periods);
    virtual ~TAdcFilter();

    struct TAdcAnaEntry *Get();
    void Post();

protected:
    void FixupPhases(struct TAdcChanAnaData *cdata);
    void CalcAmp(struct TAdcChanAnaData *cdata);
    void CalcPhase(struct TAdcChanAnaData *cdata);
    void HandleData(struct TAdcAnaEntry *entry);

    virtual void Execute();

    int FFreqArr[11];
    int FPeriods;
    bool FBusy;
    struct TAdcAnaEntry FCurr;

    TSignalDevice FWaitSignal;
};

#endif
