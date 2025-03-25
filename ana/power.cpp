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
# power.cpp
# Adc ana power class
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
#include "power.h"

/*##########################################################################
#
#   Name       : TAnaPower::TAnaPower
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaPower::TAnaPower(const char *filename, int count)
  : TAnaBase(count),
    FFile(filename, 0)
{
    int i;

    for (i = 0; i < 8000; i++)
    {
        FLowSum[i] = 0;
        FHighSum[i] = 0;
    }

    FCount = 0;
}

/*##########################################################################
#
#   Name       : TAnaPower::~TAnaPower
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaPower::~TAnaPower()
{
    int i;
    double val;
    TString str;

    if (FCount)
    {
        str = "Index; Low; High\r\n";
        FFile.Write(str.GetData(), str.GetSize());

        for (i = 0; i < 8000; i++)
        {
            str.printf("%d; ", i);
            FFile.Write(str.GetData(), str.GetSize());

            val = (double)FLowSum[i] / (double)FCount;
            val = sqrt(val);
            str.printf("%4.2Lf; ", val);
            FFile.Write(str.GetData(), str.GetSize());

            val = (double)FHighSum[i] / (double)FCount;
            val = sqrt(val);
            str.printf("%4.2Lf\r\n", val);
            FFile.Write(str.GetData(), str.GetSize());
        }
    }
}

/*##########################################################################
#
#   Name       : TAnaPower::Add
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAnaPower::Add(TPulse *pulse)
{
    int i;
    int val;

    for (i = 0; i < 8000; i++)
    {
        val = pulse->GetLow(i);
        FLowSum[i] += val * val;

        val = pulse->GetHigh(i);
        FHighSum[i] += val * val;
    }

    FCount++;

    return TAnaBase::Add(pulse);
}
