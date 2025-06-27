#include <stdio.h>
#include <math.h>

const double PI = 3.141592653589793;
#define DEG2RAD (PI / 180.0)

struct Vec2
{
    double x, y;
    double dot(const Vec2& other) const;
};

double vec2_dot(Vec2 a, Vec2 b)
{
    return a.x * b.x + a.y * b.y;
}

double vec2_norm(Vec2 a)
{
    return sqrt(a.x * a.x + a.y * a.y);
}

Vec2 vec2_normalize(Vec2 a)
{
    Vec2 v;
    double n = vec2_norm(a);
    v.x = a.x / n;
    v.y = a.y / n;
    return v;
}

Vec2 compass_to_vector(double compass_deg)
{
    Vec2 v;
    double angle_rad = compass_deg * DEG2RAD;
    v.x = sin(angle_rad);
    v.y = cos(angle_rad);
    return v;
}

// Simulate phase at each antenna given a direction and wavelength
typedef struct {
    Vec2 direction;
    double compass_deg;
    double wavelength;
    Vec2 antenna_pos[3];
    double phases[3];
} SimulationResult;

SimulationResult simulate_phases(double compass_deg, double wavelength, Vec2 original_pos[3]) {
    SimulationResult result;
    result.compass_deg = compass_deg;
    result.direction = compass_to_vector(compass_deg);
    result.wavelength = wavelength;

    for (int i = 0; i < 3; ++i) {
        // Scale antenna positions by wavelength
        result.antenna_pos[i].x = original_pos[i].x / wavelength;
        result.antenna_pos[i].y = original_pos[i].y / wavelength;

        // Phase is proportional to the projection of position onto direction
        double projection = vec2_dot(result.antenna_pos[i], result.direction);
        result.phases[i] = fmod(2 * PI * projection, 2 * PI);  // wrap phase to [0, 2PI)
    }

    return result;
}

void print_simulation(const SimulationResult *res) {
    printf("Direction: (%.3f, %.3f)\n", res->direction.x, res->direction.y);
    printf("Wavelength: %.3f\n", res->wavelength);
    for (int i = 0; i < 3; ++i) {
        printf("Antenna A%d (scaled): (%.3f, %.3f), Phase: %.4f rad\n",
               i+1, res->antenna_pos[i].x, res->antenna_pos[i].y, res->phases[i]);
    }
}

int main()
{
    double distance = 0.5;
    double wavelength = 2.0;        // Wavelength in meters

    // Define antenna positions: equilateral triangle (side = 1)
    Vec2 antenna_positions[3] =
    {
        {0.0, distance / sqrt(3)},     // A1 (North)
        {-0.5 * distance, -0.5 * distance / sqrt(3)},   // A2 (240°)
        {0.5 * distance, -0.5 * distance / sqrt(3)}    // A3 (120°)
    };

    // Define incoming direction (compass degrees) and wavelength
    double compass_deg = 90.0;     // East

    SimulationResult sim = simulate_phases(compass_deg, wavelength, antenna_positions);
    print_simulation(&sim);

    return 0;
}
