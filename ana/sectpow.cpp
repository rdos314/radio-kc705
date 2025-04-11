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
    int i;
    TString str;

    str = "Freq;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "AltFreq;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "Diff;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "AltDiff;";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = -9; i < 0; i++)
    {
        str.printf("FltAn%d;", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "FltA0;";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 12; i++)
    {
        str.printf("FltAp%d;", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -9; i < 0; i++)
    {
        str.printf("FltBn%d;", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "FltB0;";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 12; i++)
    {
        str.printf("FltBp%d;", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -9; i < 0; i++)
    {
        str.printf("FftAn%d;", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "FftA0;";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 12; i++)
    {
        str.printf("FftAp%d;", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -9; i < 0; i++)
    {
        str.printf("FftBn%d;", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "FftB0;";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 12; i++)
    {
        str.printf("FftBp%d;", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -9; i < 0; i++)
    {
        str.printf("AltFltAn%d;", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "AltFltA0;";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 12; i++)
    {
        str.printf("AltFltAp%d;", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -9; i < 0; i++)
    {
        str.printf("AltFltBn%d;", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "AltFltB0;";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 12; i++)
    {
        str.printf("AltFltBp%d;", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -9; i < 0; i++)
    {
        str.printf("AltFftAn%d;", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "AltFftA0;";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 12; i++)
    {
        str.printf("AltFftAp%d;", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -9; i < 0; i++)
    {
        str.printf("AltFftBn%d;", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "AltFftB0;";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 12; i++)
    {
        if (i == 12)
            str.printf("AltFftBp%d\r\n", i);
        else
            str.printf("AltFftBp%d;", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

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
    bool use = true;
    int i;
    double val;
    int low;
    int high;
    TString str;

    low = pulse->GetFreq();
    high = pulse->GetAltFreq();

    if (high == 0)
        use = false;

    if (use)
    {
        val = (double)low / 1000000.0; 
        str.printf("%4.3Lf;", val);
        FFile.Write(str.GetData(), str.GetSize());

        val = (double)high / 1000000.0; 
        str.printf("%4.3Lf;", val);
        FFile.Write(str.GetData(), str.GetSize());

        val = pulse->GetChanDiffNs();
        str.printf("%4.2Lf;", val);
        FFile.Write(str.GetData(), str.GetSize());

        val = pulse->GetAltChanDiffNs();
        str.printf("%4.2Lf;", val);
        FFile.Write(str.GetData(), str.GetSize());

        for (i = -9; i <= 12; i++)
        {
            val = pulse->GetFiltSectA(i);
            str.printf("%4.2Lf;", val);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -9; i <= 12; i++)
        {
            val = pulse->GetFiltSectB(i);
            str.printf("%4.2Lf;", val);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -9; i <= 12; i++)
        {
            val = pulse->GetFftSectA(i);
            str.printf("%4.2Lf;", val);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -9; i <= 12; i++)
        {
            val = pulse->GetFftSectB(i);
            str.printf("%4.2Lf;", val);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -9; i <= 12; i++)
        {
            val = pulse->GetAltFiltSectA(i);
            str.printf("%4.2Lf;", val);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -9; i <= 12; i++)
        {
            val = pulse->GetAltFiltSectB(i);
            str.printf("%4.2Lf;", val);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -9; i <= 12; i++)
        {
            val = pulse->GetAltFftSectA(i);
            str.printf("%4.2Lf;", val);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -9; i <= 12; i++)
        {
            val = pulse->GetAltFftSectB(i);
            if (i == 12)
                str.printf("%4.2Lf\r\n", val);
            else
                str.printf("%4.2Lf;", val);
            FFile.Write(str.GetData(), str.GetSize());
        }
        return TAnaBase::Add(pulse);
    }
    return true;
}
