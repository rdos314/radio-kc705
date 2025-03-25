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
# relpow.h
# ADC ana rel power class
#
########################################################################*/

#ifndef _ANA_REL_POWER_H
#define _ANA_REL_POWER_H

#include "file.h"
#include "anabase.h"
#include "pulse.h"

class TAnaRelPower : public TAnaBase
{
public:
    TAnaRelPower(const char *filename, int count);
    virtual ~TAnaRelPower();

    virtual bool Add(TPulse *pulse);

protected:
    TFile FFile;
    int FCount;
    long long FLowRelSum[3001];
    long long FHighRelSum[3001];
};

#endif
