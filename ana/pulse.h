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
    TPulse(struct TFilterData *data);
    virtual ~TPulse();

    void Filter();

    int GetRaw(int index);
    int GetRelRaw(int index);

    bool IsValidRel(int index);

    int GetLow(int index);
    int GetRelLow(int index);

    int GetHigh(int index);
    int GetRelHigh(int index);

    int GetControl(int index);
    int GetRelControl(int index);

protected:
    void Calc18();
    void Calc17();
    void Calc16();
    void Calc15();
    void CalcLowFreq();

    int FChanA[8128];
    int FChanB[8128];
    int FLowA[8128];
    int FLowB[8128];
    int FHighA[8128];
    int FHighB[8128];
    int FControlA[8128];
    int FControlB[8128];

    double FPower18[601];   // 41.6667 MHz
    double FPhase18[601];

    double FPower17[601];   // 44.1176 MHz
    double FPhase17[601];

    double FPower16[601];   // 46.875 MHz
    double FPhase16[601];

    double FPower15[601];   // 50 MHz
    double FPhase15[601];

    int FMaxLowAVal;
    int FMaxLowBVal;
    int FMaxLowAInd;
    int FMaxLowBInd;

    int FMaxHighAVal;
    int FMaxHighBVal;
    int FMaxHighAInd;
    int FMaxHighBInd;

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
