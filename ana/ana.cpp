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
# signal.cpp
# Signal analysator
#
########################################################################*/

#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "rdos.h"

struct TPolar
{
    short int SinVal;
    short int CosVal;
};

struct TAdcData
{
    short int Amp[2];
    short int Phase[2];
    struct TPolar Polar[2];
};

/*##########################################################################
#
#   Name       : HandleData
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void HandleData(struct TAdcData *data[11], int count[11], int sum[2][11], int offset, int basef, int incr)
{
    int i;
    struct TAdcData *entry;
    int maxA, maxB;
    int fA, fB;

    maxA = 0;
    maxB = 0;

    for (i = 0; i < 11; i++)
    {
        entry = data[i] + offset;
        sum[0][i] += entry->Amp[0];
        sum[1][i] += entry->Amp[1];

        if (entry->Amp[0] > maxA)
        {
            maxA = entry->Amp[0];
            fA = i;
        }
        if (entry->Amp[1] > maxB)
        {
            maxB = entry->Amp[1];
            fB = i;
        }
    }

    count[fA]++;
    count[fB]++;
}

/*##########################################################################
#
#   Name       : main
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int main(int argc, char **argv)
{
    int handle[11];
    int wait = RdosCreateWait();
    char *buf[11];
    struct TAdcData *data[11];
    int i;
    int count[11];
    int sum[2][11];
    int Start = 36500000;
    int Incr =    100000;
    long long pos[11];

    for (i = 0; i < 11; i++)
    {
        handle[i] = RdosOpenAdcChannel(i, Start + i * Incr, 50);
        RdosAddWaitForAdcChannel(wait, handle[i], 123+i);

        buf[i] = (char *)RdosAllocateMem(0x1000);
        count[i] = 0;
        sum[0][i] = 0;
        sum[1][i] = 0;
    }

    RdosWaitTimeout(wait, 5000);

    RdosWaitMilli(500);

    for (i = 0; i < 11; i++)
        pos[i] = RdosGetAdcChannelPos(handle[i]);

    for (i = 0; i < 11; i++)
    {
        pos[i] = RdosReadAdcChannel(handle[i], buf[i]) - pos[i];
        data[i] = (struct TAdcData *)buf[i];
    }

    for (i = 0; i < 256; i++)
        HandleData(data, count, sum, i, Start, Incr);

    RdosWaitMilli(2500);

    RdosCloseWait(wait);

    for (i = 0; i < 11; i++)
    {
        printf("%d: A: %d B: %d\r\n", Start + i * Incr, sum[0][i] / 256, sum[1][i] / 256);
        RdosCloseAdcChannel(handle[i]);
    }
}
