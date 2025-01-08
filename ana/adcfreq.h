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
# adcfreq.h
# ADC frequency determination class
#
########################################################################*/

#ifndef _ADCFREQ_H
#define _ADCFREQ_H

#include "thread.h"
#include "sigdev.h"
#include "rawbuf.h"
#include "adcana.h"

class TAdcFreq : public TThread
{
public:
    TAdcFreq(int freq[11], int periods);
    virtual ~TAdcFreq();

    struct TAdcMergeData *Get();
    void Post();

protected:
    double CalcNorm(double x, double u, double sd, double scale);

    void CalcPhase(struct TAdcMergeChan *data, int mean[2]);
    int CalcFreq(struct TAdcMergeData *entry);
    void CheckAmp(struct TAdcMergeData *entry, int freq);

    void HandleData(struct TAdcMergeData *entry);
    virtual void Execute();

    int FFreqArr[11];
    int FPeriods;
    bool FBusy;
    struct TAdcMergeData FCurr;

    TSignalDevice FWaitSignal;
};

#endif
