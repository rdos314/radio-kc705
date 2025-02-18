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
# adcproc.cpp
# ADC proc class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "str.h"
#include "adcproc.h"
#include "base.h"

/*##########################################################################
#
#   Name       : TAdcProc::TAdcProc
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcProc::TAdcProc()
 : FLogFile("c:/ana/log.txt", 0),
   FSection("Proc")
{
    int i;

    FReadIndex = 0;
    FWriteIndex = 0;

    for (i = 0; i < ANA_COUNT; i++)
        FDataArr[i] = (struct TAnaData *)malloc(sizeof(struct TAnaData));

    Start("Adc Proc", 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcProc::~TAdcProc
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcProc::~TAdcProc()
{
    int i;

    for (i = 0; i < ANA_COUNT; i++)
        free(FDataArr[i]);
}

/*##########################################################################
#
#   Name       : TAdcProc::Get
#
#   Purpose....: Get data entry
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
struct TAnaData *TAdcProc::Get()
{
    int next = (FWriteIndex + 1) % ANA_COUNT;

    if (next == FReadIndex)
        return 0;
    else
        return FDataArr[FWriteIndex];
}

/*##########################################################################
#
#   Name       : TAdcProc::Post
#
#   Purpose....: Post data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcProc::Post()
{
    int next = (FWriteIndex + 1) % ANA_COUNT;

    if (FReadIndex == FWriteIndex)
    {
        FWriteIndex = next;
        FSigDev.Signal();
    }
    else
        FWriteIndex = next;
}

/*##########################################################################
#
#   Name       : TAdcProc::HandleData
#
#   Purpose....: Handle data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcProc::HandleData(struct TAnaData *data)
{
    TString str;
    long long sec = data->Ns / 1000000000;
    int ns = (data->Ns % 1000000000);
    int us = ns / 1000;
    int i;
    struct TAnaEntry *e;

    str.printf("%lld.%06d (%d): ", sec, us, data->Duration / 1000);
    FLogFile.Write(str.GetData(), str.GetSize());

    str.printf("%d.%06d MHz ", data->Freq / 1000000, data->Freq % 1000000);
    FLogFile.Write(str.GetData(), str.GetSize());

    str.printf("%d/%d (%d)\r\n", data->Amp[0], data->Amp[1], data->LevelError);
    FLogFile.Write(str.GetData(), str.GetSize());

    e = data->EntryArr;

    for (i = 0; i < data->Count; i++)
    {
        str.printf("  %d: %d.%06d/%d.%06d MHz ", i, e->Freq[0] / 1000000, e->Freq[0] % 1000000, e->Freq[1] / 1000000, e->Freq[1] % 1000000);
        FLogFile.Write(str.GetData(), str.GetSize());

        str.printf("%d (%d) %d mm\r\n", e->Amp, e->AmpError, e->Distance);
        FLogFile.Write(str.GetData(), str.GetSize());

        e++;
    }
}

/*##########################################################################
#
#   Name       : TAdcProc::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcProc::Execute()
{
    struct TAnaData *data;

    RdosMoveToNewCore();

    for (;;)
    {
        if (FReadIndex == FWriteIndex)
            FSigDev.WaitForever();
        else
        {
            data = FDataArr[FReadIndex];
            HandleData(data);
            FReadIndex = (FReadIndex + 1) % ANA_COUNT;
        }
    }

}
