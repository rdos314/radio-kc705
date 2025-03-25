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
# relpow.cpp
# ADC ana relative power class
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
#include "relpow.h"

/*##########################################################################
#
#   Name       : TAnaRelPower::TAnaRelPower
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaRelPower::TAnaRelPower(const char *filename, int count)
  : TAnaBase(count),
    FFile(filename, 0)
{
    int i;

    FCount = 0;

    for (i = -1500; i <= 1500; i++)
    {
        FLowRelSum[i + 1500] = 0;
        FHighRelSum[i + 1500] = 0;
    }
}

/*##########################################################################
#
#   Name       : TAnaRelPower::~TAnaRelPower
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaRelPower::~TAnaRelPower()
{
    int i;
    double val;
    TString str;

    if (FCount)
    {
        str = "Index; Low; High\r\n";
        FFile.Write(str.GetData(), str.GetSize());

        for (i = -1500; i <= 1500; i++)
        {
            str.printf("%d; ", i);
            FFile.Write(str.GetData(), str.GetSize());

            val = (double)FLowRelSum[i + 1500] / (double)FCount;
            val = sqrt(val);
            str.printf("%4.2Lf; ", val);
            FFile.Write(str.GetData(), str.GetSize());

            val = (double)FHighRelSum[i + 1500] / (double)FCount;
            val = sqrt(val);
            str.printf("%4.2Lf\r\n", val);
            FFile.Write(str.GetData(), str.GetSize());
        }
    }
}

/*##########################################################################
#
#   Name       : TAnaRelPower::Add
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAnaRelPower::Add(TPulse *pulse)
{
    int i;
    int val;

    if (pulse->IsValidRel(-1500) && pulse->IsValidRel(1500))
    {
        for (i = -1500; i <= 1500; i++)
        {
            val = pulse->GetRelLow(i);
            FLowRelSum[i + 1500] += val * val;

            val = pulse->GetRelHigh(i);
            FHighRelSum[i + 1500] += val * val;
        }
        FCount++;
    }

    return TAnaBase::Add(pulse);
}
