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
# adcraw.cpp
# ADC raw thread class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "adcraw.h"
#include "adcana.h"

/*##########################################################################
#
#   Name       : TAdcRawThread::TAdcRawThread
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRawThread::TAdcRawThread(int chan)
{
    char str[40];

    FChan = chan;

    sprintf(str, "Ana %d", chan);
    Start(str, 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcRawThread::~TAdcRawThread
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcRawThread::~TAdcRawThread()
{
    while (IsRunning())
        RdosWaitMilli(25);
}

/*##########################################################################
#
#   Name       : TAdcRawThread::Run
#
#   Purpose....: Run
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawThread::Run(int handle, TAdcAnaChan *ana)
{
    FAna = ana;
    FHandle = handle;
    FSignal.Signal();
}

/*##########################################################################
#
#   Name       : TAdcRawThread::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcRawThread::Execute()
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
