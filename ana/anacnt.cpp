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
# anacnt.cpp
# ADC ana count class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "str.h"
#include "datetime.h"
#include "pulse.h"
#include "anacnt.h"

/*##########################################################################
#
#   Name       : TAnaCount::TAnaCount
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaCount::TAnaCount(const char *pathname)
  : TAnaBase(1),
    FPath(pathname)
{
    TDateTime currtime;

    FDay = currtime.GetDay();
    FHour = currtime.GetHour();
    FMin = currtime.GetMin();

    FCount = 0;
    FErrCount = 0;
    FMax = 0;
    FMaxFreq = 0;
    FMaxDiff = 0.0;
    FSum = 0;
    FFirst = true;

    FCurrFile = 0;
    CreateDayFile(currtime.GetYear(), currtime.GetMonth(), FDay);
}

/*##########################################################################
#
#   Name       : TAnaCount::~TAnaCount
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaCount::~TAnaCount()
{
    if (FCurrFile)
        delete FCurrFile;
}


/*##########################################################################
#
#   Name       : TAnaCount::CreateDayFile
#
#   Purpose....: Create/open a day-file
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAnaCount::CreateDayFile(int year, int month, int day)
{
    TString str;
    TString filename;

    if (!RdosSetCurDir(FPath.GetData()))
        RdosMakeDir(FPath.GetData());

    filename = FPath;

    str.printf("%d", year);
    filename += "/" + str;

    if (!RdosSetCurDir(filename.GetData()))
        RdosMakeDir(filename.GetData());

    str.printf("%d", month);
    filename += "/" + str;

    if (!RdosSetCurDir(filename.GetData()))
        RdosMakeDir(filename.GetData());

    str.printf("%d", day);
    filename += "/" + str + ".csv";

    if (FCurrFile)
        delete FCurrFile;

    FCurrFile = new TFile(filename.GetData());

    if (!FCurrFile->IsOpen())
    {
        delete FCurrFile;
        FCurrFile = new TFile(filename.GetData(), 0);

        str = "Hour;Min;Count;Mean;Max;Freq;Diff\r\n";
        FCurrFile->Write(str.GetData(), str.GetSize());
    }

    if (FCurrFile->IsOpen())
        FCurrFile->SetPos(FCurrFile->GetSize());
}

/*##########################################################################
#
#   Name       : TAnaCount::Check
#
#   Purpose....: Check data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAnaCount::Check(TPulse *pulse)
{
    return true;
}

/*##########################################################################
#
#   Name       : TAnaCount::Add
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAnaCount::Add(TPulse *pulse)
{
    TString str;
    TDateTime currtime;
    int val;
    double freq;
    double perc;
    bool newmin = false;

    if (FDay != currtime.GetDay())
        newmin = true;

    if (FHour != currtime.GetHour())
        newmin = true;

    if (FMin != currtime.GetMin())
        newmin = true;

    if (newmin)
    {
        if (FCount)
        {
            val = FSum / FCount;
            perc = (double)FErrCount / (double)FCount;
        }
        else
        {
            val = 0;
            perc = 0.0;
        }

        if (!FFirst)
        {
            str.printf("%d;%d;%d;%4.3Lf;%d;%d;%4.3Lf;%4.3Lf\r\n", FHour, FMin, FCount, perc, val, FMax, FMaxFreq, FMaxDiff);
            FCurrFile->Write(str.GetData(), str.GetSize());

            if (FDay != currtime.GetDay())
                CreateDayFile(currtime.GetYear(), currtime.GetMonth(), currtime.GetDay());

        }

        FFirst = false;

        FDay = currtime.GetDay();
        FHour = currtime.GetHour();
        FMin = currtime.GetMin();

        FCount = 0;
        FErrCount = 0;
        FMax = 0;
        FSum = 0;
        FMaxFreq = 0;
        FMaxDiff = 0.0;
    }

    val = pulse->GetFreq();
    if (val)
    {
        freq = (double)val / 1000000.0;
        val = pulse->GetMaxFilt();
        FCount++;
        FSum += val;

        if (freq < 43.5 || freq > 48.0)
            FErrCount++;

        if (val > FMax)
        {
            FMax = val;
            FMaxFreq = freq;
            FMaxDiff = pulse->GetChanDiffNs();
        }
    }

    return true;
}
