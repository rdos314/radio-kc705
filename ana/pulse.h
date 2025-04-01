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
# pulse.h
# Pulse class
#
########################################################################*/

#ifndef _PULSE_H
#define _PULSE_H

struct TFilterChan
{
    short int Chan;
    short int Amp;
    short int Phase;
    short int PhaseDiff;
};

struct TFilterRaw
{
    short int AmpA;
    short int AmpB;
};

struct TFilterData
{
    long long Time;
    short int ChanCount;
    short int UseA;
    int PhaseDiff;
    struct TFilterChan ChanArr[30];
    struct TFilterRaw RawArr[8128];
};
class TIir
{
public:
    TIir(double ac[3], double bc[3]);
    ~TIir();

    int Add(int val);

    int a[3];
    int b[3];

    int x[3];
    int y[3];
};

class TPulse
{
public:
    TPulse(struct TFilterData *data, int base, int incr);
    TPulse(int *data, int freq);
    virtual ~TPulse();

    void Filter();

    int GetRawLowPos();
    int GetLowPos();

    int GetRaw(int index);
    int GetRelRaw(int index);

    bool IsValidRel(int index);

    int GetLow(int index);
    int GetRelLow(int index);

    int GetHigh(int index);
    int GetRelHigh(int index);

    int GetLowFreq();
    int GetHighFreq();

    double GetLowDiff();
    double GetHighDiff();

    int GetLowAmpA(int index);
    double GetLowPhaseA(int index);
    int GetLowAmpB(int index);
    double GetLowPhaseB(int index);

    int GetHighAmpA(int index);
    double GetHighPhaseA(int index);
    int GetHighAmpB(int index);
    double GetHighPhaseB(int index);

    int GetRelHighAmp(int index);
    double GetRelHighPhase(int index);

protected:
    static int CalcPower(int *data, int samples);
    static double CalcPhase(int *data, int samples, int phase, int incr);
    int CalcAmp2(int *data, int samples, int incr);
    int CalcAmp(int *data, int samples, int incr);
    int CalckHzAmp2(int *data, int samples, int f);
    int SelectLowFreq(int *data, int samples);
    int SelectHighFreq(int *data, int samples);
    int CalcFreq(int *data, int samples, int freq);
    void SetupIncr(int freq);
    void CalcAmp(int *data, int samples, int size, int *amp, int *pharr);

    void SetupSmoothAmp(int *amp, int *buf, int samples, int diff, int size);
    void SetupSmoothPhase(int *phase, int *buf, int samples, int diff, int size);
    void SetupPhase(int *buf, int samples, int low, int high);
    void SetupLinear(int *buf, int samples, int low, int high);
    void ScaleAmp(int *amp, int samples, int ref, int curr);
    double CalcPhaseDiff(int *data, int samples, int phase, int *amp_arr, int *phase_arr);

    void SmoothAmp(int *data, int samples, int phase, int *amp, int *pherr, int index);
    void SmoothPhase(int *data, int samples, int phase, int *amp, int *pherr, int index);
    bool UpdateLinearAmp(int *data, int samples, int phase, int *amp, int *pherr);
    bool UpdatePhase(int *data, int samples, int phase, int *amp, int *pherr);
    int Update(int *data, int size);

    void CalcLowFreq();
    void CalcHighFreq();

    int FChanA[8128];
    int FChanB[8128];
    int FLowA[8128];
    int FLowB[8128];
    int FHighA[8128];
    int FHighB[8128];
    int FControlA[8128];
    int FControlB[8128];

    int FMaxRawAVal;
    int FMaxRawBVal;
    int FMaxRawAInd;
    int FMaxRawBInd;

    int FMaxLowAVal;
    int FMaxLowBVal;
    int FMaxLowAInd;
    int FMaxLowBInd;

    int FMaxHighAVal;
    int FMaxHighBVal;
    int FMaxHighAInd;
    int FMaxHighBInd;

    int FCurrAmp;
    int FCurrPhase;

    int FAmp;
    int FPhase;
    int FError;

    int FTempArr[601];
    int FTempAmp[601];
    int FTempPhase[601];
    int FIncr;
    double FPeriod;

    int FLowFreq;
    double FLowDiff;

    int FHighFreq;
    double FHighDiff;

    int FLowAPos;
    int FLowAAmpArr[301];
    int FLowAPhaseArr[301];

    int FLowBPos;
    int FLowBAmpArr[301];
    int FLowBPhaseArr[301];

    int FHighAPos;
    int FHighAAmpArr[301];
    int FHighAPhaseArr[301];

    int FHighBPos;
    int FHighBAmpArr[301];
    int FHighBPhaseArr[301];

    bool FHasLowFreq;
    bool FHasHighFreq;

    TIir lst1a;
    TIir lst2a;
    TIir lst3a;
    TIir lst4a;
    TIir lst1b;
    TIir lst2b;
    TIir lst3b;
    TIir lst4b;

    TIir hst1a;
    TIir hst2a;
    TIir hst3a;
    TIir hst4a;
    TIir hst1b;
    TIir hst2b;
    TIir hst3b;
    TIir hst4b;

    TIir cst1a;
    TIir cst2a;
    TIir cst3a;
    TIir cst4a;
    TIir cst1b;
    TIir cst2b;
    TIir cst3b;
    TIir cst4b;

    bool FUseA;

private:

};

#endif
