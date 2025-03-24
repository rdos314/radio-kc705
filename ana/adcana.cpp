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
# adcana.cpp
# ADC ana class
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
#include "adcana.h"

/*##########################################################################
#
#   Name       : TAnaCompleted::TAnaCompleted
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaCompleted::TAnaCompleted(TAdcAna *ana)
{
    FAna = ana;
}

/*##########################################################################
#
#   Name       : TAnaCompleted::~TAnaCompleted
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaCompleted::~TAnaCompleted()
{
}

/*##########################################################################
#
#   Name       : TAnaCompleted::Completed
#
#   Purpose....: Completed
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAnaCompleted::Completed(TAdcCore *core)
{
    FAna->Completed(core);
}

/*##########################################################################
#
#   Name       : TAnaCompleted::Done
#
#   Purpose....: Done
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAnaCompleted::Done(TPulse *pulse)
{
}

/*##########################################################################
#
#   Name       : TAdcAna::TAdcAna
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAna::TAdcAna(int device)
  : FSection("Ana Sect")
{
    int i;

    FDevice = device;
    FFreeBitmap = 0;

    for (i = 0; i < 32; i++)
        FCoreArr[i] = 0;
}

/*##########################################################################
#
#   Name       : TAdcAna::~TAdcAna
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAna::~TAdcAna()
{
}

/*##########################################################################
#
#   Name       : TAdcAna::StartUp
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::StartUp(int StartFreq, int Incr, int Periods)
{
    int i;
    int freq;

    FStartFreq = StartFreq;
    FIncrFreq = Incr;

    for (i = 0; i < 11; i++)
    {
        freq = StartFreq + i * Incr;
        FTimeArr[i] = RdosConfigAdcChannel(FDevice, i, freq, Periods);
    }

    Start("Adc IRQ", 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcAna::Add
#
#   Purpose....: Add core
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Add(TAdcCore *core)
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
#   Name       : TAdcAna::Completed
#
#   Purpose....: Analysis completed
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Completed(TAdcCore *core)
{
    int index = core->GetIndex();
    int bit = 1 << index;

    FSection.Enter();
    FFreeBitmap &= ~bit;
    FSection.Leave();
}

/*##########################################################################
#
#   Name       : TAdcAna::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Execute()
{
    TPulse *pulse;
    struct TFilterData *data;
    int count = 0;

    TVideoGraphicDevice vbe(32, 1920, 1080);

//    TAnaChart *chart = new TAnaChart(&vbe);

//    TAnaPower *power = new TAnaPower("power.csv");
//    TAnaRelPower *relpower = new TAnaRelPower("rpower.csv");
//    TAnaSectPower *sectpower = new TAnaSectPower("spower.csv");
//    TAnaFreq *freq = new TAnaFreq("freq.csv");

    RdosMoveToNewCore();

    RdosStartAdcFreq(0);

    while (count < 200000)
    {
        data = (struct TFilterData *)RdosReadAdcFreq(FDevice);

        pulse = new TPulse(data, FStartFreq, FIncrFreq);
        pulse->Filter();

//        chart->Add(pulse);
//        RdosWaitMilli(4500);

//        power->Add(pulse);
//       relpower->Add(pulse);
//        freq->Add(pulse);
//        sectpower->Add(pulse);

        delete pulse;

        count++;
        if ((count % 10000) == 0)
            printf("%d\r\n", count);
    }

//    delete chart;
//    delete power;
//    delete relpower;
//    delete freq;
//    delete sectpower;

}

