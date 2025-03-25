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
# anafreq.cpp
# ADC ana freq class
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
#include "anafreq.h"

/*##########################################################################
#
#   Name       : TAnaFreq::TAnaFreq
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaFreq::TAnaFreq(const char *filename, int count)
  : TAnaBase(count),
    FFile(filename, 0)
{
    int i;
    TString str;

    str = "F; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = -8; i < 0; i++)
    {
        str.printf("An%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "A0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        str.printf("Ap%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -8; i < 0; i++)
    {
        str.printf("Pn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "P0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        str.printf("Pp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -8; i < 0; i++)
    {
        str.printf("En%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "E0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        str.printf("Ep%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "RF; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = -8; i < 0; i++)
    {
        str.printf("RAn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "RA0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        str.printf("RAp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -8; i < 0; i++)
    {
        str.printf("RPn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "RP0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        str.printf("RPp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -8; i < 0; i++)
    {
        str.printf("REn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "RE0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        if (i == 8)
            str.printf("REp%d\r\n", i);
        else
            str.printf("REp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

}

/*##########################################################################
#
#   Name       : TAnaFreq::~TAnaFreq
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaFreq::~TAnaFreq()
{
}

/*##########################################################################
#
#   Name       : TAnaFreq::Check
#
#   Purpose....: Check data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAnaFreq::Check(TPulse *pulse)
{
    int f = pulse->GetLowFreq();

    if (f >= 50000000)
        return false;

    if (!f)
        return false;

    return true;
}

/*##########################################################################
#
#   Name       : TAnaFreq::Add
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAnaFreq::Add(TPulse *pulse)
{
    int ival;
    double val;
    double max;
    TString str;
    int i;
    bool use = true;

    if (!pulse->GetLowFreq())
        use = false;

    if (!pulse->GetRawLowFreq())
        use = false;

    if (pulse->GetLowFreq() >= 50000000)
        use = false;

    if (use)
    {
        max = 1.2 * (double)pulse->GetRawLowAmp(0);
        for (i = -8; i <= 8; i++)
        {
            val = (double)pulse->GetRawLowAmp(i);
            if (val > max)
                use = false;
        }
    }

    if (use)
    {
        ival = pulse->GetLowFreq();
        val = (double)ival / 1000000.0;
        str.printf("%4.3Lf; ", val);
        FFile.Write(str.GetData(), str.GetSize());

        max = (double)pulse->GetLowAmp(0);
        for (i = -8; i <= 8; i++)
        {
            val = (double)pulse->GetLowAmp(i);
            str.printf("%4.3Lf; ", val / max);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -8; i <= 8; i++)
        {
            val = 360.0 * pulse->GetLowPhase(i);
            str.printf("%4.1Lf; ", val);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -8; i <= 8; i++)
        {
            ival = pulse->GetLowError(i);
            str.printf("%d; ", ival);
            FFile.Write(str.GetData(), str.GetSize());
        }

        ival = pulse->GetRawLowFreq();
        val = (double)ival / 1000000.0;
        str.printf("%4.2Lf; ", val);
        FFile.Write(str.GetData(), str.GetSize());

        max = (double)pulse->GetRawLowAmp(0);
        for (i = -8; i <= 8; i++)
        {
            val = (double)pulse->GetRawLowAmp(i);
            str.printf("%4.3Lf; ", val / max);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -8; i <= 8; i++)
        {
            val = 360.0 * pulse->GetRawLowPhase(i);
            str.printf("%4.1Lf; ", val);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -8; i <= 8; i++)
        {
            ival = pulse->GetRawLowError(i);
            if (i == 8)
                str.printf("%d\r\n", ival);
            else
                str.printf("%d; ", ival);
            FFile.Write(str.GetData(), str.GetSize());
        }
    }
    return TAnaBase::Add(pulse);
}
