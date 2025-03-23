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
{
    FDevice = device;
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


// this is only here for reference!


/*##########################################################################
#
#   Name       : TAdcAna::HandleBase
#
#   Purpose....: Handle base data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
void TAdcAna::HandleBase(struct TFilterData *indata, struct TAdcRawData *outdata)
{
    int chan;
    int count;
    int size;
    int i;
    int base_time;
    int rel_time;
    struct TFilterEntry *e;
    struct TAdcRawEntry *d = outdata->EntryArr;

    outdata->Ns = indata->Time * 16 / 3;

    for (chan = 0; chan < 11; chan++)
    {
        base_time = indata->TimeArr[chan] * 16 / 3;
        count = indata->SizeArr[chan];
        e = indata->EntryArr[chan];
        size = 0;

        outdata->EntryPtr[chan] = d;

        for (i = 0; i < count; i++)
        {
            rel_time = base_time + (2 * i * FTimeArr[chan]) / 3;

            if (rel_time >= 0)
            {
                if (e->Amp[0] >= FCutOff || e->Amp[1] >= FCutOff)
                {
                    memcpy(&d->Data, e, sizeof(struct TFilterEntry));
                    d->DiffTime = rel_time;
                    d++;
                    size++;
                }
            }
            e++;
        }

        d++;
        outdata->SizeArr[chan] = size;
    }
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::HandleExt
#
#   Purpose....: Handle ext data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
void TAdcAna::HandleExt(struct TFilterData *indata, struct TAdcRawData *outdata)
{
    int chan;
    int count;
    int base_time;
    int diff_time;
    struct TFilterEntry *e;
    struct TAdcRawEntry *d;

    for (chan = 0; chan < 11; chan++)
    {
        base_time = indata->TimeArr[chan] * 16 / 3;
        count = indata->SizeArr[chan];

        if (count)
        {
            if (base_time < 0)
            {
                e = indata->EntryArr[chan];

                if (e->Amp[0] >= FCutOff || e->Amp[1] >= FCutOff)
                {
                    d = outdata->EntryPtr[chan];
                    d += outdata->SizeArr[chan];

                    memcpy(&d->Data, e, sizeof(struct TFilterEntry));
                    diff_time = (int)(indata->Time * 16 / 3 - outdata->Ns);
                    d->DiffTime = diff_time + base_time;
                    outdata->SizeArr[chan]++;
                }
            }
        }
    }
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::CheckPost
#
#   Purpose....: Check for post
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
struct TAdcRawData *TAdcAna::CheckPost(struct TAdcRawData *outdata)
{
    int i;
    int count = 0;
    struct TAdcRawData *res = outdata;

    for (i = 0; i < 11; i++)
        if (outdata->SizeArr[i])
            count++;

    if (count >= 3)
    {
       FRaw->Post();
       res = FRaw->Get();
    }

    return res;
}

*/

/*##########################################################################
#
#   Name       : TAdcAna::GetPhase
#
#   Purpose....: Get phase
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
int TAdcAna::GetPhase(int chan, struct TFilterData *data)
{
    int i;
    int sum = 0;
    int count = data->SizeArr[chan];
    struct TFilterEntry *e = data->EntryArr[chan];


    for (i = 0; i < count; i++)
    {
        sum += e->Phase[0] + e->Phase[1];
        e++;
    }

    return sum / 2 / count;
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::GetMultiPhase
#
#   Purpose....: Get phase, multiperiod compensation
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
int TAdcAna::GetMultiPhase(int chan, struct TFilterData *data)
{
    int i;
    int sum = 0;
    int count = data->SizeArr[chan];
    struct TFilterEntry *e = data->EntryArr[chan];
    int rphase = e->Phase[0];
    int phase;
    int diff;

    for (i = 0; i < count; i++)
    {
        phase = e->Phase[0];
        diff = phase - rphase;
        if (diff > 32768)
            phase -= 65536;

        if (diff < -32768)
            phase += 65536;

        sum += phase;

        phase = e->Phase[1];
        diff = phase - rphase;
        if (diff > 32768)
            phase -= 65536;

        if (diff < -32768)
            phase += 65536;

        sum += phase;

        e++;
    }

    return sum / 2 / count;
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::GetOptChan
#
#   Purpose....: Get best chan
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
bool TAdcAna::GetOptChan(struct TFilterData *data)
{
    int i;
    int phase;
    int low_phase;
    int high_phase;
    long double val;
    long double low_val;
    long double high_val;
    long double base_freq;
    long double freq;
    int chan;
    short int *amp_ptr = data->LevelArr;
    short int max_val = *amp_ptr;

    chan = 0;

    for (i = 1; i < 11; i++)
    {
        amp_ptr++;

        if (*amp_ptr > max_val)
        {
            chan = i;
            max_val = *amp_ptr;
        }
    }

    if (max_val)
    {
        switch (chan)
        {
            case 0:
                low_phase = GetPhase(0, data);
                high_phase = GetPhase(1, data);
                break;

            case 10:
                chan = 9;
                low_phase = GetPhase(9, data);
                high_phase = GetPhase(10, data);
                break;

            default:
                phase = GetPhase(chan, data);
                if (phase > 0)
                {
                    low_phase = phase;
                    high_phase = GetPhase(chan + 1, data);
                }
                else
                {
                    chan--;
                    high_phase = phase;
                    low_phase = GetPhase(chan, data);
                }
                break;
        }

        base_freq = (long double)FFreqArr[chan];
        low_val = (long double)low_phase * FDrift;
        low_val = low_val * base_freq;

        high_val = (long double)high_phase * FDrift;
        high_val = FChanDiff + high_val * (base_freq + FChanDiff);

        freq = base_freq + (low_val + high_val) / 2.0;

        val = (freq - FStartFreq) / FChanDiff;
        FOptChan = (int)(val + 0.5);

        FCurrFreq = (int)freq;

        if (FOptChan >= 0 && FOptChan <= 10)
            return true;
        else
            return false;
    }
    else
        return false;
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::GetMultiOptChan
#
#   Purpose....: Get best chan, multiperiod compensation

#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
bool TAdcAna::GetMultiOptChan(struct TFilterData *data)
{
    int i;
    int j;
    bool done;
    int phase;
    int low_phase;
    int high_phase;
    long double val;
    long double low_val;
    long double high_val;
    long double v1, v2;
    long double base_freq;
    long double freq;
    int chan;
    short int *amp_ptr = data->LevelArr;
    short int max_val = *amp_ptr;

    chan = 0;

    for (i = 1; i < 11; i++)
    {
        amp_ptr++;

        if (*amp_ptr > max_val)
        {
            chan = i;
            max_val = *amp_ptr;
        }
    }

    if (max_val)
    {
        switch (chan)
        {
            case 0:
                low_phase = GetMultiPhase(0, data);
                high_phase = GetMultiPhase(1, data);
                break;

            case 10:
                chan = 9;
                low_phase = GetMultiPhase(9, data);
                high_phase = GetMultiPhase(10, data);
                break;

            default:
                if (data->LevelArr[chan + 1] < data->LevelArr[chan - 1])
                    chan--;

                low_phase = GetMultiPhase(chan, data);
                high_phase = GetMultiPhase(chan + 1, data);
                break;
        }

        base_freq = (long double)FFreqArr[chan];
        low_val = (long double)low_phase * FDrift;
        high_val = (long double)high_phase * FDrift;

        done = false;
        for (i = 0; i <= 10 && !done; i++)
        {
            for (j = 0; j <= 10 && !done; j++)
            {
                v1 = low_val + (long double)(i << 16) * FDrift;
                v1 = v1 * base_freq;
                v2 = high_val + (long double)(j << 16) * FDrift;
                v2 = FChanDiff + v2 * (base_freq + FChanDiff);

                if (v2 > v1)
                    val = v2 - v1;
                else
                    val = v1 - v2;

                if (val < FChanDiff)
                    done = true;
            }
        }

        if (done)
        {
            freq = base_freq + (v1 + v2) / 2.0;

            val = (freq - FStartFreq) / FChanDiff;
            FOptChan = (int)(val + 0.5);

            FCurrFreq = (int)freq;

            if (FOptChan >= 0 && FOptChan <= 10)
                return true;
            else
                return false;
        }
        else
            return false;
    }
    else

        return false;
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::CalcRelAmp
#
#   Purpose....: Calc rel amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
long double TAdcAna::CalcRelAmp(int chan)
{

    long double q;
    long double f = (long double)chan * FChanDiff + FStartFreq;

    q = FSdFact * (f - (long double)FCurrFreq) / f;
    q = exp(-q*q);
    return q;


    return 0;
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::CalcAmp
#
#   Purpose....: Calc amp
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
bool TAdcAna::CalcAmp(struct TFilterData *data)
{
    int chan;
    int amp;
    int diff;
    int sum = 0;
    int i;
    int count;
    struct TFilterEntry *e;
    int a_sum = 0;
    int b_sum = 0;
    long double arr[11];
    long double conv;
    long double level;
    short int *level_ptr;

    for (chan = 0; chan < 11; chan++)
        arr[chan] = CalcRelAmp(chan);

    chan = FOptChan;
    level = (long double)data->LevelArr[chan];
    conv = 1.0 / arr[chan];
    FCurrAmpComp = conv;
    conv = level * conv;
    level_ptr = data->LevelArr;

    for (chan = 0; chan < 11; chan++)
    {
        amp = (int)(conv * arr[chan]);
        diff = *level_ptr - (short int)(amp + 0.5);
        if (diff > 0)
            *level_ptr = diff;
        else
            *level_ptr = 0;

        sum += diff * diff;

        level_ptr++;
    }

    sum = sum / 11;
    FLevelError = (int)sqrt(sum);

    count = data->SizeArr[FOptChan];
    e = data->EntryArr[FOptChan];

    for (i = 0; i < count; i++)
    {
        a_sum += e->Amp[0];
        b_sum += e->Amp[1];
        e++;
    }

    FCurrAmp[0] = a_sum / count;
    FCurrAmp[1] = b_sum / count;

    sum = (a_sum + b_sum) / 2 / count;

    if (sum / FLevelError < 2)
        return false;

    if (a_sum > 10 * b_sum || b_sum > 10 * a_sum)
        return false;
    else

        return true;
}
*/

/*##########################################################################
#
#   Name       : TAdcAna::FillUpData
#
#   Purpose....: Fill up data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
/*
void TAdcAna::FillUpData(struct TFilterData *indata)
{

    struct TAnaData *outdata = FCurrAna;
    struct TFilterEntry *ein;
    struct TAnaEntry *eout;
    int i;
    int count;
    long double freq;
    long double base_freq;
    long double val;
    long double rel;
    long double comp;
    long double amp_fact;
    long double phase_fact;
    bool a_top;

    outdata->Ns = indata->Time * 16 / 3;
    outdata->Freq = FCurrFreq;
    outdata->LevelError = FLevelError;

    val = (long double)FCurrAmp[0] * FCurrAmpComp;
    outdata->Amp[0] = (short int)(val + 0.5);

    val = (long double)FCurrAmp[1] * FCurrAmpComp;
    outdata->Amp[1] = (short int)(val + 0.5);

    count = indata->SizeArr[FOptChan];
    ein = indata->EntryArr[FOptChan];
    eout = outdata->EntryArr;
    base_freq = (long double)FFreqArr[FOptChan];

    outdata->Count = count;

    if (FCurrAmp[0] > FCurrAmp[1])
    {
        rel = (long double)FCurrAmp[1] / (long double)FCurrAmp[0];
        a_top = true;
    }
    else
    {
        rel = (long double)FCurrAmp[0] / (long double)FCurrAmp[1];
        a_top = false;
    }

    comp = 1.0 / (1.0 + rel);
    amp_fact = comp * FCurrAmpComp;
    phase_fact = comp * FDrift * base_freq;

    for (i = 0; i < count; i++)
    {
        val = (long double)(ein->Amp[0] + ein->Amp[1]) * amp_fact;
        eout->Amp = (short int)(val + 0.5);

        eout->AmpError = ein->Amp[1] - ein->Amp[0];

        freq = (long double)ein->Phase[0] * phase_fact;
        freq += base_freq;
        eout->Freq[0] = (int)(freq + 0.5);

        freq = (long double)ein->Phase[1] * phase_fact;
        freq += base_freq;
        eout->Freq[1] = (int)(freq + 0.5);

        val = (long double)ein->PhaseDiff / 65536.0;
        val = val / freq;
        val = SPEED_OF_LIGHT * val * 1000.0;
        eout->Distance = (short int)(val + 0.5);

        ein++;
        eout++;
    }

    FPendAna = outdata;
    FCurrAna = 0;

}
*/
