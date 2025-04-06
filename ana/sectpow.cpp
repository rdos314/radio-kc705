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
# sectpow.cpp
# ADC ana section power class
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
#include "sectpow.h"

/*##########################################################################
#
#   Name       : TAnaSectPower::TAnaSectPower
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaSectPower::TAnaSectPower(const char *filename, int count)
  : TAnaBase(count),
    FFile(filename, 0)
{
    TString str;

    str = "A0; A1; A2; A3; A4; A5; A6; A7; A8; A9\r\n";
    FFile.Write(str.GetData(), str.GetSize());
}

/*##########################################################################
#
#   Name       : TAnaSectPower::~TAnaSectPower
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaSectPower::~TAnaSectPower()
{
}

/*##########################################################################
#
#   Name       : TAnaSectPower::Add
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAnaSectPower::Add(TPulse *pulse)
{
    int i;
    int ns;
    int count;
    int sum;
    int base;
    int ind;
    double val;
    TString str;

    for (ns = 0; ns < 10; ns++)
    {
        count = 0;
        sum = 0;
        base = 100 + 750 * ns;

        for (i = 0; i < 750; i++)
        {
            ind = i + base;

            val = pulse->GetFilt(ind);
            sum += val * val;

            count++;
        }

        val = (double)sum / (double)count;
        val = sqrt(val);
        if (ns == 9)
            str.printf("%4.2Lf\r\n", val);
        else
            str.printf("%4.2Lf; ", val);
        FFile.Write(str.GetData(), str.GetSize());
    }
    return TAnaBase::Add(pulse);
}
