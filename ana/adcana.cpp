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
#include "adcana.h"

/*##########################################################################
#
#   Name       : TAdcAnaNotify::TAdcAnaNotify
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAnaNotify::TAdcAnaNotify(TAdcAnaChan *ana, int chan, int size)
 : TAdcNotify(chan, size)
{
    FAna = ana;
}

/*##########################################################################
#
#   Name       : TAdcAnaNotify::~TAdcAnaNotify
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAnaNotify::~TAdcAnaNotify()
{
}

/*##########################################################################
#
#   Name       : TAdcAnaNotify::Get
#
#   Purpose....: Get entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
struct TAdcMeanData *TAdcAnaNotify::Get()
{
    return FAna->Get();
}

/*##########################################################################
#
#   Name       : TAdcAnaNotify::Notify
#
#   Purpose....: Notify entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAnaNotify::Notify()
{
    FAna->Notify();
}

/*##########################################################################
#
#   Name       : TAdcAnaChan::TAdcAnaChan
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAnaChan::TAdcAnaChan(int chan, int freq, int periods, int size)
 : Notify1(this, chan, size),
   Notify2(this, chan, size)
{
    Notify2.Delay();
    Pos = 0;
    Freq = freq;
    FAdc = new TAdcThread(chan);
    FHandle = RdosOpenAdcChannel(chan, freq, periods);
}

/*##########################################################################
#
#   Name       : TAdcAnaChan::~TAdcAnaChan
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAnaChan::~TAdcAnaChan()
{
    RdosCloseAdcChannel(FHandle);
}

/*##########################################################################
#
#   Name       : TAdcAnaChan::Run
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAnaChan::Run()
{
    FAdc->Run(FHandle, &Notify1, &Notify2);
}

/*##########################################################################
#
#   Name       : TAdcAnaChan::Get
#
#   Purpose....: Get entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
struct TAdcMeanData *TAdcAnaChan::Get()
{
    if (Pos < 0x1000)
        return Data + Pos;
    else
        return 0;
}

/*##########################################################################
#
#   Name       : TAdcAnaChan::Notify
#
#   Purpose....: Notify entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAnaChan::Notify()
{
    Pos++;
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
TAdcAna::TAdcAna(int size)
{
    int i;

    FSize = size;

    for (i = 0; i < 11; i++)
        FChanArr[i] = 0;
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
    int i;

    for (i = 0; i < 11; i++)
        if (FChanArr[i])
            delete FChanArr[i];
}

/*##########################################################################
#
#   Name       : TAdcAna::Add
#
#   Purpose....: Add channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Add(int chan, int freq, int periods)
{
    FChanArr[chan] = new TAdcAnaChan(chan, freq, periods, FSize);
}

/*##########################################################################
#
#   Name       : TAdcAna::Run
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Run()
{
    int i;
    TAdcAnaChan *chan;

    for (i = 0; i < 11; i++)
    {
        chan = FChanArr[i];
        if (chan)
            chan->Run();
    }

    Start("Ana", 0x4000);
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

    RdosMoveToNewCore();

    while (FInstalled)
    {
        RdosWaitMilli(50);
    }
}
