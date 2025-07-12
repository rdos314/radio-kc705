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
# input.cpp
# ADC input class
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
#include "input.h"
#include "handler.h"

#define TYPE_COUNT      1
#define TYPE_LOW        2
#define TYPE_HIGH       3
#define TYPE_BOTH       4
#define TYPE_COUNT_BOTH 5

/*##########################################################################
#
#   Name       : TAdcInput::TAdcInput
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcInput::TAdcInput(int device, TAdcHandler *handler)
{
    FDevice = device;
    FHandler = handler;
    FDistance = 1.0;
    FAngle = 0.0;
}

/*##########################################################################
#
#   Name       : TAdcInput::~TAdcInput
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcInput::~TAdcInput()
{
}

/*##########################################################################
#
#   Name       : TAdcInput::SetupDirection
#
#   Purpose....: Setup direction
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcInput::SetupDirection(double distance, double angle)
{
    FDistance = distance;
    FAngle = angle;
}

/*##########################################################################
#
#   Name       : TAdcInput::StartUp
#
#   Purpose....: Start up
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcInput::StartUp(double LowFreq, int LowNarrowPeriods, int LowWidePeriods, int LowNarrowLimit, int LowWideLimit, double HighFreq, int HighWidePeriods, int HighLimit)
{
    int i;
    int freq;

    FLowNarrow = new TMorlet(LowFreq, 750.0, LowNarrowPeriods);
    FLowWide = new TMorlet(LowFreq, 750.0, LowWidePeriods);
    FHighWide = new TMorlet(HighFreq, 750.0, HighWidePeriods);

    FLowNarrowAmpLimit = LowNarrowLimit;
    FLowWideAmpLimit = LowWideLimit;
    FHighAmpLimit = HighLimit;

    for (i = 0; i < 11; i++)
    {
        freq = 40000000 + i * 1000000;
        RdosConfigAdcChannel(FDevice, i, freq, 20);
    }

    Start("Adc Input", 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcInput::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcInput::Execute()
{
    TPulse *pulse;
    struct TFilterData *data;
    bool done = false;

    RdosMoveToNewCore();

    RdosStartAdcFreq(0);

    while (!done)
    {
        data = (struct TFilterData *)RdosReadAdcFreq(FDevice);
        pulse = new TPulse(data, FLowNarrow, FLowWide, FHighWide, FLowNarrowAmpLimit, FLowWideAmpLimit, FHighAmpLimit);
        pulse->SetupDirection(FDistance, FAngle);
        done = !FHandler->Notify(pulse);

//        count++;
//        if ((count % 10000) == 0)
//            printf("%d\r\n", count);
    }
}
