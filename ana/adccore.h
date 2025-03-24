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
# adccore.h
# ADC core class
#
########################################################################*/

#ifndef _ADCCORE_H
#define _ADCCORE_H

#include "thread.h"
#include "sigdev.h"
#include "pulse.h"

class TAdcCore;

class TAdcNotify
{
public:
    TAdcNotify();
    virtual ~TAdcNotify();

    virtual void Completed(TAdcCore *core) = 0;
    virtual void Done(TPulse *pulse) = 0;

};

class TAdcCore : public TThread
{
public:
    TAdcCore(int device, int index);
    virtual ~TAdcCore();

    int GetIndex();

    void StartUp();
    void Add(TAdcNotify *notify);
    void Add(TPulse *pulse);

protected:
    virtual void Execute();

    int FDevice;
    int FIndex;

    TPulse *FPulse;

    int FNotifyCount;
    TAdcNotify *FNotifyArr[4];

    TSignalDevice FSignal;

private:

};

#endif
