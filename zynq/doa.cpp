#include <stdio.h>
#include <math.h>

#define PI 3.141592653589793
#define DEG2RAD (PI / 180.0)
#define RAD2DEG (180.0 / PI)

int main()
{
    double antenna_distance = 2.0; // meters
    double hysteresis_margin = 0.1; // meters

/*
    Vec2 positions[3] =
    {
        {0.0, antenna_distance / sqrt(3)},     // A1 (North)
        {-0.5 * antenna_distance, -0.5 * antenna_distance / sqrt(3)}, // A2 (240°)
        {0.5 * antenna_distance, -0.5 * antenna_distance / sqrt(3)}   // A3 (120°)
    };
*/

    // Simulated wave positions (peaks) from each antenna
    double wave_pos[3] = {2 * 0.866, 0.2, -0.2};

    int i;
    double val;
    double score;
    int far_ind;
    int near_ind;
    int use_ind;
    double far_diff;
    double near_diff;
    double diff;
    double dir;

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

    if (diff <= antenna_distance)
    {
        dir += 180.0 * asin(diff / antenna_distance) / PI;
        while (dir < 0)
            dir += 360.0;
        printf("Compass angle: %.2f degrees\n", dir);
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


    return 0;
}
