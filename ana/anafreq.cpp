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

    str = "Low; High; LAmp; HAmp; LDiff; HDiff; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = -150; i < 0; i++)
    {
        str.printf("ALn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "AL0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        str.printf("ALp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -150; i < 0; i++)
    {
        str.printf("PLn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "PL0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        str.printf("PLp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -150; i < 0; i++)
    {
        str.printf("AHn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "AH0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        str.printf("AHp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -150; i < 0; i++)
    {
        str.printf("PHn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "PH0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        if (i == 150)
            str.printf("PHp%d\r\n", i);
        else
            str.printf("PHp%d; ", i);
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
    double phase;
    double max;
    TString str;
    int i;
    bool use = true;

    if (!pulse->GetLowFreq())
        use = false;

    if (pulse->GetLowFreq() >= 50000000)
        use = false;

    if (!pulse->GetHighFreq())
        use = false;

    if (use)
    {
        max = 1.2 * (double)pulse->GetLowAmp(0);
        for (i = -150; i <= 150; i++)
        {
            val = (double)pulse->GetLowAmp(i);
            if (val > max)
                use = false;
        }
    }

    if (use)
    {
        max = 1.2 * (double)pulse->GetHighAmp(0);
        for (i = -150; i <= 150; i++)
        {
            val = (double)pulse->GetHighAmp(i);
            if (val > max)
                use = false;
        }
    }

    if (use)
    {
        ival = pulse->GetLowFreq();
        val = (double)ival / 1000000.0;
        str.printf("%4.3Lf;", val);
        FFile.Write(str.GetData(), str.GetSize());

        ival = pulse->GetHighFreq();
        val = (double)ival / 1000000.0;
        str.printf("%4.3Lf;", val);
        FFile.Write(str.GetData(), str.GetSize());

        ival = pulse->GetLowAmp(0);
        str.printf("%d;", ival);
        FFile.Write(str.GetData(), str.GetSize());

        ival = pulse->GetHighAmp(0);
        str.printf("%d;", ival);
        FFile.Write(str.GetData(), str.GetSize());

        val = pulse->GetLowDiff();
        str.printf("%4.3Lf;", val);
        FFile.Write(str.GetData(), str.GetSize());

        val = pulse->GetHighDiff();
        str.printf("%4.3Lf;", val);
        FFile.Write(str.GetData(), str.GetSize());

        max = (double)pulse->GetLowAmp(0);
        for (i = -150; i <= 150; i++)
        {
            val = (double)pulse->GetLowAmp(i);
            str.printf("%4.3Lf;", val / max);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -150; i <= 150; i++)
        {
            phase = 360.0 * pulse->GetLowPhase(i);
            str.printf("%4.1Lf;", phase);
            FFile.Write(str.GetData(), str.GetSize());
        }

        max = (double)pulse->GetHighAmp(0);
        for (i = -150; i <= 150; i++)
        {
            val = (double)pulse->GetHighAmp(i);
            str.printf("%4.3Lf;", val / max);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -150; i <= 150; i++)
        {
            phase = 360.0 * pulse->GetHighPhase(i);
            str.printf("%4.1Lf", phase);
            FFile.Write(str.GetData(), str.GetSize());

            if (i == 150)
                str = "\r\n";
            else
                str = ";";
            FFile.Write(str.GetData(), str.GetSize());
        }
        return TAnaBase::Add(pulse);
    }
    else return true;
}
