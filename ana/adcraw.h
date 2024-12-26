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
# adcraw.h
# ADC raw class
#
########################################################################*/

#ifndef _ADCRAW_H
#define _ADCRAW_H

#include "thread.h"
#include "sigdev.h"

struct TPolar
{
    short int SinVal;
    short int CosVal;
};

struct TAdcData
{
    short int Amp[2];
    short int Phase[2];
    struct TPolar Polar[2];
};

class TAdcAnaChan;

class TAdcRawThread : public TThread
{
public:
    TAdcRawThread(int chan);
    ~TAdcRawThread();

    void Run(int handle, TAdcAnaChan *ana);

protected:
    virtual void Execute();

    int FChan;
    int FHandle;

    long long FTimePos;

    TAdcAnaChan *FAna;

    TSignalDevice FSignal;
};

#endif
