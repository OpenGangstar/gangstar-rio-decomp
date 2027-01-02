// FLAGS: -O3
// Tables of the IMA ADPCM decoders. Their readers, vox::VoxNativeSubDecoderIMAADPCM and
// vox::VoxMSWavSubDecoderIMAADPCM, load the index table as bytes and the step table as signed
// half-words; that the index bytes are signed follows from the values.

class AdpcmDecoder {
public:
    static const signed char cAdpcmIndexTable[16];
    static const short cAdpcmStepSizeTable[89];
    static const int cAdpcmNeonTable[128];
};

const signed char AdpcmDecoder::cAdpcmIndexTable[16] = {
    -1, -1, -1, -1, 2, 4, 6, 8,
    -1, -1, -1, -1, 2, 4, 6, 8
};

const short AdpcmDecoder::cAdpcmStepSizeTable[89] = {
    7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 19, 21,
    23, 25, 28, 31, 34, 37, 41, 45, 50, 55, 60, 66,
    73, 80, 88, 97, 107, 118, 130, 143, 157, 173, 190, 209,
    230, 253, 279, 307, 337, 371, 408, 449, 494, 544, 598, 658,
    724, 796, 876, 963, 1060, 1166, 1282, 1411, 1552, 1707, 1878, 2066,
    2272, 2499, 2749, 3024, 3327, 3660, 4026, 4428, 4871, 5358, 5894, 6484,
    7132, 7845, 8630, 9493, 10442, 11487, 12635, 13899, 15289, 16818, 18500, 20350,
    22385, 24623, 27086, 29794, 32767
};

// No C++ function of the library names this table, so its element type is inferred from the values: sixteen
// index entries, 23 unused ones that hold 666, then the 89 step sizes.
const int AdpcmDecoder::cAdpcmNeonTable[128] = {
    40, 40, 40, 40, 37, 35, 33, 31,
    40, 40, 40, 40, 37, 35, 33, 31,
    666, 666, 666, 666, 666, 666, 666, 666, 666, 666, 666, 666,
    666, 666, 666, 666, 666, 666, 666, 666, 666, 666, 666,
    7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 19, 21,
    23, 25, 28, 31, 34, 37, 41, 45, 50, 55, 60, 66,
    73, 80, 88, 97, 107, 118, 130, 143, 157, 173, 190, 209,
    230, 253, 279, 307, 337, 371, 408, 449, 494, 544, 598, 658,
    724, 796, 876, 963, 1060, 1166, 1282, 1411, 1552, 1707, 1878, 2066,
    2272, 2499, 2749, 3024, 3327, 3660, 4026, 4428, 4871, 5358, 5894, 6484,
    7132, 7845, 8630, 9493, 10442, 11487, 12635, 13899, 15289, 16818, 18500, 20350,
    22385, 24623, 27086, 29794, 32767
};
