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
# adcthr.h
# ADC thread class
#
########################################################################*/

#ifndef _ADCTHR_H
#define _ADCTHR_H

#include "thread.h"
#include "sigdev.h"

struct TPolar
{
    short int SinVal;
    short int CosVal;
};

struct TAdcData
{
    short int Amp[2];
    short int Phase[2];
    struct TPolar Polar[2];
};

struct TAdcMeanData
{
    long long time;
    int AmpMean[2];
    int AmpVar[2];
    int DiffMean[2];
    int DiffVar[2];
};

class TAdcNotifyData
{
public:
    TAdcNotifyData(int size);
    virtual ~TAdcNotifyData();

    void HandleAmp(int *mean, int *var);
    void HandlePhase(int *mean, int *var);

    int *Amp;
    int *Phase;
    int *Diff;

protected:
    int FSize;
};

class TAdcNotify
{
public:
    TAdcNotify(int chan, int size);
    virtual ~TAdcNotify();

    void Delay();
    int GetSize();
    bool AddData(long long time, struct TAdcData *data);

    virtual struct TAdcMeanData *Get() = 0;
    virtual void Notify() = 0;

protected:
    bool HandleMean();

    int FSize;
    int FCount;

    long long FTime;
    TAdcNotifyData FData1;
    TAdcNotifyData FData2;
};

class TAdcThread : public TThread
{
public:
    TAdcThread(int chan);
    ~TAdcThread();

    void Run(int handle, TAdcNotify *notify1, TAdcNotify *notify2);

protected:
    virtual void Execute();

    int FChan;
    int FHandle;
    int FWait;

    long long FTimePos;

    TAdcNotify *FNotify[2];

    TSignalDevice FSignal;
};

#endif
