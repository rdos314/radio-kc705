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
# adcana.h
# ADC ana class
#
########################################################################*/

#ifndef _ADCANA_H
#define _ADCANA_H

#include "thread.h"
#include "sigdev.h"
#include "file.h"

struct TFilterEntry
{
    short int Amp[2];
    short int Phase[2];
    short int Level;
    short int PhaseDiff;
};

struct TFilterData
{
    long long Time;
    short int SizeArr[11];
    short int LevelArr[11];
    struct TFilterEntry *EntryArr[11];
};

struct TAnaEntry
{
    short int Amp;
    short int AmpError;
    short int PhaseError;
    short int Distance;
    int Freq;
};

struct TAnaData
{
    long long Ns;
    int Duration;
    int Freq;
    int Amp[2];
    int LevelError;
    int Count;
    struct TAnaEntry EntryArr[32];
};

class TAdcAna : public TThread
{
public:
    TAdcAna(int device);
    virtual ~TAdcAna();

    void StartUp(int Start, int Incr, int Periods);

protected:
    int GetPhase(int chan, struct TFilterData *data);
    int GetMultiPhase(int chan, struct TFilterData *data);
    bool GetOptChan(struct TFilterData *data);
    bool GetMultiOptChan(struct TFilterData *data);
    long double CalcRelAmp(int chan);
    bool CalcAmp(struct TFilterData *data);

    void FillUpData(struct TFilterData *indata, struct TAnaData *outdata);
    void HandleData(struct TFilterData *data);

    void CheckData(struct TFilterData *data);

    virtual void Execute();

    int FDevice;
    int FIncr;
    int FFreqArr[11];
    int FPeriods;
    long double FDrift;
    long double FSdFact;
    long double FChanDiff;
    long double FStartFreq;

    int FOptChan;
    int FCurrFreq;
    long double FCurrAmpComp;
    int FCurrAmp[2];
    int FLevelError;
    TFile FLogFile;


};

#endif
