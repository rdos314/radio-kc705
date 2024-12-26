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

class TAdcRawChan;
class TAdcAnaChan;

class TAdcRawNotify
{
friend class TAdcRawChan;
public:
    TAdcRawNotify(TAdcAnaChan *ana, int size);
    ~TAdcRawNotify();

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

class TAdcRawChan : public TThread
{
public:
    TAdcRawChan(TAdcAnaChan *ana, int chan, int freq, int periods, int size);
    virtual ~TAdcRawChan();

    void Run();

    int Freq;
    int Periods;

protected:
    virtual void Execute();

    void SetupRaw(int size);
    bool AddData(long long pos, struct TAdcData *data);

    short int FPrevPhase[2];

    TAdcRawNotify Notify1;
    TAdcRawNotify Notify2;

    TSignalDevice FSignal;

    int FChan;
    int FHandle;

    int FRawSize;
    int FRawMask;
    int FRawReadPos;
    int FRawWritePos;
    struct TAdcRawData *FRawData;
};

#endif
