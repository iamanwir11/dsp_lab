// Chapter 1, Problem 1.1. Classification depends on the representation.
// A channel is a measured component; dimension counts index variables.
mprintf("(a) Stock closing prices: 1-D (trading day), one channel per stock,\n");
mprintf("    discrete time, discrete amplitude (quoted price ticks).\n");
mprintf("(b) Digital color movie: 3-D (two pixel coordinates and frame), three\n");
mprintf("    RGB channels, discrete time, discrete amplitude. Time is also\n");
mprintf("    discrete for film frames, but film image intensity is analog.\n");
mprintf("(c) Steering-wheel angle in car coordinates: 1-D (time), one channel,\n");
mprintf("    continuous time and amplitude (physical angle).\n");
mprintf("(d) Wheel position in ground coordinates: 1-D (time), multiple\n");
mprintf("    coordinate channels, continuous time and amplitude.\n");
mprintf("(e) Monthly height and weight: 1-D (month), two channels, discrete\n");
mprintf("    time, analog amplitude before instrument rounding.\n");
