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
# adcana.cpp
# ADC ana class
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
#include "adcana.h"

/*##########################################################################
#
#   Name       : TAnaBase::TAnaBase
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaBase::TAnaBase()
{
}

/*##########################################################################
#
#   Name       : TAnaBase::~TAnaBase
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaBase::~TAnaBase()
{
}

/*##########################################################################
#
#   Name       : TAnaCompleted::TAnaCompleted
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaCompleted::TAnaCompleted(TAdcAna *ana)
{
    FAna = ana;
}

/*##########################################################################
#
#   Name       : TAnaCompleted::~TAnaCompleted
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaCompleted::~TAnaCompleted()
{
}

/*##########################################################################
#
#   Name       : TAnaCompleted::Completed
#
#   Purpose....: Completed
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAnaCompleted::Completed(TAdcCore *core)
{
    FAna->Completed(core);
}

/*##########################################################################
#
#   Name       : TAnaCompleted::Done
#
#   Purpose....: Done
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAnaCompleted::Done(TPulse *pulse)
{
}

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
TAnaChart::TAnaChart(TGraphicDevice *vbe)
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
    FChart->SetXAxis(-400.0, 400.0);
    FChart->SetYAxis(-1000, 1000);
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
#   Name       : TAnaChart::Add
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAnaChart::Add(TPulse *pulse)
{
    int i;
    double x, y;

    FChart->Clear();

    for (i = -300; i <= 300; i++)
    {
        x = 4.0 / 3.0 * (double)i;

        y = pulse->GetRelRaw(i);
        FChart->Add(0, x, y);

        y = pulse->GetRelLow(i);
        FChart->Add(1, x, y);

        y = pulse->GetRelHigh(i);
        FChart->Add(2, x, y);

//        y = pulse->GetRelControl(i);
//        FChart->Add(3, x, y);
    }

    FChart->Draw();
}

/*##########################################################################
#
#   Name       : TAnaPower::TAnaPower
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaPower::TAnaPower(const char *filename)
 : FFile(filename, 0)
{
    int i;

    for (i = 0; i < 8000; i++)
    {
        FLowSum[i] = 0;
        FHighSum[i] = 0;
    }

    FCount = 0;
}

/*##########################################################################
#
#   Name       : TAnaPower::~TAnaPower
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaPower::~TAnaPower()
{
    int i;
    double val;
    TString str;

    if (FCount)
    {
        str = "Index; Low; High\r\n";
        FFile.Write(str.GetData(), str.GetSize());

        for (i = 0; i < 8000; i++)
        {
            str.printf("%d; ", i);
            FFile.Write(str.GetData(), str.GetSize());

            val = (double)FLowSum[i] / (double)FCount;
            val = sqrt(val);
            str.printf("%4.2Lf; ", val);
            FFile.Write(str.GetData(), str.GetSize());

            val = (double)FHighSum[i] / (double)FCount;
            val = sqrt(val);
            str.printf("%4.2Lf\r\n", val);
            FFile.Write(str.GetData(), str.GetSize());
        }
    }
}

/*##########################################################################
#
#   Name       : TAnaPower::Add
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAnaPower::Add(TPulse *pulse)
{
    int i;
    int val;

    for (i = 0; i < 8000; i++)
    {
        val = pulse->GetLow(i);
        FLowSum[i] += val * val;

        val = pulse->GetHigh(i);
        FHighSum[i] += val * val;
    }

    FCount++;
}

/*##########################################################################
#
#   Name       : TAnaRelPower::TAnaRelPower
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaRelPower::TAnaRelPower(const char *filename)
 : FFile(filename, 0)
{
    int i;

    FCount = 0;

    for (i = -1500; i <= 1500; i++)
    {
        FLowRelSum[i + 1500] = 0;
        FHighRelSum[i + 1500] = 0;
    }
}

/*##########################################################################
#
#   Name       : TAnaRelPower::~TAnaRelPower
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAnaRelPower::~TAnaRelPower()
{
    int i;
    double val;
    TString str;

    if (FCount)
    {
        str = "Index; Low; High\r\n";
        FFile.Write(str.GetData(), str.GetSize());

        for (i = -1500; i <= 1500; i++)
        {
            str.printf("%d; ", i);
            FFile.Write(str.GetData(), str.GetSize());

            val = (double)FLowRelSum[i + 1500] / (double)FCount;
            val = sqrt(val);
            str.printf("%4.2Lf; ", val);
            FFile.Write(str.GetData(), str.GetSize());

            val = (double)FHighRelSum[i + 1500] / (double)FCount;
            val = sqrt(val);
            str.printf("%4.2Lf\r\n", val);
            FFile.Write(str.GetData(), str.GetSize());
        }
    }
}

/*##########################################################################
#
#   Name       : TAnaRelPower::Add
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAnaRelPower::Add(TPulse *pulse)
{
    int i;
    int val;

    if (pulse->IsValidRel(-1500) && pulse->IsValidRel(1500))
    {
        for (i = -1500; i <= 1500; i++)
        {
            val = pulse->GetRelLow(i);
            FLowRelSum[i + 1500] += val * val;

            val = pulse->GetRelHigh(i);
            FHighRelSum[i + 1500] += val * val;
        }
        FCount++;
    }
}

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
TAnaSectPower::TAnaSectPower(const char *filename)
 : FFile(filename, 0)
{
    TString str;

    str = "L0; H0; C0; L1; H1; C1; L2; H2; C2; L3; H3; C3; L4; H4; C4; L5; H5; C5; L6; H6; C6; L7; H7; C7; L9; H8; C8; L9; H9; C9\r\n";
    FFile.Write(str.GetData(), str.GetSize());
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
void TAnaSectPower::Add(TPulse *pulse)
{
    int i;
    int ns;
    int count;
    int lsum;
    int hsum;
    int csum;
    int base;
    int ind;
    double val;
    TString str;

    for (ns = 0; ns < 10; ns++)
    {
        count = 0;
        lsum = 0;
        hsum = 0;
        csum = 0;
        base = 100 + 750 * ns;

        for (i = 0; i < 750; i++)
        {
            ind = i + base;

            val = pulse->GetLow(ind);
            lsum += val * val;

            val = pulse->GetHigh(ind);
            hsum += val * val;

            count++;
        }

        val = (double)lsum / (double)count;
        val = sqrt(val);
        str.printf("%4.2Lf; ", val);
        FFile.Write(str.GetData(), str.GetSize());

        val = (double)hsum / (double)count;
        val = sqrt(val);
        str.printf("%4.2Lf; ", val);
        FFile.Write(str.GetData(), str.GetSize());

        val = (double)csum / (double)count;
        val = sqrt(val);
        if (ns == 9)
            str.printf("%4.2Lf\r\n", val);
        else
            str.printf("%4.2Lf; ", val);
        FFile.Write(str.GetData(), str.GetSize());
    }
}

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
TAnaFreq::TAnaFreq(const char *filename)
 : FFile(filename, 0)
{
    int i;
    TString str;

    str = "F; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = -8; i < 0; i++)
    {
        str.printf("An%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "A0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        str.printf("Ap%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -8; i < 0; i++)
    {
        str.printf("Pn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "P0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        str.printf("Pp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -8; i < 0; i++)
    {
        str.printf("En%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "E0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        str.printf("Ep%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "RF; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = -8; i < 0; i++)
    {
        str.printf("RAn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "RA0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        str.printf("RAp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -8; i < 0; i++)
    {
        str.printf("RPn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "RP0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        str.printf("RPp%d; ", i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    for (i = -8; i < 0; i++)
    {
        str.printf("REn%d; ", -i);
        FFile.Write(str.GetData(), str.GetSize());
    }

    str = "RE0; ";
    FFile.Write(str.GetData(), str.GetSize());

    for (i = 1; i <= 8; i++)
    {
        if (i == 8)
            str.printf("REp%d\r\n", i);
        else
            str.printf("REp%d; ", i);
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
#   Name       : TAnaFreq::Add
#
#   Purpose....: Add data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAnaFreq::Add(TPulse *pulse)
{
    int ival;
    double val;
    double max;
    TString str;
    int i;
    bool use = true;

    if (!pulse->GetLowFreq())
        use = false;

    if (!pulse->GetRawLowFreq())
        use = false;

    if (pulse->GetLowFreq() >= 50000000)
        use = false;

    if (use)
    {
        max = 1.2 * (double)pulse->GetRawLowAmp(0);
        for (i = -8; i <= 8; i++)
        {
            val = (double)pulse->GetRawLowAmp(i);
            if (val > max)
                use = false;
        }
    }

    if (use)
    {
        ival = pulse->GetLowFreq();
        val = (double)ival / 1000000.0;
        str.printf("%4.3Lf; ", val);
        FFile.Write(str.GetData(), str.GetSize());

        max = (double)pulse->GetLowAmp(0);
        for (i = -8; i <= 8; i++)
        {
            val = (double)pulse->GetLowAmp(i);
            str.printf("%4.3Lf; ", val / max);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -8; i <= 8; i++)
        {
            val = 360.0 * pulse->GetLowPhase(i);
            str.printf("%4.1Lf; ", val);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -8; i <= 8; i++)
        {
            ival = pulse->GetLowError(i);
            str.printf("%d; ", ival);
            FFile.Write(str.GetData(), str.GetSize());
        }

        ival = pulse->GetRawLowFreq();
        val = (double)ival / 1000000.0;
        str.printf("%4.2Lf; ", val);
        FFile.Write(str.GetData(), str.GetSize());

        max = (double)pulse->GetRawLowAmp(0);
        for (i = -8; i <= 8; i++)
        {
            val = (double)pulse->GetRawLowAmp(i);
            str.printf("%4.3Lf; ", val / max);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -8; i <= 8; i++)
        {
            val = 360.0 * pulse->GetRawLowPhase(i);
            str.printf("%4.1Lf; ", val);
            FFile.Write(str.GetData(), str.GetSize());
        }

        for (i = -8; i <= 8; i++)
        {
            ival = pulse->GetRawLowError(i);
            if (i == 8)
                str.printf("%d\r\n", ival);
            else
                str.printf("%d; ", ival);
            FFile.Write(str.GetData(), str.GetSize());
        }
    }
}

/*##########################################################################
#
#   Name       : TAdcAna::TAdcAna
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAna::TAdcAna(int device)
  : FSection("Ana Sect")
{
    int i;

    FDevice = device;
    FFreeBitmap = 0;

    for (i = 0; i < 32; i++)
        FCoreArr[i] = 0;
}

/*##########################################################################
#
#   Name       : TAdcAna::~TAdcAna
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TAdcAna::~TAdcAna()
{
}

/*##########################################################################
#
#   Name       : TAdcAna::StartUp
#
#   Purpose....: Start channel
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::StartUp(int StartFreq, int Incr, int Periods)
{
    int i;
    int freq;

    FStartFreq = StartFreq;
    FIncrFreq = Incr;

    for (i = 0; i < 11; i++)
    {
        freq = StartFreq + i * Incr;
        FTimeArr[i] = RdosConfigAdcChannel(FDevice, i, freq, Periods);
    }

    Start("Adc IRQ", 0x4000);
}

/*##########################################################################
#
#   Name       : TAdcAna::Add
#
#   Purpose....: Add core
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Add(TAdcCore *core)
{
    int index = core->GetIndex();

    FCoreArr[index] = core;
    core->StartUp();

    FSection.Enter();
    FFreeBitmap |= 1 << index;
    FSection.Leave();
}

/*##########################################################################
#
#   Name       : TAdcAna::Completed
#
#   Purpose....: Analysis completed
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Completed(TAdcCore *core)
{
    int index = core->GetIndex();
    int bit = 1 << index;

    FSection.Enter();
    FFreeBitmap &= ~bit;
    FSection.Leave();
}

/*##########################################################################
#
#   Name       : TAdcAna::Execute
#
#   Purpose....: Execute
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::Execute()
{
    TPulse *pulse;
    struct TFilterData *data;
    int count = 0;

    TVideoGraphicDevice vbe(32, 1920, 1080);

//    TAnaChart *chart = new TAnaChart(&vbe);

//    TAnaPower *power = new TAnaPower("power.csv");
//    TAnaRelPower *relpower = new TAnaRelPower("rpower.csv");
//    TAnaSectPower *sectpower = new TAnaSectPower("spower.csv");
    TAnaFreq *freq = new TAnaFreq("freq.csv");

    RdosMoveToNewCore();

    RdosStartAdcFreq(0);

    while (count < 200000)
    {
        data = (struct TFilterData *)RdosReadAdcFreq(FDevice);

        pulse = new TPulse(data, FStartFreq, FIncrFreq);
        pulse->Filter();

//        chart->Add(pulse);
//        RdosWaitMilli(4500);

//        power->Add(pulse);
//       relpower->Add(pulse);
        freq->Add(pulse);
//        sectpower->Add(pulse);

        delete pulse;

        count++;
        if ((count % 10000) == 0)
            printf("%d\r\n", count);
    }

//    delete chart;
//    delete power;
//    delete relpower;
    delete freq;
//    delete sectpower;

}

