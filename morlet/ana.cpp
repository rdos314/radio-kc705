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
# signal.cpp
# Signal analysator
#
########################################################################*/

#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "rdos.h"
#include "videodev.h"
#include "anacnt.h"
#include "anachart.h"
#include "anafreq.h"
#include "basic.h"
#include "input.h"
#include "handler.h"
#include "sin.h"
#define PI 3.1415926373

#define DISTANCE      1.2
#define ANGLE          330.0

#define LOW_FREQ        46.0
#define LOW_NARROW_LIMIT 100
#define LOW_WIDE_LIMIT   250
#define LOW_NARROW         3
#define LOW_WIDE           3

#define HIGH_FREQ      191.0
#define HIGH_LIMIT        25
#define HIGH_WIDE         20

/*##########################################################################
#
#   Name       : CreateSignal
#
#   Purpose....: Create signal
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void CreateSignal(int *data, double phase)
{
    int i;
    double val;
    double rel;
    double p;
    double d;
    double pd;
    double a;
    int incr;
    double ph;
    double dh;
    double ah;

    val = 46.367 / 750.0;
    val = val * (double)0x100000000L;
    incr = (int)(val + 0.5);

    rel = phase;

    while (rel > 0.5)
        rel -= 1.0;

    p = 2.0 * rel * PI;
    pd = 0.0;

    a = 50.0;

    rel = (double)incr / (double)0x100000000L;
    d = 2.0 * rel * PI;

//    val = 186.367 / 750.0;
    val = 42.5 / 750.0;
    val = val * (double)0x100000000L;
    incr = (int)(val + 0.5);

    rel = phase;

    while (rel > 0.5)
        rel -= 1.0;

    ph = 2.0 * rel * PI;

    rel = (double)incr / (double)0x100000000L;
    dh = 2.0 * rel * PI;

    ah = 75.0;

    for (i = 0; i < 8200; i++)
    {
        val = a * sin(p + pd) + ah * sin(ph);
        data[i] = (int)(val + 0.5);
        p += d;
        ph += dh;

//        if (i > 3580 && i < 3780)
//            pd += 0.01;

//        if (i > 3780 && i < 3980)
//            pd -= 0.01;

        if (i > 3500 && i < 3700)
            a += 0.56;

        if (i > 3700 && i < 4100)
            a -= 0.32;

        if (i > 3600 && i < 3800)
            ah += 0.78;

        if (i > 3800 && i < 4300)
            ah -= 0.35;

    }
}

/*##########################################################################
#
#   Name       : TestSin
#
#   Purpose....: Test sin functions
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TestSin()
{
    int *dataA;
    int *dataB;
    TPulse *pulse;
    double phaseA = 0.0;
    double phaseB = 0.0;
    int i;

    dataA = new int[8200];
    dataB = new int[8200];

    for (i = 0; i < 16; i++)
    {
        CreateSignal(dataA, phaseA);
        CreateSignal(dataB, phaseB);

//        pulse = new TPulseTest(dataA, dataB, 45000000);
//        pulse->Filter();
        delete pulse;

        phaseA += 0.1;
//        phaseB += 0.1;
    }

    delete dataA;
    delete dataB;
}

/*##########################################################################
#
#   Name       : main
#
#   Purpose....:
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int main(int argc, char **argv)
{
    TAdcHandler handler(0);
    TAdcInput inp(0, &handler);
    TGraphicDevice *vbe;
    long ip;

    inp.SetupDirection(DISTANCE, ANGLE);

    ip = RdosNameToIp("pool.ntp.org");
    if (ip)
        RdosSyncTime(ip);

//    TestSin();

    vbe = new TVideoGraphicDevice(32, 1920, 1080);
    TAnaChart *chart = new TAnaChart(vbe, 500, 2500);
    handler.Add(chart);

//     TAnaPos *pos = new TAnaPos("pos.csv");
//     handler.Add(pos);

//    TAnaPower *power = new TAnaPower("power.csv");
//    TAnaRelPower *relpower = new TAnaRelPower("rpower.csv");

//     TAnaBasic *basic = new TAnaBasic("basic.csv", 1000000);
//     handler.Add(basic);

//    TAnaSectPower *sectpower = new TAnaSectPower("spower.csv", 250000);
//    handler.Add(sectpower);

//    TAnaFreq *freq = new TAnaFreq("freq.csv", 25000);
//    handler.Add(freq);

    RdosSetAdcAmpLimit(0, LOW_WIDE_LIMIT);
    RdosSetAdcPhaseLimit(0, 3500);
    RdosSetAdcChannels(0, 3);

    handler.StartUp(30);

    inp.StartUp(LOW_FREQ, LOW_NARROW, LOW_WIDE, LOW_NARROW_LIMIT, LOW_WIDE_LIMIT, HIGH_FREQ, HIGH_WIDE, HIGH_LIMIT);

    for(;;)
        RdosWaitMilli(500);
}
