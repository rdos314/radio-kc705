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
#   Name       : NotifyDir
#
#   Purpose....: Notify dir
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
static void NotifyDir(void *param, TPulse *pulse, double angle)
{
    TAnaCount *ana = (TAnaCount*)param;
    int index;

    angle = angle / 15.0;
    index = (int)(angle + 0.5);

    if (index < 0 || index >= 24)
        index = 0;

    ana->FDirCountArr[index]++;
}

/*##########################################################################
#
#   Name       : NotifyAltDir
#
#   Purpose....: Notify alt dir
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
static void NotifyAltDir(void *param, TPulse *pulse, double angle)
{
    TAnaCount *ana = (TAnaCount*)param;
    int index;

    angle = angle / 15.0;
    index = (int)(angle + 0.5);

    if (index < 0 || index >= 24)
        index = 0;

    ana->FAltDirCountArr[index]++;
}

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
        FFreqArr[i] = 0;
        FAltFreqArr[i] = 0;
    }

    for (i = 0; i < 24; i++)
    {
        FDirCountArr[i] = 0;
        FAltDirCountArr[i] = 0;
    }

    for (i = 0; i < 50; i++)
    {
        FAmpArr[i] = 0;
        FAltAmpArr[i] = 0;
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
    int i;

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

        str = "Hour;Min;Count;";
        FCurrFile->Write(str.GetData(), str.GetSize());

        str = "f40;f41;f42;f43;f44;f45;f46;f47;f48;f49;f50;";
        FCurrFile->Write(str.GetData(), str.GetSize());

        str = "f183;f184;f185;f186;f187;f188;f189;f190;f191;f192;f193;";
        FCurrFile->Write(str.GetData(), str.GetSize());

        str = "fc0;fc15;fc30;fc45;fc60;fc75;fc90;fc105;fc120;fc135;fc150;fc165;fc180;fc195;fc210;fc225;fc240;fc255;fc270;fc285;fc300;fc315;fc330;fc345;";
        FCurrFile->Write(str.GetData(), str.GetSize());

        str = "afc0;afc15;afc30;afc45;afc60;afc75;afc90;afc105;afc120;afc135;afc150;afc165;afc180;afc195;afc210;afc225;afc240;afc255;afc270;afc285;afc300;afc315;afc330;afc345;";
        FCurrFile->Write(str.GetData(), str.GetSize());

        for (i = 0; i < 50; i++)
        {
            str.printf("fa%d;", 1400 + 50 * i);
            FCurrFile->Write(str.GetData(), str.GetSize());
        }

        for (i = 0; i < 50; i++)
        {
            if (i == 49)
                str.printf("afa%d\r\n", 25 + 5 * i);
            else
                str.printf("afa%d;", 25 + 5 * i);
            FCurrFile->Write(str.GetData(), str.GetSize());
        }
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
                    tstr.printf("%d;", FFreqArr[i]);
                    str += tstr;
                }

                for (i = 0; i < 11; i++)
                {
                    tstr.printf("%d;", FAltFreqArr[i]);
                    str += tstr;
                }

                for (i = 0; i < 24; i++)
                {
                    tstr.printf("%d;", FDirCountArr[i]);
                    str += tstr;
                }

                for (i = 0; i < 24; i++)
                {
                    tstr.printf("%d;", FAltDirCountArr[i]);
                    str += tstr;
                }

                for (i = 0; i < 50; i++)
                {
                    tstr.printf("%d;", FAmpArr[i]);
                    str += tstr;
                }

                for (i = 0; i < 50; i++)
                {
                    if (i == 49)
                        tstr.printf("%d\r\n", FAltAmpArr[i]);
                    else
                        tstr.printf("%d;", FAltAmpArr[i]);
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
            FFreqArr[i] = 0;
            FAltFreqArr[i] = 0;
        }

        for (i = 0; i < 24; i++)
        {
            FDirCountArr[i] = 0;
            FAltDirCountArr[i] = 0;
        }

        for (i = 0; i < 50; i++)
        {
            FAmpArr[i] = 0;
            FAltAmpArr[i] = 0;
        }
    }

    pulse->NotifyDir = NotifyDir;
    pulse->NotifyAltDir = NotifyAltDir;

    val = pulse->GetFreq();
    if (val)
    {
        val = (val + 500000) / 1000000;
        if (val < 40)
            val = 40;

        if (val > 50)
            val = 50;

        val -= 40;
        FFreqArr[val]++;

        val = pulse->GetMaxFilt();

        val = (val - 1375) / 50;

        if (val < 0)
            val = 0;

        if (val >= 50)
            val = 49;

        FAmpArr[val]++;

        pulse->ReportDirection(this);

        val = pulse->GetAltFreq();
        if (val)
        {
            val = (val + 500000) / 1000000;
            if (val < 183)
                val = 183;

            if (val > 193)
                val = 193;

            val -= 183;
            FAltFreqArr[val]++;

            pulse->ReportAltDirection(this);

            val = pulse->GetAltMaxFilt();

            val = (val - 22) / 5;

            if (val < 0)
                val = 0;

            if (val >= 50)
                val = 49;

            FAltAmpArr[val]++;
        }

        FCount++;
    }

    return true;
}
