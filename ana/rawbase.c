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
#   Name       : GetBuf
#
#   Purpose....: InitBuf
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
struct TAdcRaw *GetBuf(int index)
{
    return Raw + index;
}

/*##########################################################################
#
#   Name       : MoveBuf
#
#   Purpose....: Move forward
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void MoveBuf(int index, int count)
{
    struct TAdcRaw *raw = Raw + index;
    raw->ReadPos = (raw->ReadPos + count) & BUF_MASK;
}

/*##########################################################################
#
#   Name       : PeekBuf
#
#   Purpose....: Peek time ahead in stream
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
long long PeekBuf(int index, int count)
{
    struct TAdcRaw *raw = Raw + index;
    int pos = raw->ReadPos + count;
    return (raw->Data + pos)->time;
}

/*##########################################################################
#
#   Name       : ReadBuf
#
#   Purpose....: Read data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int ReadBufChan(int index, long long time, struct TAdcAnaData *data, int maxcount)
{
    struct TAdcRaw *raw = Raw + index;
    struct TAdcRawData *src = raw->Data + raw->ReadPos;
    struct TAdcAnaData *dst = data;
    int count = 0;

    while (count < maxcount)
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
        count++;
    }

    return count;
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

    time = PeekBuf(5, FILT_AVG_COUNT);

    for (i = 0; i < 11; i++)
    {
        raw = GetBuf(i);

        size = ReadBufChan(i, time, entry->Chan[i].Data, 2 * FILT_AVG_COUNT);
        entry->Chan[i].Count = size;

        MoveBuf(i, size / 2);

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
