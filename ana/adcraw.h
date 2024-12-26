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

#define ANA_BUF_SIZE 0x1000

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

struct TAdcRawData
{
    long long time;
    short int Amp[2];
    short int Phase[2];
    short int Level;
    short int Diff;
};

struct TAdcRawChanData
{
    int StartPos;
    int Amp;
};

class TAdcRawChan;

class TAdcRawNotify
{
friend class TAdcRawChan;
public:
    TAdcRawNotify(TAdcRawChan *ana, int size);
    ~TAdcRawNotify();

    void Delay();
    int GetSize();
    bool AddData(int pos, int level);

protected:
    bool Add();

    TAdcRawChan *FAna;

    int FSize;
    int FCount;
    int FStartPos;
    int FAmpSum;
};

class TAdcRawChan
{
friend class TAdcRawThread;
friend class TAdcRawNotify;
public:
    TAdcRawChan(int chan, int freq, int periods, int size);
    virtual ~TAdcRawChan();

    bool AddData(long long pos, struct TAdcData *data);
    void Run();

    int Freq;
    int Periods;

protected:
    void SetupRaw(int size);

    struct TAdcRawChanData *Get();
    void Notify();

    short int FPrevPhase[2];

    TAdcRawNotify Notify1;
    TAdcRawNotify Notify2;

    TAdcRawThread *FAdc;
    int FHandle;

    int Pos;
    struct TAdcRawChanData Data[ANA_BUF_SIZE];

    int FRawSize;
    int FRawMask;
    int FRawReadPos;
    int FRawWritePos;
    struct TAdcRawData *FRawData;
};

class TAdcRawThread : public TThread
{
public:
    TAdcRawThread(int chan);
    ~TAdcRawThread();

    void Run(int handle, TAdcRawChan *ana);

protected:
    virtual void Execute();

    int FChan;
    int FHandle;

    long long FTimePos;

    TAdcRawChan *FAna;

    TSignalDevice FSignal;
};

#endif
