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
#include "adcthr.h"

#define ANA_BUF_SIZE 0x1000

// should be 16 bytes!

struct TAdcRawData
{
    long long time;
    short int Amp[2];
    short int Phase[2];
    short int Level;
    short int Diff;
};

class TAdcAnaChan;

class TAdcAnaNotify
{
public:
    TAdcAnaNotify(TAdcAnaChan *ana, int chan, int size);
    virtual ~TAdcAnaNotify();

    void Delay();
    int GetSize();
    bool AddData(long long time, struct TAdcData *data);

protected:
    virtual struct TAdcMeanData *Get();
    virtual void Notify();

    TAdcAnaChan *FAna;
    bool HandleMean();

    int FSize;
    int FCount;

    long long FTime;
    TAdcNotifyData FData1;
    TAdcNotifyData FData2;
};

class TAdcAnaChan
{
friend class TAdcThread;
friend class TAdcAnaNotify;
friend class TAdcAna;
public:
    TAdcAnaChan(int chan, int freq, int periods, int size);
    virtual ~TAdcAnaChan();

    bool AddData(long long pos, struct TAdcData *data);

    int Freq;
    int Periods;

protected:
    bool GetTime(long long time, struct TAdcMeanData *data);

    void SetupRaw(int size);

    void Run();
    struct TAdcMeanData *Get();
    void Notify();

    short int FPrevPhase[2];

    TAdcAnaNotify Notify1;
    TAdcAnaNotify Notify2;

    TAdcThread *FAdc;
    int FHandle;

    int Pos;
    struct TAdcMeanData Data[ANA_BUF_SIZE];

    int FRawSize;
    int FRawMask;
    int FRawReadPos;
    int FRawWritePos;
    struct TAdcRawData *FRawData;
};

class TAdcAna
{
public:
    TAdcAna(int size);
    virtual ~TAdcAna();

    void Add(int chan, int freq, int periods);
    void Run();

protected:
    long long GetStart();
    int CalcFreq(double Diff[11]);
    void AnaTime(long long time);

    virtual void Execute();

    int FSize;
    TAdcAnaChan *FChanArr[11];
};

#endif
