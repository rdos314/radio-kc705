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
# basic.cpp
# ADC ana basic analysis class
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
#include "basic.h"

/*##########################################################################
#
#   Name       : TAnaBasic::TAnaBasic
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaBasic::TAnaBasic(const char *filename, int count)
  : TAnaBase(count),
    FFile(filename, 0)
{
    int i;
    TString str;

    str = "Freq;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "AltFreq;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "Amp;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "AltAmp;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "Diff;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "AltDiff\r\n";
    FFile.Write(str.GetData(), str.GetSize());
}

/*##########################################################################
#
#   Name       : TAnaBasic::~TAnaBasic
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaBasic::~TAnaBasic()
{
}

/*##########################################################################
#
#   Name       : TAnaBasic::Add
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAnaBasic::Add(TPulse *pulse)
{
    bool use = true;
    int i;
    double dval;
    int ival;
    int low;
    int high;
    TString tstr;
    TString str;

    low = pulse->GetFreq();
    high = pulse->GetAltFreq();

    if (high == 0)
        use = false;

    if (use)
    {
        dval = (double)low / 1000000.0;
        str.printf("%4.3Lf;", dval);

        dval = (double)high / 1000000.0;
        tstr.printf("%4.3Lf;", dval);
        str += tstr;

        ival = pulse->GetMaxFilt();
        tstr.printf("%d;", ival);
        str += tstr;

        ival = pulse->GetAltMaxFilt();
        tstr.printf("%d;", ival);
        str += tstr;

        dval = pulse->GetChanDiffNs();
        tstr.printf("%4.2Lf;", dval);
        str += tstr;

        dval = pulse->GetAltChanDiffNs();
        tstr.printf("%4.2Lf\r\n", dval);
        str += tstr;

        FFile.Write(str.GetData(), str.GetSize());

        return TAnaBase::Add(pulse);
    }
    return true;
}
