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

    double a[3];
    double b[3];

    double x[3];
    double y[3];
};

class TMorlet
{
public:
    TMorlet(double f, double fs, int periods);
    ~TMorlet();

    int GetSize();

    int Calc(int *base);
    double GetPhase();
    double GetPhaseDiff();

    void SetupFreq();
    double GetFreq();

protected:
    double FSampleFreq;
    double FCurrPhase;
    double FPhaseDiff;
    double FBasePhase;
    int FWraps;
    int FCount;
    int FSize;
    double FScale;
    int *FCosArr;
    int *FSinArr;
};

class TPulse
{
public:
    TPulse(int base, int incr, int limit);
    virtual ~TPulse();

    virtual void Filter() = 0;

    void SetupDirection(double distance, double angle);

    int GetPulseRaw(int index);
    int GetPulseAmp(int index);

    int GetRawPos();
    int GetFiltPos();

    int GetRaw(int index);
    int GetRelRaw(int index);
    int GetRelRawA(int index);
    int GetRelRawB(int index);

    bool IsValidRel(int index);

    int GetFilt(int index);
    int GetRelFilt(int index);
    int GetRelFiltA(int index);
    int GetRelFiltB(int index);

    double GetFiltSectA(int index);
    double GetFiltSectB(int index);
    double GetFftSectA(int index);
    double GetFftSectB(int index);

    int GetFreq();
    double GetChanDiffNs();
    void ReportDirection(void *param);
    int GetMaxFilt();

    virtual int GetAltPulseAmp(int index);

    virtual int GetAltFilt(int index);
    virtual int GetRelAltFilt(int index);
    virtual int GetRelAltFiltA(int index);
    virtual int GetRelAltFiltB(int index);

    virtual double GetAltFiltSectA(int index);
    virtual double GetAltFiltSectB(int index);
    virtual double GetAltFftSectA(int index);
    virtual double GetAltFftSectB(int index);

    virtual int GetAltFreq();
    virtual double GetAltChanDiffNs();
    virtual void ReportAltDirection(void *param);
    virtual int GetAltMaxFilt();

    int GetCalcAmpA(int index);
    int GetCalcAmpB(int index);
    double GetCalcPhaseA(int index);
    double GetCalcPhaseB(int index);

    void (*NotifyDir)(void *param, TPulse *pulse, double angle);
    void (*NotifyAltDir)(void *param, TPulse *pulse, double angle);

protected:
    bool FindPulse(double freq, int periods, int MinAmp);
    bool CreateComposite(double freq, int periods, int MinAmp);

    static double CalcPower(int *data, int samples);
    static double CalcPhase(int *data, int samples, int phase, int incr);
    static double CalcPhase(int *data, int samples, int freq);
    static double CalcAmp(int *data, int samples, int incr);
    static int CalcPeak(int *data, int samples, int incr);

    void DoNotifyDir(void *param, double angle);

    void InitFilter();
    void UpdateRawA(int index, int val);
    void UpdateRawB(int index, int val);
    void UpdateFiltA(int index, int val);
    void UpdateFiltB(int index, int val);

    int CalcCourseFreq(int *data, int samples, int freq);
    int CalcFineFreq(int *data, int size, int freq);

    void SetupIncr(int freq);
    int GetIncr(int freq);
    int GetPeriods(int freq, int samples);
    int GetSize(int freq, int periods);
    void CalcAmp(int *data, int samples, int size, int *amp, int *pharr);

    void SetupSmoothAmp(int *amp, int *buf, int samples, int diff, int size);
    void SetupSmoothPhase(int *phase, int *buf, int samples, int diff, int size);
    void SetupPhase(int *buf, int samples, int low, int high);
    void SetupLinear(int *buf, int samples, int low, int high);

    void SmoothAmp(int *data, int samples, int phase, int *amp, int *pherr, int index);
    void SmoothPhase(int *data, int samples, int phase, int *amp, int *pherr, int index);
    bool UpdateLinearAmp(int *data, int samples, int phase, int *amp, int *pherr);
    bool UpdatePhase(int *data, int samples, int phase, int *amp, int *pherr);
    int Update(int *data, int size);

    int SelectFreq(int *data, int samples);
    void CalcFreq();
    void CalcOpt();
    void CalcSect();
    void CalcPhaseDiff();

    double FDistance;
    double FAngle;

    int FFreqStart;
    int FFreqEnd;
    int FAmpLimit;

    int FChanA[8128];
    int FChanB[8128];
    int FFiltA[8128];
    int FFiltB[8128];

    double FFiltSectA[22];
    double FFiltSectB[22];
    double FFftSectA[22];
    double FFftSectB[22];

    int FPulseStartA;
    int FPulseStartB;
    int FPulseLenA;
    int FPulseLenB;
    double FSlowAvg;
    double FFastAvg;

    int FPulseStart;
    int FPulseSize;
    int FPulseAmp[900];
    double FPulsePhase[900];

    int FMaxRawVal;
    int FMaxRawInd;

    int FMaxFiltVal;
    int FMaxFiltInd;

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

    int FFreq;

    double FChanDiffNs;

    int FCalcAPos;
    int FCalcAAmpArr[301];
    int FCalcAPhaseArr[301];

    int FCalcBPos;
    int FCalcBAmpArr[301];
    int FCalcBPhaseArr[301];

    bool FUseA;

private:

};

class TPulseTest : public TPulse
{
public:
    TPulseTest(int *dataA, int *dataB, int freq);
    virtual ~TPulseTest();

    virtual void Filter();

protected:
};

class TPulseCount : public TPulse
{
public:
    TPulseCount(struct TFilterData *data, int base, int incr, int limit);
    virtual ~TPulseCount();

    virtual void Filter();

protected:
    TIir st1a;
    TIir st2a;
    TIir st3a;
    TIir st4a;
    TIir st1b;
    TIir st2b;
    TIir st3b;
    TIir st4b;
};

class TPulseLow : public TPulse
{
public:
    TPulseLow(struct TFilterData *data, int base, int incr, int limit);
    virtual ~TPulseLow();

    virtual void Filter();

protected:
    TIir st1a;
    TIir st2a;
    TIir st3a;
    TIir st4a;
    TIir st1b;
    TIir st2b;
    TIir st3b;
    TIir st4b;
};


class TPulseHigh : public TPulse
{
public:
    TPulseHigh(struct TFilterData *data, int base, int incr, int limit);
    virtual ~TPulseHigh();

    virtual void Filter();

protected:
    TIir st1a;
    TIir st2a;
    TIir st3a;
    TIir st4a;
    TIir st1b;
    TIir st2b;
    TIir st3b;
    TIir st4b;
};

class TPulseBoth : public TPulse
{
public:
    TPulseBoth(struct TFilterData *data, int lowbase, int lowincr, int lowlimit, int highbase, int highincr, int highlimit);
    virtual ~TPulseBoth();

    virtual void Filter();

protected:
    void DoNotifyAltDir(void *param, double angle);

    void InitAltFilter();
    void UpdateAltFiltA(int index, int val);
    void UpdateAltFiltB(int index, int val);

    int SelectAltFreq(int *data, int samples);
    void CalcAltFreq();
    void CalcAltSect();
    void CalcAltPhaseDiff();

    virtual int GetAltFilt(int index);
    virtual int GetRelAltFilt(int index);
    virtual int GetRelAltFiltA(int index);
    virtual int GetRelAltFiltB(int index);

    virtual double GetAltFiltSectA(int index);
    virtual double GetAltFiltSectB(int index);
    virtual double GetAltFftSectA(int index);
    virtual double GetAltFftSectB(int index);

    virtual int GetAltFreq();
    virtual double GetAltChanDiffNs();
    virtual void ReportAltDirection(void *param);
    virtual int GetAltMaxFilt();

    int FAltFreqStart;
    int FAltFreqEnd;
    int FAltAmpLimit;

    int FAltFiltA[8128];
    int FAltFiltB[8128];

    double FAltFiltSectA[22];
    double FAltFiltSectB[22];
    double FAltFftSectA[22];
    double FAltFftSectB[22];

    int FMaxAltFiltVal;
    int FMaxAltFiltInd;

    int FAltFreq;
    double FAltChanDiffNs;

    TIir st1a;
    TIir st2a;
    TIir st3a;
    TIir st4a;
    TIir st1b;
    TIir st2b;
    TIir st3b;
    TIir st4b;

    TIir ast1a;
    TIir ast2a;
    TIir ast3a;
    TIir ast4a;
    TIir ast1b;
    TIir ast2b;
    TIir ast3b;
    TIir ast4b;

};


class TPulseCountBoth : public TPulseBoth
{
public:
    TPulseCountBoth(struct TFilterData *data, int lowbase, int lowincr, int lowlimit, int highbase, int highincr, int highlimit);
    virtual ~TPulseCountBoth();

    virtual void Filter();

protected:
    void CalcAltPhaseDiff();
};

#endif
