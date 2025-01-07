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
# adcrm.cpp
# ADC raw merge class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "rawbase.h"


#define BUF_SIZE 0x100000
#define BUF_MASK 0x0FFFFF

struct TAdcRaw
{
    int ReadPos;
    int WritePos;
    struct TAdcRawData *Data;
    short int PrevPhase[2];
};

struct TAdcRawData
{
    long long time;
    short int Amp[2];
    short int Phase[2];
    short int Level;
    short int Diff;
};

static struct TAdcRaw Raw[11];

/*##########################################################################
#
#   Name       : InitBuf
#
#   Purpose....: InitBuf
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void InitBuf()
{
    int i;
    struct TAdcRaw *raw = Raw;

    for (i = 0; i < 11; i++)
    {
       raw->ReadPos = 0;
       raw->WritePos = 0;
       raw->Data = (struct TAdcRawData *)RdosAllocateCircularBuffer(BUF_SIZE * sizeof(struct TAdcRawData));
       raw->PrevPhase[0] = 0;
       raw->PrevPhase[1] = 0;
       raw++;
   }
}

/*##########################################################################
#
#   Name       : CheckBuf
#
#   Purpose....: Check for data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int CheckBuf(int index, int count)
{
    int size;
    struct TAdcRaw *raw = Raw + index;

    size = raw->WritePos - raw->ReadPos;
    if (size < 0)
        size += BUF_SIZE;

    if (size > count)
        return 1;
    else
        return 0;
}

/*##########################################################################
#
#   Name       : ReadBuf
#
#   Purpose....: ReadBuf
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void ReadBuf(struct TAdcAnaEntry *entry)
{
    int i;
    int size;
    struct TAdcRaw *raw;
    long long time;
    struct TAdcRawData *src;
    struct TAdcAnaData *dst;

    raw = Raw + 5;
    time = (raw->Data + raw->ReadPos + FILT_AVG_COUNT)->time;

    raw = Raw;

    for (i = 0; i < 11; i++)
    {
        src = raw->Data + raw->ReadPos;
        dst = entry->Chan[i].Data;
        size = 0;

        while (size < 2 * FILT_AVG_COUNT)
        {
            if (src->time >= time)
                break;

            dst->Amp[0] = src->Amp[0];
            dst->Amp[1] = src->Amp[1];
            dst->Phase[0] = src->Phase[0];
            dst->Phase[1] = src->Phase[1];
            dst->Level = src->Level;
            dst->Diff = src->Diff;

            src++;
            dst++;
            size++;
        }

        entry->Chan[i].Count = size;

        raw->ReadPos = (raw->ReadPos + size / 2) & BUF_MASK;

        raw++;
    }
}

/*##########################################################################
#
#   Name       : WriteBuf
#
#   Purpose....: Write data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int WriteBuf(int index, long long time, struct TAdcData *data)
{
    struct TAdcRaw *raw = Raw + index;
    short int val1, val2;
    short int level;
    int pos = raw->WritePos;
    int npos = (pos + 1) & BUF_MASK;
    struct TAdcRawData *ptr = raw->Data + pos;

    if (npos == raw->ReadPos)
        return 0;

    ptr->time = time;
    val1 = data->Amp[0];
    val2 = data->Amp[1];
    ptr->Amp[0] = val1;
    ptr->Amp[1] = val2;
    level = (val1 + val2) / 2;
    ptr->Level = level;

    val1 = data->Phase[0];
    val2 = data->Phase[1];
    ptr->Phase[0] = val1 - raw->PrevPhase[0];
    ptr->Phase[1] = val2 - raw->PrevPhase[1];
    ptr->Diff = val2 - val1;
    raw->PrevPhase[0] = val1;
    raw->PrevPhase[1] = val2;

    raw->WritePos = npos;

    return 1;
}
