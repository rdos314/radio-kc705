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

    str = "Low; High; ALAmp; BLAmp; AHAmp; BHAmp; LDiff; HDiff; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = -150; i < 0; i++)
    {
        str.printf("AALn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "AAL0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        str.printf("AALp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -150; i < 0; i++)
    {
        str.printf("APLn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "APL0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        str.printf("APLp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -150; i < 0; i++)
    {
        str.printf("AAHn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "AAH0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        str.printf("AAHp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -150; i < 0; i++)
    {
        str.printf("APHn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "APH0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        str.printf("APHp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }


    for (i = -150; i < 0; i++)
    {
        str.printf("BALn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "BAL0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        str.printf("BALp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -150; i < 0; i++)
    {
        str.printf("BPLn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "BPL0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        str.printf("BPLp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -150; i < 0; i++)
    {
        str.printf("BAHn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "BAH0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        str.printf("BAHp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -150; i < 0; i++)
    {
        str.printf("BPHn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "BPH0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 150; i++)
    {
        if (i == 150)
            str.printf("BPHp%d\r\n", i);
        else
            str.printf("BPHp%d; ", i);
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

    if (pulse->GetHighFreq() >= 255000000)
        use = false;

    if (!pulse->GetHighFreq())
        use = false;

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

        ival = pulse->GetLowAmpA(0);
        str.printf("%d;", ival);
        FFile.Write(str.GetData(), str.GetSize());

        ival = pulse->GetLowAmpB(0);
        str.printf("%d;", ival);
        FFile.Write(str.GetData(), str.GetSize());

        ival = pulse->GetHighAmpA(0);
        str.printf("%d;", ival);
        FFile.Write(str.GetData(), str.GetSize());

        ival = pulse->GetHighAmpB(0);
        str.printf("%d;", ival);
        FFile.Write(str.GetData(), str.GetSize());

        val = pulse->GetLowDiff();
        str.printf("%4.3Lf;", val);
        FFile.Write(str.GetData(), str.GetSize());

        val = pulse->GetHighDiff();
        str.printf("%4.3Lf;", val);
        FFile.Write(str.GetData(), str.GetSize());

        max = (double)pulse->GetLowAmpA(0);
        for (i = -150; i <= 150; i++)
        {
            val = (double)pulse->GetLowAmpA(i);
            str.printf("%4.3Lf;", val / max);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -150; i <= 150; i++)
        {
            phase = 360.0 * pulse->GetLowPhaseA(i);
            str.printf("%4.1Lf;", phase);
            FFile.Write(str.GetData(), str.GetSize());
        }

        max = (double)pulse->GetHighAmpA(0);
        for (i = -150; i <= 150; i++)
        {
            val = (double)pulse->GetHighAmpA(i);
            str.printf("%4.3Lf;", val / max);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -150; i <= 150; i++)
        {
            phase = 360.0 * pulse->GetHighPhaseA(i);
            str.printf("%4.1Lf;", phase);
            FFile.Write(str.GetData(), str.GetSize());
        }

        max = (double)pulse->GetLowAmpB(0);
        for (i = -150; i <= 150; i++)
        {
            val = (double)pulse->GetLowAmpB(i);
            str.printf("%4.3Lf;", val / max);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -150; i <= 150; i++)
        {
            phase = 360.0 * pulse->GetLowPhaseB(i);
            str.printf("%4.1Lf;", phase);
            FFile.Write(str.GetData(), str.GetSize());
        }

        max = (double)pulse->GetHighAmpB(0);
        for (i = -150; i <= 150; i++)
        {
            val = (double)pulse->GetHighAmpB(i);
            str.printf("%4.3Lf;", val / max);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -150; i <= 150; i++)
        {
            phase = 360.0 * pulse->GetHighPhaseB(i);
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
