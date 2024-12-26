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
# adcthr.cpp
# ADC thread class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "adcthr.h"
#include "adcana.h"

/*##########################################################################
#
#   Name       : TAdcNotifyData::TAdcNotifyData
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcNotifyData::TAdcNotifyData(int size)
{
    FSize = size;
    Amp = new int[size];
    Phase = new int[size];
    Diff = new int[size - 1];
}

/*##########################################################################
#
#   Name       : TAdcNotifyData::~TAdcNotifyData
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcNotifyData::~TAdcNotifyData()
{
    delete Amp;
    delete Phase;
    delete Diff;
}

/*##########################################################################
#
#   Name       : TAdcNotifyData::HandleAmp
#
#   Purpose....: Handle amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcNotifyData::HandleAmp(int *mean, int *var)
{
    int i;
    int sum;
    int val;
    int m;

    sum = 0;
    for (i = 0; i < FSize; i++)
        sum += Amp[i];

    m = sum / FSize;

    sum = 0;
    for (i = 0; i < FSize; i++)
    {
        val = Amp[i] - m;
        sum += val * val;
    }

    *mean = m;
    *var = sum / (FSize - 1);
}

/*##########################################################################
#
#   Name       : TAdcNotifyData::HandlePhase
#
#   Purpose....: Handle phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcNotifyData::HandlePhase(int *mean, int *var)
{
    int i;
    int sum;
    int count = FSize - 1;
    int val;
    int m;

    for (i = 0; i < count; i++)
    {
       val = Phase[i+1] - Phase[i];

       if (val < -32767)
           val += 0x10000;
       else if (val > 32767)
           val -= 0x10000;

       Diff[i] = val;
    }

    sum = 0;
    for (i = 0; i < count; i++)
        sum += Diff[i];

    m = sum / count;

    sum = 0;
    for (i = 0; i < count; i++)
    {
        val = Diff[i] - m;
        sum += val * val;
    }

    *mean = m;
    *var = sum / (count - 1);
}

/*##########################################################################
#
#   Name       : TAdcThread::TAdcThread
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcThread::TAdcThread(int chan)
{
    char str[40];

    FChan = chan;

    sprintf(str, "Ana %d", chan);
    Start(str, 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcThread::~TAdcThread
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcThread::~TAdcThread()
{
    while (IsRunning())
        RdosWaitMilli(25);
}

/*##########################################################################
#
#   Name       : TAdcThread::Run
#
#   Purpose....: Run
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcThread::Run(int handle, TAdcAnaChan *ana)
{
    FAna = ana;
    FHandle = handle;
    FSignal.Signal();
}

/*##########################################################################
#
#   Name       : TAdcThread::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcThread::Execute()
{
    bool ok;
    int i;
    long long pos;
    long long cpos;
    int incr;
    char *buf = (char *)RdosAllocateMem(0x1000);
    struct TAdcData *data;

    RdosMoveToNewCore();

    FSignal.WaitForever();

    FTimePos = RdosGetAdcChannelPos(FHandle);

    while (FInstalled)
    {
        pos = RdosReadAdcChannel(FHandle, buf);
        cpos = FTimePos;
        incr = (int)((pos - cpos) / 256);
        data = (struct TAdcData *)buf;

        for (i = 0; i < 256 && FInstalled; i++)
        {
            ok = FAna->AddData(cpos, data);

            if (!ok)
                FInstalled = false;

            data++;
            cpos += incr;
        }
        FTimePos = pos;
    }

    RdosFreeMem(buf);
}
