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
# adcproc.h
# ADC proc class
#
########################################################################*/

#ifndef _ADCPROC_H
#define _ADCPROC_H

#include "thread.h"
#include "sigdev.h"
#include "section.h"
#include "file.h"

#define ANA_COUNT	512

struct TAnaEntry
{
    short int Amp;
    short int AmpError;
    short int PhaseError;
    short int Distance;
    int Freq;
};

struct TAnaData
{
    long long Ns;
    int Duration;
    int Freq;
    int Amp[2];
    int LevelError;
    int Count;
    struct TAnaEntry EntryArr[32];
};

class TAdcProc : public TThread
{
public:
    TAdcProc();
    virtual ~TAdcProc();

    struct TAnaData *Get();
    void Post();

protected:
    void HandleData(struct TAnaData *data);
    virtual void Execute();

    TFile FLogFile;

    int FReadIndex;
    int FWriteIndex;
    struct TAnaData *FDataArr[ANA_COUNT];

    TSection FSection;
    TSignalDevice FSigDev;

};

#endif
