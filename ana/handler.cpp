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
#   Name       : TAdcHandler::TAdcHandler
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcHandler::TAdcHandler(int device, int cores)
  : FSection("Ana Handler Sect")
{
    int i;
    TAdcCore *core;

    FDevice = device;
    FFreeBitmap = 0;

    for (i = 0; i < cores; i++)
    {
        core = new TAdcCore(device, i);
        Add(core);
    }

    for (i = cores; i < 32; i++)
        FCoreArr[i] = 0;

//    FVbe(32, 1920, 1080)

//    TAnaChart *chart = new TAnaChart(&vbe);

//    TAnaPower *power = new TAnaPower("power.csv");
//    TAnaRelPower *relpower = new TAnaRelPower("rpower.csv");
//    TAnaSectPower *sectpower = new TAnaSectPower("spower.csv");
//    TAnaFreq *freq = new TAnaFreq("freq.csv");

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
    int i;

    for (i = 0; i < 32; i++)
        if (FCoreArr[i])
            delete FCoreArr[i];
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

    FSection.Enter();
    FFreeBitmap |= 1 << index;
    FSection.Leave();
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
void TAdcHandler::Notify(TAdcCore *core, TPulse *pulse)
{
    int index = core->GetIndex();
    int bit = 1 << index;

//        power->Add(pulse);
//       relpower->Add(pulse);
//        freq->Add(pulse);
//        sectpower->Add(pulse);

    delete pulse;

    FSection.Enter();
    FFreeBitmap &= ~bit;
    FSection.Leave();
}

