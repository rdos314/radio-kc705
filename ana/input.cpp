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
    FType = 0;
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
#   Name       : TAdcInput::StartCount
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcInput::StartCount(int StartFreq, int Incr, int Limit, int Periods)
{
    FType = TYPE_COUNT;
    StartUp(StartFreq, Incr, Limit, Periods);
}

/*##########################################################################
#
#   Name       : TAdcInput::StartCountBoth
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcInput::StartCountBoth(int StartFreq, int Incr, int Limit, int AltStartFreq, int AltIncr, int AltLimit, int Periods)
{
    FType = TYPE_COUNT_BOTH;
    StartUp(StartFreq, Incr, Limit, AltStartFreq, AltIncr, AltLimit, Periods);
}

/*##########################################################################
#
#   Name       : TAdcInput::StartLow
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcInput::StartLow(int StartFreq, int Incr, int Limit, int Periods)
{
    FType = TYPE_LOW;
    StartUp(StartFreq, Incr, Limit, Periods);
}

/*##########################################################################
#
#   Name       : TAdcInput::StartHigh
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcInput::StartHigh(int StartFreq, int Incr, int Limit, int Periods)
{
    FType = TYPE_HIGH;
    StartUp(StartFreq, Incr, Limit, Periods);
}

/*##########################################################################
#
#   Name       : TAdcInput::StartBoth
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcInput::StartBoth(int StartFreq, int Incr, int Limit, int AltStartFreq, int AltIncr, int AltLimit, int Periods)
{
    FType = TYPE_BOTH;
    StartUp(StartFreq, Incr, Limit, AltStartFreq, AltIncr, AltLimit, Periods);
}

/*##########################################################################
#
#   Name       : TAdcInput::StartUp
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcInput::StartUp(int StartFreq, int Incr, int Limit, int Periods)
{
    int i;
    int freq;

    FStartFreq = StartFreq;
    FIncrFreq = Incr;
    FAmpLimit = Limit;

    FAltStartFreq = 0;
    FAltIncrFreq = 0;
    FAltAmpLimit = 0;

    for (i = 0; i < 11; i++)
    {
        freq = StartFreq + i * Incr;
        FTimeArr[i] = RdosConfigAdcChannel(FDevice, i, freq, Periods);
    }

    Start("Adc Input", 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcInput::StartUp
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcInput::StartUp(int StartFreq, int Incr, int Limit, int AltStartFreq, int AltIncr, int AltLimit, int Periods)
{
    int i;
    int freq;

    FStartFreq = StartFreq;
    FIncrFreq = Incr;
    FAmpLimit = Limit;

    FAltStartFreq = AltStartFreq;
    FAltIncrFreq = AltIncr;
    FAltAmpLimit = AltLimit;

    for (i = 0; i < 11; i++)
    {
        freq = StartFreq + i * Incr;
        FTimeArr[i] = RdosConfigAdcChannel(FDevice, i, freq, Periods);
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
        pulse = 0;

        switch (FType)
        {
            case TYPE_COUNT:
                pulse = new TPulseCount(data, FStartFreq, FIncrFreq, FAmpLimit);
                break;

            case TYPE_BOTH:
            case TYPE_COUNT_BOTH:
                pulse = new TPulseCountBoth(data, FStartFreq, FIncrFreq, FAmpLimit, FAltStartFreq, FAltIncrFreq, FAltAmpLimit);
                break;

            case TYPE_LOW:
                pulse = new TPulseLow(data, FStartFreq, FIncrFreq, FAmpLimit);
                break;

            case TYPE_HIGH:
                pulse = new TPulseHigh(data, FStartFreq, FIncrFreq, FAmpLimit);
                break;

//            case TYPE_BOTH:
//                pulse = new TPulseBoth(data, FStartFreq, FIncrFreq, FAmpLimit, FAltStartFreq, FAltIncrFreq, FAltAmpLimit);
                break;
        }

        if (pulse)
        {
            pulse->SetupDirection(FDistance, FAngle);
            done = !FHandler->Notify(pulse);
        }

//        count++;
//        if ((count % 10000) == 0)
//            printf("%d\r\n", count);
    }
}
