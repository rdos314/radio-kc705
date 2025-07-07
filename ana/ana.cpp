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
#include "sectpow.h"
#include "basic.h"
#include "input.h"
#include "handler.h"
#include "sin.h"
#include "pos.h"

#define PI 3.1415926373

#define DISTANCE      1.2
#define ANGLE          330.0

#define LOW_START   40000000
#define LOW_INCR     1000000
#define LOW_LIMIT       1500
#define LOW_PERIODS       20

#define HIGH_START 183000000
#define HIGH_INCR    1000000
#define HIGH_LIMIT        25
#define HIGH_PERIODS     150

#define USE_COUNT   1
//#define USE_HIGH    1
#define USE_BOTH       1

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

    a = 150.0;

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

        pulse = new TPulseTest(dataA, dataB, 45000000);
        pulse->Filter();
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

    TestSin();

#ifdef USE_COUNT

     TAnaCount *cnt = new TAnaCount("c:/count");
     handler.Add(cnt);

#ifdef USE_HIGH

    RdosSetAdcAmpLimit(0, HIGH_LIMIT);
    RdosSetAdcPhaseLimit(0, 7000);
    RdosSetAdcChannels(0, 3);

    handler.StartUp(30);
    inp.StartCount(HIGH_START, HIGH_INCR, HIGH_LIMIT, HIGH_PERIODS);

#else
    RdosSetAdcAmpLimit(0, LOW_LIMIT);
    RdosSetAdcPhaseLimit(0, 3500);
    RdosSetAdcChannels(0, 3);

    handler.StartUp(30);

#ifdef USE_BOTH
    inp.StartCountBoth(LOW_START, LOW_INCR, LOW_LIMIT, HIGH_START, HIGH_INCR, HIGH_LIMIT, LOW_PERIODS);
#else
    inp.StartCount(LOW_START, LOW_INCR, LOW_LIMIT, LOW_PERIODS);
#endif
#endif

#else

//    vbe = new TVideoGraphicDevice(32, 1920, 1080);
//    TAnaChart *chart = new TAnaChart(vbe, 500, 2500);
//    handler.Add(chart);

//     TAnaPos *pos = new TAnaPos("pos.csv");
//     handler.Add(pos);

//    TAnaPower *power = new TAnaPower("power.csv");
//    TAnaRelPower *relpower = new TAnaRelPower("rpower.csv");

     TAnaBasic *basic = new TAnaBasic("basic.csv", 1000000);
     handler.Add(basic);

//    TAnaSectPower *sectpower = new TAnaSectPower("spower.csv", 250000);
//    handler.Add(sectpower);

//    TAnaFreq *freq = new TAnaFreq("freq.csv", 25000);
//    handler.Add(freq);

#ifdef USE_HIGH
    RdosSetAdcAmpLimit(0, HIGH_LIMIT);
    RdosSetAdcPhaseLimit(0, 7000);
    RdosSetAdcChannels(0, 3);

    handler.StartUp(30);
    inp.StartHigh(HIGH_START, HIGH_INCR, HIGH_LIMIT, HIGH_PERIODS);

#else
    RdosSetAdcAmpLimit(0, LOW_LIMIT);
    RdosSetAdcPhaseLimit(0, 3500);
    RdosSetAdcChannels(0, 3);

    handler.StartUp(30);

#ifdef USE_BOTH
    inp.StartBoth(LOW_START, LOW_INCR, LOW_LIMIT, HIGH_START, HIGH_INCR, HIGH_LIMIT, LOW_PERIODS);
#else
    inp.StartLow(LOW_START, LOW_INCR, LOW_LIMIT, LOW_PERIODS);
#endif
#endif
#endif

    for(;;)
        RdosWaitMilli(500);
}
