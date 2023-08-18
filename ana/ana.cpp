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
void HandleData(struct TAdcData *data)
{
    int amp, phase;

    amp = (int)data->Amp[0];
    phase = (int)data->Phase[0];
    printf("A: %d (%d) ", amp, phase);

    amp = (int)data->Amp[1];
    phase = (int)data->Phase[1];
    printf("B: %d (%d)\r\n", amp, phase);
}

/*##########################################################################
#
#   Name       : main
#
#   Purpose....:
+#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int main(int argc, char **argv)
{
    int handle;
    int wait = RdosCreateWait();
    char *buf = (char *)RdosAllocateMem(0x1000);
    struct TAdcData *data;
    int i;

    handle = RdosOpenAdcChannel(0, 92400000, 250);
    RdosAddWaitForAdcChannel(wait, handle, 123);
    RdosWaitTimeout(wait, 5000);

    RdosReadAdcChannel(handle, buf);
    data = (struct TAdcData *)buf;

    for (i = 0; i < 256; i++)
    {
        HandleData(data);
        data++;
    }

    RdosCloseWait(wait);
    RdosCloseAdcChannel(handle);
}
