// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Decoder for PowerVR textures with 2 or 4 bits per pixel. Every block of 8 bytes stores two
// low-precision colours and the modulation bits of its pixels. A pixel blends the colours of the
// four nearest blocks. It follows the decoder of the PowerVR SDK, of which gangstar-wch has a copy.
// The retail assertion texts name TwiddleUV, InterpolateColours, their parameters and the original
// file; the other names are descriptive.
// The assertion on ModulationBits emits no code, because GCC proves it, but retail still holds its text
// and the signature of UnpackModulations. Without it the code differs. Its line number is unknown;
// 300 is a placeholder without effect.

typedef unsigned long U32;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" int memcmp(const void *left, const void *right, unsigned int count);
extern "C" void *memcpy(void *destination, const void *source, unsigned int count);

bool util_number_is_power_2(unsigned int number);

#define POWER_OF_2(number) util_number_is_power_2(number)
#define PVRT_ASSERT(line, condition)                                                              \
    ((condition) ? (void)0                                                                        \
                 : __assert2("e:\\HRP\\GangstarRio\\lib\\glitch\\projects/../source/PVRT/PVRTDecompress.cpp", \
                             line, __PRETTY_FUNCTION__, #condition))

enum {
    BlockHeight = 4,
    BlockWidth2Bpp = 8,
    BlockWidth4Bpp = 4,
    PunchThrough = 2
};

struct AMTC_BLOCK_STRUCT {
    U32 modulation;
    U32 colours; // bit 0 selects the modulation mode
};

struct BlockColours {
    int channels[2][4]; // colours A and B: red, green, blue with 5 bits and alpha with 4
};

// Reads the two colours of a block. Bit 15 marks an opaque colour.
static void unpackColours(const AMTC_BLOCK_STRUCT *block, int colours[2][4])
{
    U32 packed[2];
    packed[0] = block->colours & 0xfffe;
    packed[1] = block->colours >> 16;

    for (int i = 0; i < 2; i++) {
        if (packed[i] & 0x8000) {
            colours[i][0] = (packed[i] >> 10) & 0x1f;
            colours[i][1] = (packed[i] >> 5) & 0x1f;
            colours[i][2] = packed[i] & 0x1f;
            if (i == 0)
                colours[0][2] |= colours[0][2] >> 4;
            colours[i][3] = 0xf;
        } else {
            colours[i][0] = (packed[i] >> 7) & 0x1e;
            colours[i][1] = (packed[i] >> 3) & 0x1e;
            colours[i][0] |= colours[i][0] >> 4;
            colours[i][1] |= colours[i][1] >> 4;
            colours[i][2] = (packed[i] & 0xf) << 1;
            // Retail widens the blue of colour A in both cases, also for colour B.
            if (i == 0)
                colours[0][2] |= colours[0][2] >> 3;
            else
                colours[0][2] |= colours[0][2] >> 4;
            colours[i][3] = (packed[i] >> 11) & 0xe;
        }
    }
}

// Expands the modulation bits of one block into its part of the 2x2 block neighbourhood.
static void UnpackModulations(const AMTC_BLOCK_STRUCT *block, int twoBitMode, int values[8][16], int modes[8][16],
                             int startX, int startY)
{
    int x, y;
    int mode = block->colours & 1;
    U32 ModulationBits = block->modulation;

    if (twoBitMode && mode) {
        // Only every second pixel is stored; the others are interpolated later.
        for (y = 0; y < BlockHeight; y++) {
            for (x = 0; x < BlockWidth2Bpp; x++) {
                modes[y + startY][x + startX] = mode;
                if (((x ^ y) & 1) == 0) {
                    values[y + startY][x + startX] = ModulationBits & 3;
                    ModulationBits >>= 2;
                }
            }
        }
    } else if (twoBitMode) {
        for (y = 0; y < BlockHeight; y++) {
            for (x = 0; x < BlockWidth2Bpp; x++) {
                modes[y + startY][x + startX] = mode;
                if (ModulationBits & 1)
                    values[y + startY][x + startX] = 3;
                else
                    values[y + startY][x + startX] = 0;
                ModulationBits >>= 1;
            }
        }
    } else {
        for (y = 0; y < BlockHeight; y++) {
            for (x = 0; x < BlockWidth4Bpp; x++) {
                modes[y + startY][x + startX] = mode;
                values[y + startY][x + startX] = ModulationBits & 3;
                ModulationBits >>= 2;
            }
        }
    }

    PVRT_ASSERT(300, ModulationBits==0);
}

// Position of a pixel relative to the centre of the top left block, plus half a block.
static inline int blockColumn(int x, int twoBitMode)
{
    if (twoBitMode)
        return (x & 7) | ((~x & 4) << 1);
    return (x & 3) | ((~x & 2) << 1);
}

static inline int blockRow(int y)
{
    return (y & 3) | ((~y & 2) << 1);
}

// Bilinear blend of one colour of four neighbouring blocks, widened to 8 bits per channel.
static void InterpolateColours(const int *P, const int *Q, const int *R, const int *S, int twoBitMode,
                               int x, int y, int *Result)
{
    int topLeft[4], topRight[4], bottomLeft[4], bottomRight[4];
    int k;

    for (k = 0; k < 4; k++) {
        topLeft[k] = P[k];
        topRight[k] = Q[k];
        bottomLeft[k] = R[k];
        bottomRight[k] = S[k];
    }

    int v = blockRow(y);
    int u = blockColumn(x, twoBitMode);
    int width;
    v -= BlockHeight / 2;
    if (twoBitMode) {
        u -= BlockWidth2Bpp / 2;
        width = 8;
    } else {
        u -= BlockWidth4Bpp / 2;
        width = 4;
    }

    for (k = 0; k < 4; k++) {
        int top = topLeft[k] * width + u * (topRight[k] - topLeft[k]);
        int bottom = bottomLeft[k] * width + u * (bottomRight[k] - bottomLeft[k]);
        top = top * 4 + v * (bottom - top);
        Result[k] = top;
    }

    if (twoBitMode) {
        for (k = 0; k < 3; k++)
            Result[k] >>= 2;
        Result[3] >>= 1;
    } else {
        for (k = 0; k < 3; k++)
            Result[k] >>= 1;
    }

    for (k = 0; k < 4; k++)
        PVRT_ASSERT(423, Result[k] < 256);

    for (k = 0; k < 3; k++)
        Result[k] += Result[k] >> 5;
    Result[3] += Result[3] >> 4;

    for (k = 0; k < 4; k++)
        PVRT_ASSERT(443, Result[k] < 256);
}

// Finds the blend weight of a pixel, 0 to 8, and whether the pixel is fully transparent.
static void getModulation(int x, int y, int twoBitMode, const int values[8][16], const int modes[8][16],
                          int *weight, int *transparent)
{
    static const int linearWeights[4] = {0, 3, 5, 8};
    static const int punchThroughWeights[4] = {0, 4, 4, 8};
    int result;

    y = blockRow(y);
    x = blockColumn(x, twoBitMode);
    *transparent = 0;

    if (modes[y][x] == 0) {
        result = linearWeights[values[y][x]];
    } else if (twoBitMode) {
        if (((x ^ y) & 1) == 0)
            result = linearWeights[values[y][x]];
        else if (modes[y][x] == 1)
            result = (linearWeights[values[y - 1][x]] + linearWeights[values[y + 1][x]] +
                      linearWeights[values[y][x - 1]] + linearWeights[values[y][x + 1]] + 2) / 4;
        else if (modes[y][x] == 2)
            result = (linearWeights[values[y][x - 1]] + linearWeights[values[y][x + 1]] + 1) / 2;
        else
            result = (linearWeights[values[y - 1][x]] + linearWeights[values[y + 1][x]] + 1) / 2;
    } else {
        result = punchThroughWeights[values[y][x]];
        *transparent = values[y][x] == PunchThrough;
    }
    *weight = result;
}

// Switch of the PowerVR SDK, known from published copies of its older versions; retail holds no trace of its name. It is never
// set, so GCC removes its one test in TwiddleUV, but the test makes the block behind the loop less frequent, which decides the
// order of the assertion blocks and the stack slots. Without it the code has 7,920 bytes.
static int DisableTwiddlingRoutine = 0;

// Index of a block in the twiddled order: alternates the bits of both coordinates and puts the remaining bits of the longer one
// above them.
static U32 TwiddleUV(U32 YSize, U32 XSize, U32 YPos, U32 XPos)
{
    PVRT_ASSERT(573, YPos < YSize);
    PVRT_ASSERT(574, XPos < XSize);
    PVRT_ASSERT(576, POWER_OF_2(YSize));
    PVRT_ASSERT(577, POWER_OF_2(XSize));

    U32 smallerSize, remaining;
    if (YSize < XSize) {
        smallerSize = YSize;
        remaining = XPos;
    } else {
        smallerSize = XSize;
        remaining = YPos;
    }

    if (DisableTwiddlingRoutine)
        return YPos * XSize + XPos;

    U32 sourceBit = 1;
    U32 targetBit = 1;
    U32 twiddled = 0;
    int shift = 0;
    while (sourceBit < smallerSize) {
        if (YPos & sourceBit)
            twiddled |= targetBit;
        if (XPos & sourceBit)
            twiddled |= targetBit << 1;
        sourceBit <<= 1;
        targetBit <<= 2;
        shift++;
    }
    remaining >>= shift;
    return twiddled | (remaining << (2 * shift));
}

// Coordinates wrap around in textures that tile and stop at the edge in others; sizes are powers of two.
#define FROM_ZERO(position) ((position) > 0 ? (position) : 0)
// The only caller always passes 1 for repeats; the other case is from the SDK and leaves no instructions.
#define KEEP_INSIDE(position, size, repeats)                                                       \
    ((repeats) ? ((position) & ((size) - 1))                                                       \
               : (((size) - 1) < FROM_ZERO(position) ? ((size) - 1) : FROM_ZERO(position)))

static void decompress(const AMTC_BLOCK_STRUCT *blocks, int twoBitMode, int width, int height, int tile, unsigned char *pixels)
{
    int values[8][16];
    int modes[8][16];
    int weight, transparent;
    const AMTC_BLOCK_STRUCT *current[2][2];
    const AMTC_BLOCK_STRUCT *previous[2][2] = {{0, 0}, {0, 0}};
    BlockColours colours[2][2];
    int colourA[4], colourB[4], result[4];
    int blockWidth;

    if (twoBitMode)
        blockWidth = BlockWidth2Bpp;
    else
        blockWidth = BlockWidth4Bpp;

    int columns = 2 > width / blockWidth ? 2 : width / blockWidth;
    int rows = 2 > height / BlockHeight ? 2 : height / BlockHeight;

    for (int y = 0; y < height; y++) {
        for (int x = 0; x < width; x++) {
            int column = x - blockWidth / 2;
            int row = y - BlockHeight / 2;
            column = KEEP_INSIDE(column, width, tile);
            row = KEEP_INSIDE(row, height, tile);
            column /= blockWidth;
            row /= BlockHeight;
            int nextColumn = KEEP_INSIDE(column + 1, columns, tile);
            int nextRow = KEEP_INSIDE(row + 1, rows, tile);

            current[0][0] = blocks + TwiddleUV(rows, columns, row, column);
            current[0][1] = blocks + TwiddleUV(rows, columns, row, nextColumn);
            current[1][0] = blocks + TwiddleUV(rows, columns, nextRow, column);
            current[1][1] = blocks + TwiddleUV(rows, columns, nextRow, nextColumn);

            // Neighbouring pixels mostly share their blocks, so unpack only new ones.
            if (memcmp(previous, current, sizeof(current)) != 0) {
                int startY = 0;
                for (int i = 0; i < 2; i++) {
                    int startX = 0;
                    for (int j = 0; j < 2; j++) {
                        unpackColours(current[i][j], colours[i][j].channels);
                        UnpackModulations(current[i][j], twoBitMode, values, modes, startX, startY);
                        startX += blockWidth;
                    }
                    startY += BlockHeight;
                }
                memcpy(previous, current, sizeof(current));
            }

            InterpolateColours(colours[0][0].channels[0], colours[0][1].channels[0],
                               colours[1][0].channels[0], colours[1][1].channels[0], twoBitMode, x, y, colourA);
            InterpolateColours(colours[0][0].channels[1], colours[0][1].channels[1],
                               colours[1][0].channels[1], colours[1][1].channels[1], twoBitMode, x, y, colourB);
            getModulation(x, y, twoBitMode, values, modes, &weight, &transparent);

            for (int i = 0; i < 4; i++) {
                result[i] = colourA[i] * 8 + weight * (colourB[i] - colourA[i]);
                result[i] >>= 3;
            }
            if (transparent)
                result[3] = 0;

            unsigned int offset = (x + y * width) << 2;
            pixels[offset] = result[0];
            pixels[offset + 1] = result[1];
            pixels[offset + 2] = result[2];
            pixels[offset + 3] = result[3];
        }
    }
}

void PVRTCDecompress(const void *compressed, int twoBitMode, int width, int height, unsigned char *pixels)
{
    decompress(static_cast<const AMTC_BLOCK_STRUCT *>(compressed), twoBitMode, width, height, 1, pixels);
}
