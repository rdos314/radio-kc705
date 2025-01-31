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
#include "adcana.h"

struct TFilterEntry
{
    short int Amp[2];
    short int Phase[2];
    short int Level;
    short int PhaseDiff;
};

struct TFilterData
{
    long long Time;
    short int SizeArr[11];
    short int LevelArr[11];
    struct TFilterEntry *EntryArr[11];
};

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

    FPeriods = Periods;

    for (i = 0; i < 11; i++)
    {
        freq = StartFreq + i * Incr;
        FFreqArr[i] = freq;
        RdosConfigAdcChannel(FDevice, i, freq, Periods);
    }

    Start("Adc IRQ", 0x4000);
}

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
int TAdcAna::GetOptChan(short int amp[11])
{
    int i;
    short int max_val = amp[0];
    int max_ind = 0;

    for (i = 1; i < 11; i++)
    {
        if (amp[i] > max_val)
        {
            max_ind = i;
            max_val = amp[i];
        }
    }

    if (max_val)
        return max_ind;
    else
        return -1;
}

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
int TAdcAna::GetPhase(struct TFilterEntry *arr, short int count)
{
    int i;
    int sum = 0;

    for (i = 0; i < count; i++)
        sum += arr[i].Phase[0] + arr[i].Phase[1];

    return sum / 2 / count;    
}

/*##########################################################################
#
#   Name       : TAdcAna::HandleData
#
#   Purpose....: Handle data
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TAdcAna::HandleData(struct TFilterData *data)
{
    short int amp[11];
    int phase; 
    int chan;
    int low_phase;
    int high_phase;

    memcpy(amp, data->LevelArr, 2 * 11);
    chan = GetOptChan(amp);

    if (chan >= 0)
    {
        phase = GetPhase(data->EntryArr[chan], data->SizeArr[chan]);
        switch (chan)
        {
            case 0:
                low_phase = phase;
                high_phase = GetPhase(data->EntryArr[1], data->SizeArr[1]);
                break;

            case 10:
                chan--;
                high_phase = phase;
                low_phase = GetPhase(data->EntryArr[9], data->SizeArr[9]);
                break;

            default:
                if (phase > 0)
                {
                    low_phase = phase;
                    high_phase = GetPhase(data->EntryArr[chan + 1], data->SizeArr[chan + 1]);
                }
                else
                {
                    chan--;
                    high_phase = phase;
                    low_phase = GetPhase(data->EntryArr[chan], data->SizeArr[chan]);
                }
                break;
        }
    }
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
    struct TFilterData *data;

    RdosMoveToNewCore();

    RdosStartAdcFreq(0);

    for (;;)
    {
        data = (struct TFilterData *)RdosReadAdcFreq(FDevice);
        HandleData(data);
    }

}
