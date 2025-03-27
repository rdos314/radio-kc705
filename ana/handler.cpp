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
# handler.cpp
# ADC handler class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "str.h"
#include "pulse.h"
#include "handler.h"

/*##########################################################################
#
#   Name       : InputThread
#
#   Purpose....: Startup for input thread
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
static void InputThread(void *ptr)
{
    ((TAdcHandler *)ptr)->InputThread();
}

/*##########################################################################
#
#   Name       : OutputThread
#
#   Purpose....: Startup for output thread
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
static void OutputThread(void *ptr)
{
    ((TAdcHandler *)ptr)->OutputThread();
}

/*##########################################################################
#
#   Name       : TAdcHandler::TAdcHandler
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcHandler::TAdcHandler(int device)
  : FInSection("Handler.In"),
    FOutSection("Handler.Out")
{
    int i;

    FDevice = device;
    FFreeBitmap = 0;

    FInReadIndex = 0;
    FInWriteIndex = 0;

    FOutReadIndex = 0;
    FOutWriteIndex = 0;

    for (i = 0; i < 32; i++)
        FCoreArr[i] = 0;

    for (i = 0; i < 5; i++)
        FAnaArr[i] = 0;

    FActive = false;
}

/*##########################################################################
#
#   Name       : TAdcHandler::~TAdcHandler
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcHandler::~TAdcHandler()
{
    Abort();
}

/*##########################################################################
#
#   Name       : TAdcHandler::StartUp
#
#   Purpose....: Start cores
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcHandler::StartUp(int cores)
{
    int i;
    TAdcCore *core;

    for (i = 0; i < cores; i++)
    {
        core = new TAdcCore(FDevice, i, this);
        Add(core);
    }

    FActive = true;

    RdosCreateThread(::InputThread, "ADC Input", this, 0x40000);
    RdosCreateThread(::OutputThread, "ADC Output", this, 0x40000);
}

/*##########################################################################
#
#   Name       : TAdcHandler::Add
#
#   Purpose....: Add analyser
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcHandler::Add(TAnaBase *ana)
{
    int i;

    for (i = 0; i < 5; i++)
    {
        if (!FAnaArr[i])
        {
            FAnaArr[i] = ana;
            break;
        }
    }
}

/*##########################################################################
#
#   Name       : TAdcHandler::Add
#
#   Purpose....: Add core
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcHandler::Add(TAdcCore *core)
{
    int index = core->GetIndex();

    FCoreArr[index] = core;
    core->StartUp();

    FInSection.Enter();
    FFreeBitmap |= 1 << index;
    FInSection.Leave();
}

/*##########################################################################
#
#   Name       : TAdcHandler::Abort
#
#   Purpose....: Stop analyser & core threads
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcHandler::Abort()
{
    int i;
    TAdcCore *core;

    if (FActive)
    {
        for (i = 0; i < 32; i++)
        {
            core = FCoreArr[i];
            if (core)
                core->Stop();
        }

        RdosWaitMilli(100);

        for (i = 0; i < 32; i++)
        {
            core = FCoreArr[i];
            if (core)
                delete core;
            FCoreArr[i] = 0;
        }
    }

    FActive = false;
}

/*##########################################################################
#
#   Name       : TAdcHandler::Notify
#
#   Purpose....: Notify new analysis
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAdcHandler::Notify(TPulse *pulse)
{
    bool ok;
    int NextIndex;
    bool notify = false;
    bool use;
    TAnaBase *ana;
    int i;
    int count;

    if (FActive)
    {
        FInSection.Enter();

        count = 0;
        use = false;

        for (i = 0; i < 5; i++)
        {
            ana = FAnaArr[i];
            if (ana)
            {
                count++;
                use |= ana->Check(pulse);
            }
        }

        if (count)
        {
            if (use)
            {
                NextIndex = (FInWriteIndex + 1) % ANA_QUEUE_SIZE;

                if (NextIndex == FInReadIndex)
                    delete pulse;
                else
                {
                    FInQueue[FInWriteIndex] = pulse;
                    FInWriteIndex = NextIndex;
                }
            }
            else
                delete pulse;

            ok = true;
        }
        else
        {
            delete pulse;
            ok = false;
        }

        FInSection.Leave();
    }
    else
    {
        delete pulse;
        ok = false;
    }

    if (!ok && FActive)
        Abort();

    FInSignal.Signal();

    return ok;
}

/*##########################################################################
#
#   Name       : TAdcHandler::Notify
#
#   Purpose....: Notify completed analysis
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcHandler::Notify(TAdcCore *core, TPulse *pulse)
{
    int index = core->GetIndex();
    int bit = 1 << index;
    bool done = false;
    int NextIndex;

    if (FActive)
    {
        while (!done)
        {
            FOutSection.Enter();

            NextIndex = (FOutWriteIndex + 1) % ANA_QUEUE_SIZE;

            if (NextIndex != FOutReadIndex)
            {
                FOutQueue[FOutWriteIndex] = pulse;
                FOutWriteIndex = NextIndex;
                done = true;
            }

            FOutSection.Leave();

            if (!done)
                RdosWaitMilli(10);
        }
    }
    else
        delete pulse;

    FOutSignal.Signal();

    FInSection.Enter();
    FFreeBitmap |= bit;
    FInSection.Leave();
}

/*##########################################################################
#
#   Name       : TAdcHandler::InputThread
#
#   Purpose....: Input thread
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcHandler::InputThread()
{
    TAdcCore *core;
    TPulse *pulse;
    int i;
    int mask;

    while (FActive)
    {
        if (FInReadIndex == FInWriteIndex || FFreeBitmap == 0)
            FInSignal.WaitForever();
        else
        {
            FInSection.Enter();

            pulse = FInQueue[FInReadIndex];
            FInReadIndex = (FInReadIndex + 1) % ANA_QUEUE_SIZE;

            mask = 1;
            for (i = 0; i < 32; i++)
            {
                if (mask & FFreeBitmap)
                {
                    FFreeBitmap &= ~mask;
                    core = FCoreArr[i];
                    core->Add(pulse);
                    break;
                }
                else
                    mask = mask << 1;
            }

            FInSection.Leave();
        }
    }
}

/*##########################################################################
#
#   Name       : TAdcHandler::OutputThread
#
#   Purpose....: Output thread
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcHandler::OutputThread()
{
    int i;
    int count;
    TPulse *pulse;
    TAnaBase *ana;

    while (FActive)
    {
        if (FOutReadIndex == FOutWriteIndex)
            FOutSignal.WaitForever();
        else
        {
            FOutSection.Enter();

            pulse = FOutQueue[FOutReadIndex];
            FOutReadIndex = (FOutReadIndex + 1) % ANA_QUEUE_SIZE;

            FOutSection.Leave();

            count = 0;

            for (i = 0; i < 5; i++)
            {
                ana = FAnaArr[i];

                if (ana)
                {
                    count++;

                    if (!ana->Add(pulse))
                    {
                        count--;
                        FAnaArr[i] = 0;
                        delete ana;
                    }
                }
            }

            delete pulse;

            if (!count)
                break;
        }
    }

    FActive = false;

    while (FOutReadIndex != FOutWriteIndex)
    {
        FOutSection.Enter();

        pulse = FOutQueue[FOutReadIndex];
        delete pulse;

        FOutReadIndex = (FOutReadIndex + 1) % ANA_QUEUE_SIZE;

        FOutSection.Leave();
    }
}
