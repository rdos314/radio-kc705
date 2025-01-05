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
# adcrawm.h
# ADC raw merge class
#
########################################################################*/

#ifndef _ADCRM_H
#define _ADCRM_H

#include "thread.h"
#include "sigdev.h"
#include "adcraw.h"

class TAdcFilter;

class TAdcRawMerge : public TThread
{
public:
    TAdcRawMerge();
    virtual ~TAdcRawMerge();

    void SetPeriods(int periods);
    TAdcRawChan *Add(int chan, int freq);
    void StartUp();

protected:
    void AddFilter();
    void GetStart();
    void ProcessData();
    void Advance();

    virtual void Execute();

    int FFreqArr[11];
    int FPeriods;
    bool FStarted;

    long long FCurrTime;
    int FSizeArr[11];
    struct TAdcRaw FRaw[11];

    TAdcRawChan *FRawChanArr[11];

    int FFilterCount;
    int FCurrFilter;
    TAdcFilter *FFilterArr[16];
};

#endif
