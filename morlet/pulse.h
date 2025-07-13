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

#include "morlet.h"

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

class TPulse
{
public:
    TPulse(struct TFilterData *data, TMorlet *low_narrow, TMorlet *low_wide, TMorlet *high_wide , int low_narrow_limit, int low_wide_limit, int high_limit);
    virtual ~TPulse();

    void SetupDirection(double distance, double angle);

    int GetRawA(int index);
    int GetRawB(int index);

    int GetLowAmpA(int index);
    int GetLowAmpB(int index);
    int GetLowComp(int index);
    int GetLowAmp(int index);
    double GetLowPhase(int index);
    int GetLowNarrowAmp();
    int GetLowWideAmp();
    int GetLowFreq();
    double GetLowChanDiffNs();
    void ReportLowDirection(void *param);

    int GetHighAmpA(int index);
    int GetHighAmpB(int index);
    int GetHighComp(int index);
    int GetHighAmp(int index);
    double GetHighPhase(int index);
    int GetHighWideAmp();
    int GetHighFreq();
    double GetHighChanDiffNs();
    void ReportHighDirection(void *param);

    void (*NotifyLowDir)(void *param, TPulse *pulse, double angle);
    void (*NotifyHighDir)(void *param, TPulse *pulse, double angle);

    bool Analyze();

protected:
    bool FindLowPulse();
    bool CreateLowComposite();
    bool FindHighPulse();
    bool CreateHighComposite();

    void DoNotifyLowDir(void *param, double angle);
    void DoNotifyHighDir(void *param, double angle);

    TMorlet *FLowNarrow;
    TMorlet *FLowWide;
    TMorlet *FHighWide;
    int FLowNarrowLimit;
    int FLowWideLimit;
    int FHighLimit;

    double FDistance;
    double FAngle;

    int FChanA[8128];
    int FChanB[8128];

    int FLowStartA;
    int FLowStartB;
    int FLowLenA;
    int FLowLenB;
    int FLowFreq;
    double FLowChanDiffNs;
    double FLowNarrowAvg;
    double FLowWideAvg;
    int FLowStart;
    int FLowSize;
    int FLowAmpA[900];
    int FLowAmpB[900];
    double FLowPhaseA[900];
    double FLowPhaseB[900];
    int FLowComp[1300];
    int FLowAmp[900];
    double FLowPhase[900];

    int FHighStartA;
    int FHighStartB;
    int FHighLenA;
    int FHighLenB;
    int FHighFreq;
    double FHighChanDiffNs;
    double FHighWideAvg;
    int FHighStart;
    int FHighSize;
    int FHighAmpA[900];
    int FHighAmpB[900];
    double FHighPhaseA[900];
    double FHighPhaseB[900];
    int FHighComp[1300];
    int FHighAmp[900];
    double FHighPhase[900];

private:

};

#endif
