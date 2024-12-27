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

#define AVG_COUNT       16

struct TAdcAnaEntry
{
    short int Amp[2];
    short int Phase[2];
    short int Level;
    short int Diff;
};

struct TAdcChanAnaEntry
{
    int Count;
    struct TAdcAnaEntry Data[2 * AVG_COUNT];
};

struct TAdcAnaData
{
    long long time;
    struct TAdcChanAnaEntry Chan[11];
};


class TAdcAna : public TThread
{
public:
    TAdcAna(int size);
    virtual ~TAdcAna();

    void StartUp(int Start, int Incr);

protected:
    void Add(int chan, int freq, int periods);
    void WaitForStart();
    void CalcChanAreas();
    void AdvanceChanAreas();

    virtual void Execute();

    long long FCurrTime;
    int FSizeArr[11];

    int FSize;
    TAdcRawChan *FRawChanArr[11];
};

#endif
