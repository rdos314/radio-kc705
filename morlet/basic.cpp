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

#define PI 3.1415926373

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
    TAnaBasic *ana = (TAnaBasic*)param;
    double invamp = 1000.0 / (double)pulse->GetLowWideAmp();
    double x, y;

    angle = angle * PI / 180;
    x = invamp * sin(angle);
    y = invamp * cos(angle);

    ana->AddLow(x, y);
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
    TAnaBasic *ana = (TAnaBasic*)param;
    double invamp = 100.0 / (double)pulse->GetHighWideAmp();
    double x, y;

    angle = angle * PI / 180;
    x = invamp * sin(angle);
    y = invamp * cos(angle);

    ana->AddHigh(x, y);
}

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

    str = "AltDiff;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "lx1;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "ly1;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "lx2;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "ly2;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "hx1;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "hy1;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "hx2;";
    FFile.Write(str.GetData(), str.GetSize());

    str = "hy2\r\n";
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
#   Name       : TAnaBasic::AddLow
#
#   Purpose....: Add low coord
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAnaBasic::AddLow(double x, double y)
{
    if (FLowCount < 2)
    {
        FLowX[FLowCount] = x;
        FLowY[FLowCount] = y;
    }

    FLowCount++;
}

/*##########################################################################
#
#   Name       : TAnaBasic::AddHigh
#
#   Purpose....: Add high coord
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAnaBasic::AddHigh(double x, double y)
{
    if (FHighCount < 2)
    {
        FHighX[FHighCount] = x;
        FHighY[FHighCount] = y;
    }

    FHighCount++;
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

    low = pulse->GetLowFreq();
    high = pulse->GetHighFreq();

    if (low == 0)
        use = false;

    if (high == 0)
        use = false;

    pulse->NotifyLowDir = NotifyDir;
    pulse->NotifyHighDir = NotifyAltDir;

    if (use)
    {
        FLowCount = 0;
        FHighCount = 0;

        pulse->ReportLowDirection(this);

        if (high)
            pulse->ReportHighDirection(this);

        if (FLowCount < 2)
            use = false;
    }

    if (use)
        if (FHighCount < 2)
            use = false;

    if (use)
    {
        dval = (double)low / 1000000.0;
        str.printf("%4.3Lf", dval);

        if (high)
        {
            dval = (double)high / 1000000.0;
            tstr.printf(";%4.3Lf", dval);
            str += tstr;
        }
        else
            str += ";";

        ival = pulse->GetLowWideAmp();
        tstr.printf(";%d", ival);
        str += tstr;

        if (high)
        {
            ival = pulse->GetHighWideAmp();
            tstr.printf(";%d", ival);
            str += tstr;
        }
        else
            str += ";";

        dval = pulse->GetLowChanDiffNs();
        tstr.printf(";%4.2Lf", dval);
        str += tstr;

        if (high)
        {
            dval = pulse->GetHighChanDiffNs();
            tstr.printf(";%4.2Lf", dval);
            str += tstr;
        }
        else
            str += ";";

        if (FLowCount > 0)
        {
            dval = FLowX[0];
            tstr.printf(";%4.2Lf", dval);
            str += tstr;

            dval = FLowY[0];
            tstr.printf(";%4.2Lf", dval);
            str += tstr;
        }
        else
            str += ";;";

        if (FLowCount > 1)
        {
            dval = FLowX[1];
            tstr.printf(";%4.2Lf", dval);
            str += tstr;

            dval = FLowY[1];
            tstr.printf(";%4.2Lf", dval);
            str += tstr;
        }
        else
            str += ";;";

        if (FHighCount > 0)
        {
            dval = FHighX[0];
            tstr.printf(";%4.2Lf", dval);
            str += tstr;

            dval = FHighY[0];
            tstr.printf(";%4.2Lf", dval);
            str += tstr;
        }
        else
            str += ";;";

        if (FHighCount > 1)
        {
            dval = FHighX[1];
            tstr.printf(";%4.2Lf", dval);
            str += tstr;

            dval = FHighY[1];
            tstr.printf(";%4.2Lf", dval);
            str += tstr;
        }
        else
            str += ";";

        str += "\r\n";

        FFile.Write(str.GetData(), str.GetSize());

        return TAnaBase::Add(pulse);
    }
    return true;
}
