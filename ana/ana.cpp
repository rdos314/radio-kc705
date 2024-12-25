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
#include "adcthr"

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
    int i;
    TAdcThread *adc[11];
    TAdcNotify *notify1[11];
    TAdcNotify *notify2[11];
    int Start = 36500000;
    int Incr =    100000;
    int HandleArr[11];

    for (i = 0; i < 11; i++)
    {
        adc[i] = new TAdcThread(i);
        notify1[i] = new TAdcNotify(i, 20);
        notify2[i] = new TAdcNotify(i, 20);
        notify2[i]->Delay();
    }

    for (i = 0; i < 11; i++)
        HandleArr[i] = RdosOpenAdcChannel(i, Start + i * Incr, 50);

    for (i = 0; i < 11; i++)
        adc[i]->Run(HandleArr[i], notify1[i], notify2[i]);

    for(;;)
        RdosWaitMilli(500);
}
