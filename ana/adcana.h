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
#include "adcraw.h"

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

struct TAdcChanData
{
    int StartPos;
    int Amp;
};

class TAdcAnaChan;

class TAdcAnaNotify
{
public:
    TAdcAnaNotify(TAdcAnaChan *ana, int size);
    virtual ~TAdcAnaNotify();

    void Delay();
    int GetSize();
    bool AddData(int pos, int level);

protected:
    bool Add();

    TAdcAnaChan *FAna;

    int FSize;
    int FCount;
    int FStartPos;
    int FAmpSum;
};

class TAdcAnaChan
{
friend class TAdcRawThread;
friend class TAdcAnaNotify;
friend class TAdcAna;
public:
    TAdcAnaChan(int chan, int freq, int periods, int size);
    virtual ~TAdcAnaChan();

    bool AddData(long long pos, struct TAdcData *data);

    int Freq;
    int Periods;

protected:
    void SetupRaw(int size);

    void Run();
    struct TAdcChanData *Get();
    void Notify();

    short int FPrevPhase[2];

    TAdcAnaNotify Notify1;
    TAdcAnaNotify Notify2;

    TAdcRawThread *FAdc;
    int FHandle;

    int Pos;
    struct TAdcChanData Data[ANA_BUF_SIZE];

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
    virtual void Execute();

    int FSize;
    TAdcAnaChan *FChanArr[11];
};

#endif
