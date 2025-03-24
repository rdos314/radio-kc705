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
#include "pulse.h"
#include "adccore.h"
#include "videodev.h"
#include "chart.h"
#include "linxaxis.h"
#include "linyaxis.h"

class TAdcAna;

class TAnaBase
{
public:
    TAnaBase();
    virtual ~TAnaBase();

    virtual void Add(TPulse *pulse) = 0;

};

class TAnaCompleted : public TAdcNotify
{
public:
    TAnaCompleted(TAdcAna *ana);
    virtual ~TAnaCompleted();

    virtual void Completed(TAdcCore *core);
    virtual void Done(TPulse *pulse);

    TAdcAna *FAna;

};

class TAnaChart : public TAnaBase
{
public:
    TAnaChart(TGraphicDevice *vbe);
    virtual ~TAnaChart();

    virtual void Add(TPulse *pulse);

protected:
    TFont FAxisFont;
    TChart *FChart;
    TLinXAxis *FXAxis;
    TLinYAxis *FYAxis;
};

class TAnaPower : public TAnaBase
{
public:
    TAnaPower(const char *filename);
    virtual ~TAnaPower();

    virtual void Add(TPulse *pulse);

protected:
    TFile FFile;
    int FCount;
    long long FLowSum[8000];
    long long FHighSum[8000];
};

class TAnaRelPower : public TAnaBase
{
public:
    TAnaRelPower(const char *filename);
    virtual ~TAnaRelPower();

    virtual void Add(TPulse *pulse);

protected:
    TFile FFile;
    int FCount;
    long long FLowRelSum[3001];
    long long FHighRelSum[3001];
};


class TAnaSectPower : public TAnaBase
{
public:
    TAnaSectPower(const char *filename);
    virtual ~TAnaSectPower();

    virtual void Add(TPulse *pulse);

protected:
    TFile FFile;
};

class TAnaFreq : public TAnaBase
{
public:
    TAnaFreq(const char *filename);
    virtual ~TAnaFreq();

    virtual void Add(TPulse *pulse);

protected:
    TFile FFile;
};

class TAdcAna : public TThread
{
friend class TAnaCompleted;
public:
    TAdcAna(int device);
    virtual ~TAdcAna();

    void StartUp(int Start, int Incr, int Periods);
    void Add(TAdcCore *core);

protected:
    void Completed(TAdcCore *core);
    virtual void Execute();

    TSection FSection;
    int FFreeBitmap;

    TAdcCore *FCoreArr[32];

    int FDevice;
    int FStartFreq;
    int FIncrFreq;
    int FTimeArr[11];

private:

};

#endif
