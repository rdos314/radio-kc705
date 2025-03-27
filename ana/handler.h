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
# handler.h
# ADC handler class
#
########################################################################*/

#ifndef _ADC_HANDLER_H
#define _ADC_HANDLER_H

#include "thread.h"
#include "sigdev.h"
#include "pulse.h"
#include "adccore.h"
#include "anabase.h"

#define ANA_QUEUE_SIZE  128

class TAdcHandler
{
public:
    TAdcHandler(int device);
    virtual ~TAdcHandler();

    void StartUp(int cores);
    bool Notify(TPulse *pulse);
    void Notify(TAdcCore *core, TPulse *pulse);
    void Add(TAnaBase *ana);

    void InputThread();
    void OutputThread();

protected:
    void Add(TAdcCore *core);
    void Abort();

    int FAnaCount;
    TAnaBase *FAnaArr[16];

    int FFreeBitmap;

    TAdcCore *FCoreArr[32];
    int FDevice;

    bool FActive;

    TSignalDevice FInSignal;
    TSection FInSection;

    TPulse *FInQueue[ANA_QUEUE_SIZE];
    int FInReadIndex;
    int FInWriteIndex;

    TSignalDevice FOutSignal;
    TSection FOutSection;

    TPulse *FOutQueue[ANA_QUEUE_SIZE];
    int FOutReadIndex;
    int FOutWriteIndex;

private:

};

#endif
