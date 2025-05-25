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
# input.h
# ADC input class
#
########################################################################*/

#ifndef _ADC_INPUT_H
#define _ADC_INPUT_H

#include "thread.h"
#include "sigdev.h"
#include "pulse.h"
#include "adccore.h"

class TAdcHandler;

class TAdcInput : public TThread
{
public:
    TAdcInput(int device, TAdcHandler *handler);
    virtual ~TAdcInput();

    void SetupDirection(double distance, double angle);

    void StartCount(int StartFreq, int Incr, int Limit, int Periods);
    void StartCountBoth(int StartFreq, int Incr, int Limit, int AltStartFreq, int AltIncr, int AltLimit, int Periods);
    void StartLow(int StartFreq, int Incr, int Limit, int Periods);
    void StartHigh(int StartFreq, int Incr, int Limit, int Periods);
    void StartBoth(int StartFreq, int Incr, int Limit, int AltStartFreq, int AltIncr, int AltLimit, int Periods);

protected:
    void StartUp(int StartFreq, int Incr, int Limit, int Periods);
    void StartUp(int StartFreq, int Incr, int Limit, int AltStartFreq, int AltIncr, int AltLimit, int Periods);
    virtual void Execute();

    TAdcHandler *FHandler;

    int FType;
    double FDistance;
    double FAngle;

    int FDevice;
    int FStartFreq;
    int FIncrFreq;
    int FAmpLimit;
    int FTimeArr[11];

    int FAltStartFreq;
    int FAltIncrFreq;
    int FAltAmpLimit;

private:

};

#endif
