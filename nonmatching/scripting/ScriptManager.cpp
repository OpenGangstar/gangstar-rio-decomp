// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The open functions of ScriptManager. The comment above each function gives the difference from retail.
#include "../../src/game/scripting/ScriptManager.h"

namespace Data {

class Record { // name inferred
public:
    virtual void finalize() = 0;
    virtual void read(IStreamBase *stream) = 0;
};

class Prop : public Record {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    GameString name; // names inferred
    GameString file;
    GameString attachment;
};

}

namespace glitch {
namespace collada {

class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

}

namespace video {

class IVideoDriver;

}
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    static CLightFactory *getInstance()
    {
        static CLightFactory sLightFactory(false);
        return &sLightFactory;
    }

    CLightFactory(bool unknown);
    ~CLightFactory();
};

glitch::video::IVideoDriver *GetVideoDriver();
boost::intrusive_ptr<glitch::scene::ISceneNode> ConstructScene(const char *filename,
                                                               glitch::collada::CColladaFactory *factory);

// Not matching: equal size, 1 of 236 words differs since round 42: the result is copied with uxtb instead of mov (see the last
// notes). The notes up to round 21 describe an older form with 18 words: retail holds this in r7 and the address of the command type in r8, ours
// the other way round, and two stack slots are exchanged with them. Ours copies the result with uxtb instead of mov.
// Writing out the first read, and the result as a conditional, gives the comparisons of the byte-swapping loops.
// The store through void ** is what gives the retail size: with the declared type the compiler folds the offset of
// scripts (1112) into the index, (type + 278) * 4, and 278 needs two instructions.
// Round 8, six attempts: 19 forms of the result, the allocation and the loop, int as the return type, 8-byte alignment of
// the class, 10 types for the store, 31 more forms of the loop variables, helpers and explicit instances, and 12 flags.
// Round 9, four attempts: 46 combinations of the result with reads that are written out, 14 forms of the allocation, the
// loop and an int result, 30 more forms of the result, and 48 with a redundant null test as in the sibling project.
// Round 10, six attempts: 34 forms of the two loops; 7 positions of a null test; 12 forms with the command loop in a helper;
// 12 with a constant test that is folded late; 17 positions of a redundant test of this; 44 forms of the result with it.
// Cause: the register allocator weighs the address of the command type at 1720 and this at 1680. A test that GCC folds
// after the branch estimates, around the memset and the loop, raises this to 1720 and exchanges the two registers as in
// retail. What is left then is the result, which retail builds in r3, and the slots sp+20 and sp+24. No natural form of
// such a test was found, so the draft keeps the plain source.
// Round 11, three attempts: 15 forms (named bools for the tests, an early return, predicates and reads in static functions);
// 14 with a redundant test of this, of which the one around the memset and the loop again leaves only the result and the two
// slots; 18 with the whole body in a static function.
// Round 13, in a merged file of the unit with the original libstdc++ headers and -finline-limit=300 -fno-unit-at-a-time
// (no fitted limit): 20 words, and 18 with the byte order test in a function that returns "first byte == 1". The registers of
// this and of the command type stay exchanged. Three attempts, 88 forms.
// Round 14, four attempts: with a redundant test of this around the memset and the loop, and the result as a conditional,
// 11 instructions differ when branch targets are ignored: the slots sp+20 and sp+24 are exchanged, and the result is built
// in r0 instead of r3. With char as the return type only the slots and the final extension (sxtb instead of mov) are left,
// but then loadScripts() no longer matches, so the type is bool. The function has no string code that the layers of the
// library's string could change.
// Round 20, six attempts. A natural test that GCC folds late was found: "if (scriptCapacities[type] > 0)" around the loop over
// the scripts, or that loop as a guarded do-while. Both put this in r7 and the command type in r8 as in retail. With the test
// and a bool result, 11 instructions differ when branch targets are ignored: the slots sp+20 and sp+24 are exchanged, and
// the result is built in r0, with a moveq before the first read, instead of r3. That instruction shifts the code behind it,
// so the draft keeps the plain loop. Tried on top of it: 12 forms of the result, int as the return type, the command
// count declared outside the loop, given a first value, or read without readValue(), other forms of the swap loop and
// of the test for the command creator. None builds the result in r3 with these registers.
// Round 21, five attempts from the form with 11 instructions. The extra moveq copies the null stream into the result, which
// shares r0 with the return value. 15 forms of the stream and of the comparison, 40 types and helpers for the result, 13 places
// of the test and 10 smaller ones in the command loop keep it. "if (commandCount > 0)" around the command loop is the better test:
// this, the command type and the slots sp+20 and sp+24 are all right then, and only r5 and r6 (script and the constant
// 1) are exchanged, besides the result. Six forms of the result on top of it, with five of the loop, change nothing.
// With char as the return type and the first test the moveq is gone, but the extension is sxtb.
// Round 22, six attempts. The extra moveq is gone if the result starts as the stream itself, which is null on the path
// that skips the file: the result then shares r3 with the tested value, as in retail. The cast for it is a stand-in, as the
// natural source is not known. With int as the return type the uxtb is gone, but the result goes to r0 again. Tried on
// top: 30 pairs of types, the test on the result in place of the stream (948 bytes), the stream made from the result, and 20
// redundant tests in other places. With "if (commandCount > 0)" the slots are right, and r5 and r6 are exchanged instead.
// Round 23, four attempts, none better than 6 words: the part after open() as a static function in 18 forms (the same code or the
// extra moveq), 21 pairs of a type and a return expression and 5 forms of the comparison (uxtb, and with 1, or r0),
// 29 pairs of the two redundant tests with forms of the loops and of the flag, and 18 forms around the command loop. With
// "if (commandCount > 0)" only r5 and r6 and the result are wrong (9 words); both tests together give 23.
// Round 27, one attempt of 13 forms of the result (assigned in an else branch, combined with |= or &=, cleared on a mismatch,
// kept in the stream): none better. The function has no intrusive_ptr, list or clear(), so the forms of playCinematic do not
// apply.
// Round 34, four attempts, 65 builds, code unchanged. The registers and slots follow from sums of block frequencies (build/shared/colour.py):
//   script and the constant 1: 302 and 306 here, as in retail's order; 312 and 307 with "if (commandCount > 0)", which has 73 percent
//     instead of the 97 of the loop's own test, so the loop over the scripts weighs more;
//   sp+20 and sp+24, &commandCount and the GOT base: 20 and 23 here, retail needs the first to be larger;
//   r7 and r8, this and &command: 173 and 172 here.
// With an entry block of 30 to 39 instead of 44 the GOT base falls to 18 and both slots are right, but this falls to 172, and the tie gives
// r7 to &command. One more point for this needs 20 instead of 18 in the block of the allocation.
// 1: five forms of the command loop (guarded do, valid in the test). 2: a branch hint on "stream": slots, script and the constant are
// right, r7 and r8 exchanged, uxtb stays (13 words). 3: 36 forms of the outer loop and its test, with and without that hint: 6 words at best;
// the guarded do with the hint has both sums right (178, and 30 over 24), but other slots differ (15 words). 4: 21 forms of the
// result: with unsigned char as the return type loadScripts() still matches, but the uxtb stays; with int the result goes to r0.
// Tried: other forms of the loop and of the return, a reference or pointer to the array element, IsBigEndian() as a
// function of its own, an early return, unsigned bytes, a readAs() helper as in the sibling project, explicit instances of
// the readers, -O2 and single passes switched off.
// Also tried: a bool result, an early return for a missing file, four forms of the assignment to scripts[type],
// swap loops that count down, and explicit instances of FromLittleEndian() and readValue().
// About 65 single compiler flags do not give the retail size.
// Round 40. The slots sp+20 and sp+24 are right (one search of 24 forms): "if (!valid) break;" at the head of the loop instead of
// "&& valid" makes two loop exits of 9 percent each. The loop then weighs less and the allocation more, as round 34 calculated.
// - add r3, r0, #1: the pass after the register allocation replaces the constant by r3, which holds 1 from the byte order test,
//   because the swap now follows that test directly. With "&& valid" a label stands between them, but the slots are wrong. Four
//   searches (17 forms of the flag, 28 of the loop, a probe with goto and with declarations outside, 8 of the exits): no form has
//   both.
// - mov r0, r3: with a bool result the copy is a mov, but the result gets r0 and the extra moveq returns. In retail the result
//   shares r3 with the stream; -fira-coalesce shows this (insn 225 right, r4 and r5 exchanged), but is no flag of this file. Four
//   searches: 25 forms of the result with bool and again with int as the return type, 20 flags, 12 forms that start as the
//   stream.
// Round 41, one attempt on the constant, code unchanged: 19 forms of the byte order test (a helper that returns the order or the
// first byte, also marked as used, a union, unsigned, short or constant, compared with 1, an early return). Retail stores 1 and
// compares it with 0, so no other value can stand there; the forms give the same 2 words or another size. Five of six attempts
// on the constant and four of six on the result are used.
// Round 42 (w06), six attempts. The constant 1 is right. Retail has a label in front of that swap when postreload runs. "&& valid" in
// the loop's condition gives it: the condition becomes a value, and vrp1 threads the entry past it, so that the loop is turned.
// The threading also took the block of the first read down to 37 instead of 133, and &commandCount to 20 against 23 for the GOT
// base, hence the exchanged slots. A branch hint on "valid" raises that block to 73, and the slots are right.
// The result needs the cast of the stream here again: when it starts as 0, PRE makes a bool of it, and that gets r0.
// - mov r0, r3: a plain copy makes r0 cheaper for the result by twice the weight of the return block. Only the copy from the
//   stream (r3) on the path without a file speaks for r3, and that block is always the rarer one. The result is also coloured
//   before the two operands of the comparison, so their registers do not count.
// Tried for the result: 37 forms (if, else, conditional, early or several returns, with bool, int and unsigned char): always r0.
// Hints on the two tests of the command, which lower the entry block from 44 to 23 (one hint) and 15 (two): still r0. No return
// statement on the path without a file: that path then jumps past the copy. A bool without a first value: r4 and mov r0, r4
// (5 words), as the value then counts as live across open(). Without the redundant test of the count: 22 words.
// Round 52 (w11), six attempts, 19 builds, code unchanged, but the cause of r3 is known. In retail the opened stream and the result are one value for the
// register allocation. The stream is still read (its table of virtual functions) after r0 has been set for read(), so that value cannot be in r0.
// GCC joins them only if both have the same type: uncprop then puts the stream back in place of the 0 on the path without a file.
// - With the result as an IStreamBase * that is also returned, this function has retail's 944 bytes exactly (both fitted forms below are still
//   needed). It is not usable: loadScripts() then differs in 4 words, because GCC estimates "!pointer" at its call, also with a cast to int there.
//   The caller matches with bool, int, unsigned int and unsigned char, so retail returns one of these.
// - Pointer inside, int returned: PRE moves the conversion into both branches, and the copy gets r0 (205 words).
// - int result, pointer from open(): GCC tests the pointer again (948 bytes), or, with an integer handle, keeps two values (952).
// - open() declared as int as well: one value in r3, but the test has 50 percent in place of 85, and GCC copies the return (948); with the
//   branch hint moved to that test 944 bytes and 16 words, this and &command exchanged.
// So the open question is how an integer result shares the value of the stream while the test keeps the estimate of a pointer.
bool ScriptManager::loadScriptFile(const char *filename, Script::eType type)
{
    IStreamBase *stream = FileSystemBase::s_fileSystemBase->open(filename);
    int loaded = reinterpret_cast<int>(stream); // Stand-in: null on the path without a file. The natural source is not known.
    if (stream) {
        stream->read(reinterpret_cast<unsigned char *>(&scriptCapacities[type]), sizeof(int));
        FromLittleEndian(scriptCapacities[type]);
        if (scriptCapacities[type] > 0) {
            Script **const list = new (SCRIPT_MANAGER_FILE, 759, 2) Script *[scriptCapacities[type]];
            reinterpret_cast<void **>(scripts)[type] = list;
            memset(list, 0, scriptCapacities[type] * sizeof(Script *));
            bool valid = true;
            if (scriptCapacities[type] > 0) { // Fitted: redundant; GCC folds it after the branch estimates.
                // The branch hint on valid is fitted: it keeps the weight of the loop's first block, which decides two stack slots.
                for (int i = 0; i < scriptCapacities[type] && __builtin_expect(valid, true); ++i) {
                    int commandCount;
                    readValue(stream, commandCount);
                    Script *script = new (SCRIPT_MANAGER_FILE, 769, 1) Script(commandCount, type);
                    for (int j = 0; j < commandCount; ++j) {
                        // Each command starts with its type, which the command reads again itself.
                        unsigned long long position = stream->tell();
                        int command = -1;
                        readValue(stream, command);
                        stream->seek(position);
                        if (static_cast<unsigned int>(command) < COMMAND_COUNT && commandCreators[command]) {
                            IScriptCommand *created = commandCreators[command](script);
                            created->read(stream);
                            script->addCommand(created);
                        } else {
                            glf::Console::Println("Unknown command type %d or command creator not registered", command);
                            valid = false;
                            break;
                        }
                    }
                    addScript(script, type);
                }
            }
        }
        FileSystemBase::s_fileSystemBase->close(stream);
        loaded = scriptCapacities[type] == scriptCounts[type];
    }
    return loaded;
}
