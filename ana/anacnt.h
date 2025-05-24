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
# anacnt.h
# ADC ana count class
#
########################################################################*/

#ifndef _ANA_COUNT_H
#define _ANA_COUNT_H

#include "str.h"
#include "file.h"
#include "pulse.h"
#include "anabase.h"

class TAnaCount : public TAnaBase
{
public:
    TAnaCount(const char *path);
    virtual ~TAnaCount();

    virtual bool Check(TPulse *pulse);
    virtual bool Add(TPulse *pulse);

    int FDirCountArr[24];
    int FAltDirCountArr[24];
    int FDirAmpArr[24];
    int FAltDirAmpArr[24];

protected:
    void CreateDayFile(int year, int month, int day);

    int FDay;
    int FHour;
    int FMin;
    int FCount;
    int FFreqArr[11];
    int FAltFreqArr[11];

    bool FFirst;

    TString FPath;
    TFile *FCurrFile;
};

#endif
