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
# adccore.cpp
# ADC core class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "str.h"
#include "adccore.h"
#include "pulse.h"
#include "handler.h"

/*##########################################################################
#
#   Name       : TAdcCore::TAdcCore
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcCore::TAdcCore(int device, int index, TAdcHandler *handler)
{
    FDevice = device;
    FIndex = index;
    FHandler = handler;
    FPulse = 0;
    FActive = false;
}

/*##########################################################################
#
#   Name       : TAdcCore::~TAdcCore
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcCore::~TAdcCore()
{
}

/*##########################################################################
#
#   Name       : TAdcCore::StartUp
#
#   Purpose....: Start up
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcCore::StartUp()
{
    char str[40];

    sprintf(str, "ADC Core %d.%d", FDevice, FIndex);

    FActive = true;

    Start(str, 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcCore::GetIndex
#
#   Purpose....: Get index
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TAdcCore::GetIndex()
{
    return FIndex;
}

/*##########################################################################
#
#   Name       : TAdcCore::Add
#
#   Purpose....: Add pulse
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcCore::Add(TPulse *pulse)
{
    FPulse = pulse;
    FSignal.Signal();
}

/*##########################################################################
#
#   Name       : TAdcCore::Stop
#
#   Purpose....: Stop
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcCore::Stop()
{
    FActive = false;
    FSignal.Signal();
}

/*##########################################################################
#
#   Name       : TAdcCore::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcCore::Execute()
{
    int i;
    TPulse *pulse;

    RdosMoveToNewCore();

    while (FActive)
    {
        if (FPulse)
        {
            pulse = FPulse;
            FPulse = 0;
            pulse->Filter();
            FHandler->Notify(this, pulse);
        }
        else
            FSignal.WaitForever();
    }
}
