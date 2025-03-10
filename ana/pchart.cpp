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
# pchart.cpp
# Pulse chart class
#
########################################################################*/

#include <rdos.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "str.h"
#include "pchart.h"

/*##########################################################################
#
#   Name       : TPulseChart::TPulseChart
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseChart::TPulseChart(TGraphicDevice *vbe)
  : FAxisFont(15)
{
    int width = vbe->GetWidth();
    int height = vbe->GetHeight();

    FXAxis = new TLinXAxis(&FAxisFont);
    FXAxis->SetBackColor(0, 0, 0);
    FXAxis->SetForeColor(255, 255, 255);

    FYAxis = new TLinYAxis(&FAxisFont);
    FYAxis->SetBackColor(0, 0, 0);
    FYAxis->SetForeColor(255, 255, 255);

    FChart = new TChart(vbe, FXAxis, FYAxis);

    FChart->SetWindow(10, 10, width - 20, height - 20);
    FChart->SetBackColor(0, 0, 0);
    FChart->SetLineColor(0, 50, 200, 100);
    FChart->SetLineColor(1, 200, 50, 100);
    FChart->SetLineColor(2, 50, 100, 200);
    FChart->SetLineColor(3, 100, 50, 200);
    FChart->SetXAxis(-250.0, 250.0);
    FChart->SetYAxis(-2000, 2000);
}

/*##########################################################################
#
#   Name       : TPulseChart::~TPulseChart
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TPulseChart::~TPulseChart()
{
}
