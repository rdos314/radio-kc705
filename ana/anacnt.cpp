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
    int i;

    FDay = currtime.GetDay();
    FHour = currtime.GetHour();
    FMin = currtime.GetMin();

    FCount = 0;

    for (i = 0; i < 11; i++)
    {
        FCountArr[i] = 0;
        FAmpSumArr[i] = 0;
        FFreqCountArr[i] = 0;
    }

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

        str = "Hour;Min;Count;f40;f41;f42;f43;f44;f45;f46;f47;f48;f49;f50;nc5;nc4;nc3;nc2;nc1;c0;pc1;pc2;pc3;pc4;pc5;na5;na4;na3;na2;na1;a0;pa1;pa2;pa3;pa4;pa5\r\n";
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
    TString tstr;
    TDateTime currtime;
    int val;
    bool newmin = false;
    int i;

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
            if (!FFirst)
            {
                str.printf("%d;%d;%d;", FHour, FMin, FCount);

                for (i = 0; i < 11; i++)
                {
                    tstr.printf("%d;", FFreqCountArr[i]);
                    str += tstr;
                }

                for (i = 0; i < 11; i++)
                {
                    tstr.printf("%d;", FCountArr[i]);
                    str += tstr;
                }

                for (i = 0; i < 11; i++)
                {
                    if (FCountArr[i])
                        val = FAmpSumArr[i] / FCountArr[i];
                    else
                        val = 0;

                    if (i == 10)
                        tstr.printf("%d\r\n", val);
                    else
                        tstr.printf("%d;", val);

                    str += tstr;
                }

                FCurrFile->Write(str.GetData(), str.GetSize());


                if (FDay != currtime.GetDay())
                    CreateDayFile(currtime.GetYear(), currtime.GetMonth(), currtime.GetDay());
            }
        }

        FFirst = false;

        FDay = currtime.GetDay();
        FHour = currtime.GetHour();
        FMin = currtime.GetMin();

        FCount = 0;

        for (i = 0; i < 11; i++)
        {
            FCountArr[i] = 0;
            FAmpSumArr[i] = 0;
            FFreqCountArr[i] = 0;
        }
    }

    val = pulse->GetFreq();
    if (val)
    {
        val = (val + 500000) / 1000000;
        if (val < 40)
            val = 40;

        if (val > 50)
            val = 50;

        val -= 40;
        FFreqCountArr[val]++;

        FCount++;

        val = (int)(pulse->GetChanDiffNs() + 0.5);
        if (val < -5)
            val = -5;

        if (val > 5)
            val = 5;

        val += 5;
        FCountArr[val]++;
        FAmpSumArr[val] += pulse->GetMaxFilt();
    }

    return true;
}
