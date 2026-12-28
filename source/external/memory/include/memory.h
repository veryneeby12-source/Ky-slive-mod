#ifndef _H_HEAD1_
#define _H_HEAD1_
    /**
     * Returns the peak (maximum so far) resident set size (physical
     * memory use) measured in bytes, or zero if the value cannot be
     * determined on this OS.
     */
    static size_t kyGetPeakRSS();

    /**
     * Returns the current resident set size (physical memory use) measured
     * in bytes, or zero if the value cannot be determined on this OS.
     */
    static size_t kyGetCurrentRSS();
#endif