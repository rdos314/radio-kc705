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
# anachart.cpp
# Ana chart class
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
#include "anachart.h"

/*##########################################################################
#
#   Name       : TAnaChart::TAnaChart
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaChart::TAnaChart(TGraphicDevice *vbe, int count, int interval)
  : TAnaBase(count),
    FAxisFont(15),
    FFile("c:/ana/chart.csv", 0)
{
    int width = vbe->GetWidth();
    int height = vbe->GetHeight();
    TString str;

    FInterval = interval;
    FPendPulse = 0;

    str = "Id;RawA;RawB;LComp;LAmp;HComp;HAmp;LPhase;HPhase\r\n";
    FFile.Write(str.GetData(), str.GetSize());

    FXAxis = new TLinXAxis(&FAxisFont);
    FXAxis->SetBackColor(0, 0, 0);
    FXAxis->SetForeColor(255, 255, 255);

    FYAxis = new TLinYAxis(&FAxisFont);
    FYAxis->SetBackColor(0, 0, 0);
    FYAxis->SetForeColor(255, 255, 255);

    FChart = new TChart(vbe, FXAxis, FYAxis);

    FChart->SetWindow(10, 10, width - 20, height - 20);
    FChart->SetBackColor(0, 0, 0);
    FChart->SetLineColor(0, 50, 50, 100);
    FChart->SetLineColor(1, 100, 100, 150);
    FChart->SetLineColor(2, 100, 50, 50);
    FChart->SetLineColor(3, 150, 100, 100);
    FChart->SetLineColor(4, 150, 150, 150);
    FChart->SetXAxis(0.0, 1200.0);
    FChart->SetYAxis(-5000, 5000);
}

/*##########################################################################
#
#   Name       : TAnaChart::~TAnaChart
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaChart::~TAnaChart()
{
    delete FChart;
    delete FXAxis;
    delete FYAxis;
}

/*##########################################################################
#
#   Name       : TAnaChart::Check
#
#   Purpose....: Check data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAnaChart::Check(TPulse *pulse)
{
    if (FPendPulse)
        return false;
    else
    {
        if (FTime.HasExpired())
        {
            FPendPulse = pulse;
            FTime.AddMilli(FInterval);
            return true;
        }
        else
            return false;
    }
}

/*##########################################################################
#
#   Name       : TAnaChart::Add
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
bool TAnaChart::Add(TPulse *pulse)
{
    int i;
    double x, y;
    TString str;
    int rawA, rawB;
    int lamp;
    int lcomp;
    double lphase;
    int hamp;
    int hcomp;
    double hphase;

    if (pulse == FPendPulse)
    {
        if (pulse->GetLowFreq() && pulse->GetHighFreq())
        {
            FChart->Clear();

            for (i = 0; i < 900; i++)
            {
                rawA = pulse->GetRawA(i);
                rawB = pulse->GetRawB(i);
                lcomp = pulse->GetLowComp(i);
                lamp = pulse->GetLowAmp(i);
                lphase = pulse->GetLowPhase(i);
                hcomp = pulse->GetLowComp(i);
                hamp = pulse->GetLowAmp(i);
                hphase = pulse->GetLowPhase(i);
                str.printf("%d;%d;%d;%d;%d;%d;%d;%3.1Lf;%3.1Lf\r\n", i, rawA, rawB, lcomp, lamp, hcomp, hamp, lphase, hphase);
                FFile.Write(str.GetData(), str.GetSize());

                x = 4.0 / 3.0 * (double)i;

                y = pulse->GetRawA(i);
                FChart->Add(0, x, y);

                y = pulse->GetRawB(i);
                FChart->Add(1, x, y);

                y = pulse->GetLowComp(i);
                FChart->Add(2, x, y);

                y = pulse->GetLowAmp(i);
                FChart->Add(3, x, y);

                y = pulse->GetHighAmp(i);
                FChart->Add(4, x, y);
            }
            FChart->Draw();
        }

        FPendPulse = 0;
        return TAnaBase::Add(pulse);
    }
    else
        return true;

}
