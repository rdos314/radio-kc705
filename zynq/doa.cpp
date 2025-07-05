#include <stdio.h>
#include <math.h>

#define PI 3.141592653589793
#define DEG2RAD (PI / 180.0)
#define RAD2DEG (180.0 / PI)
#define SPEED_OF_LIGHT 299792458.0 // m/s
#define SHADOW_LIMIT   0.4

#define MAX_DIFF    0.1

class TMorlet
{
public:
    TMorlet(double f, double fs, int periods);
    ~TMorlet();

    int Calc(int *base);
    double GetPhaseDiff();

    void SetupFreq();
    double GetFreq();

protected:
    double FSampleFreq;
    double FCurrPhase;
    double FPhaseDiff;
    double FBasePhase;
    int FWraps;
    int FCount;
    int FSize;
    double FScale;
    int *FCosArr;
    int *FSinArr;
};

/*##########################################################################
#
#   Name       : TMorlet::TMorlet
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TMorlet::TMorlet(double f, double fs, int periods)
{
    int p;
    int size;
    int ival;
    long long lval;
    double dval;
    double rho;
    double mult;
    double gaus;
    double incr = 2.0 * PI * f / fs;
    double sum = 0.0;
    double norm;
    double i, r;

    dval = (double)periods * fs / f;
    size = (int)(dval + 0.5);
    if ((size % 2) == 0)
        size++;

    FSize = size / 2;

    rho = (double)periods / incr;
    mult = -0.5 / rho / rho;

    FCosArr = new int[FSize];
    FSinArr = new int[FSize];

    for (p = 0; p < FSize; p++)
    {
        dval = (double)(p + 1);
        gaus = exp(mult * dval * dval);
        r = gaus * cos(dval * incr);
        if (r >= 0.0)
            ival = (int)(262144.0 * r + 0.5);
        else
            ival = -(int)(-262144.0 * r + 0.5);

        FCosArr[p] = ival;
        sum += r * r;

        i = gaus * sin(dval * incr);
        if (i >= 0.0)
            ival = (int)(262144.0 * i + 0.5);
        else
            ival = -(int)(-262144.0 * i + 0.5);

        FSinArr[p] = ival;
        sum += i * i;
    }

    FScale = sqrt(2.0) / (1.0 + 2.0 * sum);
    FSampleFreq = fs;
    FPhaseDiff = 0.0;
    FCurrPhase = 0.0;
    FWraps = 0;
    FCount = 0;
}

/*##########################################################################
#
#   Name       : TMorlet::~TMorlet
#
#   Purpose....: Destructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
TMorlet::~TMorlet()
{
    delete FCosArr;
    delete FSinArr;
}

/*##########################################################################
#
#   Name       : TMorlet::Calc
#
#   Purpose....: Constructor
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
int TMorlet::Calc(int *base)
{
    int p;
    long long r;
    long long i = 0;
    int ival;
    int pos, neg;
    bool wrap;
    double val;
    double dr, di;

    r = base[0];
    r = r << 18;

    for (p = 0; p < FSize; p++)
    {
        pos = base[1 + p];
        neg = base[-1 - p];
        ival = (pos + neg) * FCosArr[p];
        r += ival;

        ival = (neg - pos) * FSinArr[p];
        i += ival;
    }

    dr = (double)r / 262144.0;
    di = (double)i / 262144.0 ;

    val = atan2(di, dr) / 2.0 / PI;

    if (val < 0.0 && FCurrPhase > 0.0)
        wrap = true;
    else
        wrap = false;

    FPhaseDiff = val - FCurrPhase;
    FCurrPhase = val;

    if (wrap)
    {
        FWraps++;
        FPhaseDiff += 1.0;
    }

    FCount++;

    val = dr * dr + di * di;
    val = FScale * sqrt(val);
    return (int)(val + 0.5);
}

/*##########################################################################
#
#   Name       : TMorlet::GetPhaseDiff
#
#   Purpose....: Get phase difference
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TMorlet::GetPhaseDiff()
{
    return FPhaseDiff;
}

/*##########################################################################
#
#   Name       : TMorlet::SetupFreq
#
#   Purpose....: Setup freq estimation
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
void TMorlet::SetupFreq()
{
    FBasePhase = FCurrPhase;
    FWraps = 0;
    FCount = 0;
}

/*##########################################################################
#
#   Name       : TMorlet::GetFreq
#
#   Purpose....: Get freq
#
#   In params..: *
#   Out params.: *
#   Returns....: *
#
##########################################################################*/
double TMorlet::GetFreq()
{
    double ph;

    if (FCount)
    {
        ph = FCurrPhase - FBasePhase + (double)FWraps;
        return ph / (double)FCount * FSampleFreq;
    }
    else
        return 0.0;
}


struct Vec2
{
    double x, y;
    double dot(const Vec2& other) const;
};

double vec2_dot(Vec2 a, Vec2 b)
{
    return a.x * b.x + a.y * b.y;
}

Vec2 compass_to_vector(double compass_deg, double antenna_distance)
{
    Vec2 v;
    double angle_rad = compass_deg * DEG2RAD;
    v.x = antenna_distance * sin(angle_rad);
    v.y = antenna_distance * cos(angle_rad);
    return v;
}


double CalcDoA(double wave_pos[3], double antenna_distance, double delay[3])
{
    double val;
    double ax[3];
    double ay[3];
    double cx, cy;
    int i;
    double score;
    int far_ind;
    int near_ind;
    int use_ind;
    double far_diff;
    double near_diff;
    double diff;
    double dir;
    bool use_near;

    val = wave_pos[0];
    score = val;
    near_ind = 0;

    for (i = 1; i < 3; i++)
    {
        val = wave_pos[i];

        if (val < score)
        {
            score = val;
            near_ind = i;
        }
    }

    val = wave_pos[0];
    score = val;
    far_ind = 0;

    for (i = 1; i < 3; i++)
    {
        val = wave_pos[i];

        if (val > score)
        {
            score = val;
            far_ind = i;
        }
    }

    switch (far_ind)
    {
        case 0:
            far_diff = wave_pos[1] - wave_pos[2];
            break;

        case 1:
            far_diff = wave_pos[2] - wave_pos[0];
            break;

        case 2:
            far_diff = wave_pos[0] - wave_pos[1];
            break;
    }

    switch (near_ind)
    {
        case 0:
            near_diff = wave_pos[2] - wave_pos[1];
            break;

        case 1:
            near_diff = wave_pos[0] - wave_pos[2];
            break;

        case 2:
            near_diff = wave_pos[1] - wave_pos[0];
            break;
    }

    if (fabs(near_diff) < fabs(far_diff))
    {
        if (fabs(near_diff) < SHADOW_LIMIT * antenna_distance)
            use_near = true;
        else
            use_near = false;
    }
    else
        use_near = false;

    if (use_near)
    {
        switch (near_ind)
        {
            case 0:
                dir = 0.0;
                break;

            case 1:
                dir = 120.0;
                break;

            case 2:
                dir = 240.0;
                break;
        }
        use_ind = near_ind;
        diff = near_diff;
    }
    else
    {
        switch (far_ind)
        {
            case 0:
                dir = 180.0;
                break;

            case 1:
                dir = 300.0;
                break;

            case 2:
                dir = 60.0;
                break;
        }
        use_ind = far_ind;
        diff = far_diff;
    }

    switch (use_ind)
    {
        case 0:
            printf("Used A2 and A3\n");
            break;

        case 1:
            printf("Used A1 and A3\n");
            break;

        case 2:
            printf("Used A1 and A2\n");
            break;
    }

    if (diff <= antenna_distance)
    {
        dir += 180.0 * asin(diff / antenna_distance) / PI;
        while (dir < 0)
            dir += 360.0;

        val = dir * PI / 180.0;
        cx = antenna_distance * sin(val);
        cy = antenna_distance * cos(val);

        ax[0] = 0;
        ay[0] = antenna_distance / sqrt(3);
        ax[1] = 0.5 * antenna_distance;
        ay[1] = -0.5 * antenna_distance / sqrt(3);
        ax[2] = -ax[1];
        ay[2] = ay[1];

        for (i = 0; i < 3; i++)
            delay[i] = -(ax[i] * cx + ay[i] * cy);

        if (use_ind)
            diff = wave_pos[0] - delay[0];
        else
            diff = wave_pos[1] - delay[1];

        diff -= wave_pos[use_ind] - delay[use_ind];
        diff = fabs(diff) / antenna_distance;

        for (i = 0; i < 3; i++)
            delay[i] = delay[i] / SPEED_OF_LIGHT * 1000000000.0;

        if (diff > MAX_DIFF)
            return -1.0;
        else
            return dir;
    }
    else
        return -1.0;
}

int main()
{
    double antenna_distance = 1.0; // meters
    double hysteresis_margin = 0.1; // meters

    double ph = 0;
    double freq;
    double incr = 2.0 * PI * 193.0 / 500.0;
    int data[700];
    int p;
    int amp;

    TMorlet lowf(189.0, 500.0, 65);

    for (p = 0; p < 700; p++)
    {
        data[p] = (int)(1000.0 * cos(ph));
        ph += incr;
    }

    amp = lowf.Calc(data + 199);
    lowf.SetupFreq();

    for (p = 200; p < 500; p++)
        amp = lowf.Calc(data + p);

    freq = lowf.GetFreq();

    Vec2 positions[3] =
    {
        {0.0, antenna_distance / sqrt(3)},     // A1 (North)
        {0.5 * antenna_distance, -0.5 * antenna_distance / sqrt(3)}, // A2 (240°)
        {-0.5 * antenna_distance, -0.5 * antenna_distance / sqrt(3)}   // A3 (120°)
    };

    double pos[3];
    double delay[3];
    double dir;
    int i;
    int angle;
    Vec2 dirv;

    for (angle = 0; angle < 360; angle += 2)
    {
        dirv = compass_to_vector((double)angle, antenna_distance);

        for (i = 0; i < 3; i++)
            pos[i] = 1.25 - vec2_dot(positions[i], dirv);

        printf("Angle %d {%.2f %.2f %.2f}\n", angle, pos[0], pos[1], pos[2]);

        dir = CalcDoA(pos, antenna_distance, delay);

        if (dir >= 0)
        {
            printf("Compass %.2f Delay {%.2f %.2f %.2f}\n", dir, delay[0], delay[1], delay[2]);
        }
        else
            printf("Inconsistent\n");
    }

    return 0;
}
