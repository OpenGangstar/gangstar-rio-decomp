// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Differs from retail in 6 of 786 words, first at +0x4c: the stack slots of "result" and "missions" are exchanged
// (retail keeps result at sp+20 and missions at sp+16). Everything else is identical.
// The cause is the order in which the register allocator (IRA) hands out the spill slots, by use frequency.
// GCC gives the slots in order of use frequency: 600 for result and 574 for missions here (-fdump-rtl-ira-details), so
// retail's estimate for missions is higher, or the one for result lower. 90 forms of the test of a spot, of the first two
// conditions, of hasIcon() and of the loop keep result at 600 and lower missions, or change the code.
// Round 9 (three attempts): result = 254 for its definition + 164 for the two pushes before the loop + 182 for the one in
// the loop; missions = 90 before the loop + 484 in it. GCC gives the branch of the side mission 50%, because both
// branches start with a call. An estimate of 39% or 29% there would give retail's order. Returns at the end of the
// branches and "continue" in the loop change no estimate; nested tests instead of && change the block order (113 words).
// Round 10 (two attempts, 59 forms): "used" on each of the 25 small functions changes nothing, so the estimates do not
// come from a delayed expansion. Helpers for the two conditions leave the slots alone or move the string blocks. One
// expected branch at any of the tests changes the code; only "script is set" also gives retail's slots (3,148 bytes).
// Round 12, 6 attempts. GCC keeps the bool of each of the three && conditions in a temporary, estimates the test of that
// temporary separately, and scales everything so that the loops of the last branch reach 10,000. The last branch is
// therefore always 900, and result gets 254 (definition) + 73 + 90 (pushes of the first two branches) + 182 (loop).
// It falls below missions when one of the three temporaries is estimated lower: 29%, 50% and 29% here.
// 1: the original <list> and <vector> change nothing. 2: nested tests with a return for the side mission, 3,156 bytes.
// 3: goto to the end, no change, because this C++ front end adds no estimate for it. 4 to 6: the equals(condition, true)
// hint on each condition lowers result to 445 or 503 where it was read, but the registers or the block order change too
// (first: 237 words, loop: 3,156 bytes, side mission: 3,140 bytes).
// Round 13, 3 attempts, 55 forms in all; the slots never changed without other damage. 1: explicit instances of each list,
// iterator and vector member, alone and together, change nothing. 2: the declarations of the last branch in another order
// (3,140 bytes) and helpers for the three conditions, "used" or not (no change, or 3,148 bytes). 3: 27 pairs of helpers with
// early returns for the first two conditions: the estimates do change, but the slots stay and the registers of the side
// mission or the cold blocks move (54 words or more).
// Round 15, 2 attempts. 1: "extern template" for both lists and the vector, and one more level of early expansion at eleven
// places (getters, toArray(), isRunning(), isMission()): the same six words. Spilled registers are ordered by frequency and
// not by number, so a level of expansion cannot exchange them. 2: the bodies of the branches and of the loop as static
// helpers, alone and combined: 189 words or more.
// Round 16, 6 attempts, about 110 forms, still the same six words. 1 and 2: the test of a spot as a bool predicate in 17
// spellings; an inline one gives 3,140 bytes, and one that is expanded late gives missions a register. 3: predicates for the
// first two conditions. 4: the last branch without a call in its first block. GCC then estimates the side mission at 29%
// instead of 50%, and result falls from 600 to 449, below missions (574), which gives retail's order of these two slots.
// But 449 is too low: the GOT pointer and missions exchange r7 and r8, and retail calls ScriptManager::getInstance() first.
// Retail's estimate is thus probably between 29% and 50%. 5: the same with returns and predicates. 6: exchanged arms, a named
// bool and a local pointer for the side mission.
// Round 17, 4 attempts, about 110 forms, code unchanged. 1: the side mission test as a predicate in six spellings, inline and
// expanded late: six words at best, or four bytes more. 2: the test of a found mission as a predicate, "continue" or a
// declaration. 3: the story mission test, its state and its entry as helpers: result keeps the frequency 600. 4: each of the
// last two branches in a helper, with early returns: result gets 600 to 670, or the code becomes longer. The estimate for
// the side mission stayed at 50% in all forms of the same size. Result has to fall below 574, which needs about 46% or less.
// Round 18, 2 attempts, in a merged file of the whole unit with -finline-limit=300 -fno-unit-at-a-time: the same six words.
// 1: collectTrackingSpots() as a member of MenuMgr that NativeStartMission and GetTrackingData share; its three copies here
// are then expanded as in retail. 2: 28 forms with the branches in helpers: 360 words or more. The early return heuristic
// (39%) could give an estimate in the range that is needed, but it needs a branch that is a single block.
// Round 19, no attempt, the six words by cause. All come from one decision of the register allocator, the order of the two spill
// slots: two words store result (strne and streq, sp+20 in retail), two load it for the pushes of the first two branches, one
// stores missions (sp+16 in retail) and one loads it in the loop. The side mission test decides the frequencies behind it.
// Round 23, 1 attempt, 13 builds: an empty loop of two or four passes at six places, as a diagnosis in scratch copies, to scale all
// block frequencies. Eleven of the twelve forms give the same six words, and four passes in the loop over the spots give 72. Scaling
// keeps the ratio of result to missions, so it cannot exchange their slots.
// Round 24, 6 attempts, 54 builds, still the same six words, but the conditions are now known. Declaration numbers decide only between
// equal values, and these are spilled registers, which GCC orders by frequency: the stack guard's address 1013, strings 853 + 152 in
// one slot, result 600 and missions 574. Retail's order needs result below 574 and the guard's address above 1005. The latter is four
// times the entry, so the first two branches have to stay as they are, and the push in the loop has to fall from 182 to 155 or less.
// So the test of the found mission has an estimate of 32% or less in retail, where it has 38% here.
// 1: seven forms of result and missions as other types, names or declaration orders. 2: nine forms of the first two conditions.
// 3: ten forms of the tests of a spot. 4: eleven forms with nested tests and returns. Three nested tests and a return in the first
// branch give result 572 and retail's slots for both, but the guard's address falls to 957 and exchanges its slot with strings (128 words).
// 5: eight forms of the test of the mission. "mission && spot->script" gives result 572 and the guard 1013, but GCC keeps the second
// test (3,160 bytes). 6: nine forms with the mission found in the condition. What is missing is a test that GCC drops later.
// Round 25, 6 attempts, 66 builds, still the same six words, but the condition of round 24 is wider: it is enough that missions is above
// result (600), and missions can move alone. It is 574 here: 89 and the block that asks for the mission, which has 485 of the
// loop's 910. Retail needs more than 511 there, and missions must still be spilled. 1: a second test of a spot that GCC drops gives
// result 572 and the guard 1013, but missions then gets a register (3,148 bytes). 2: a test of info before the push changes nothing. 3: a function
// for the three icons gives missions 476 or 353, one for the mission's test changes nothing or is worse. 4: 14 forms of a function for icons
// and script: 353, 476, 545 or 574. 5: a function that returns the script or the mission, or null: all frequencies change (3,160 or 3,180 bytes).
// 6: hasIcon() expanded in other ways. With "if (icon == wanted) return true; return false;" each comparison has 50% instead of 28%; for
// one, two or three of them missions rises too far and gets a register (3,148 bytes). The value lies between 600 and about 660.
// Round 26, 6 attempts, 78 builds, still the same six words, and the upper limit of round 25 was wrong.
// In the loop, missions (574 = 89 at its entry + 485 in the block that asks for the mission) competes for a register with the function
// pointer of the first setMember(), which costs 3,680 over 14 conflicts (262); missions costs 6,660 over 26 (256). GCC spills the
// lower one first, so above about 589 missions gets the register and no slot. More uses of missions alone cannot reach 600.
// The blocks with a frequency from 27 to 85 in the loop only release strings; neither missions nor result occurs there.
// result is 254 for its two assignments, 73 and 90 for the pushes of the first two branches and 184 for the one in the loop. What remains
// is a push of the side mission at 63 or less, or a loop in which missions has more conflicts or the function pointer costs more.
// 1: a function that returns the kind of a spot, 3,148 bytes. 2: six forms of the number in ASValue with that function or with an icon
// predicate. 3: 36 combinations of predicates and returns for the first two conditions: result is always 600. 4: seven forms of the
// index and its conversion; read at the call it gives 3,140 bytes. 5: the side mission in a function, with and without "used", and
// with returns. 6: the other branches the same way. The side mission and the last branch in functions marked "used" give result 508 and
// 3,144 bytes, and the slots of result and missions as in retail, but the guard's address falls from 1013 to 832 (148 words, relocations included).
// Round 27, 1 attempt, 5 builds, no gain: the side mission and the last branch as templates with "extern template", with and without a constant
// argument, give the same frequencies as "used" in round 26, so the guard's address stays at 832. A lower estimate for the side mission cannot be the
// answer alone. Between the two known states (result 600, guard 1013, strings 1005 and result 508, guard 832, strings 937) the guard
// falls below strings as soon as result is under about 594, and result has to be under 574.
// Round 32, 2 attempts, 28 builds, code unchanged, still the same six words. They belong to the register allocation (order of spill slots), not to operands or blocks.
// 1: each of the three icon tests and the test of the script as a direct comparison or as an inlined call, all sixteen mixtures. Twelve give the same
// code, three 3,140 bytes, and three direct comparisons with a direct script 3,148 bytes (result 700, missions 496, strings 690 + 152).
// 2: three of these mixtures with the nested tests and the return of round 24. With strings at 690 the guard's address (957) is above them again, but
// result (672) is then above missions (496). Calculated from the frequencies, not tested: with the nested tests of round 24 the push in the loop
// has to be only about 6% rarer for all four slots. But that makes the function pointer of setMember() cheaper than missions (about 245 against
// 256), and then missions gets the register, as in round 25. So a lower estimate for the found mission alone cannot give retail's code.
// Round 37, 3 attempts, 43 builds, code unchanged, still the same six words: two stores and two loads of result and a store and a load of missions.
// Only the order of their spill slots differs; there is no operand or string compare among them, so the age of SSA names does not apply.
// 1: the found mission as a number or bool from a helper, seven forms: 3,152 or 3,156 bytes. 2: helpers that return a number of 2 for the story
// mission, the side mission or the script, eight forms. For the side mission result falls to 445, but the guard's address falls to 704 (3,140 bytes);
// with only the null test in the helper the frequencies stay and strings falls to 775 (3,136 bytes); for the story mission result is 510 and the
// guard 833 (237 words); for the script nothing changes. 3: one icon test with 50%, combined with six forms of the loop's variables that
// could give missions another conflict, 27 builds: 3,148 or 3,156 bytes, because missions keeps its register; without the icon test the six
// forms give the same six words or 3,152 bytes. Calculated, not tested: missions has to rise by 27 to 600 or more, its spill cost is then
// about 6,930, and over 26 conflicts that is above the 262 of the function pointer. So retail's loop probably has at least one more value
// that is alive together with missions, but not with the first function pointer.
// Round 38, 2 attempts, 26 builds (8 did not compile), code unchanged, still the same six words. The search for the value that is alive in
// the loop as well: each form alone and with one icon test at 50%. 4: a local for missions, for the new object or for the type name in the loop, and a
// function that makes the object. 5: a postfix increment in the loop header, the increment together with the read of the spot, the increment
// at the top of the loop, a local for missions in front of the loop, and the end of the list in a local. The locals for missions and the object, the
// function and the postfix increment in the header leave no trace (the same six words, or 3,148 bytes with the icon test); the others change
// the size (3,136 to 3,192 bytes). A counter with the size of the list was not tested.
// Round 39, no attempt, a calculation from the dumps. The slots follow the sum over the references, each with a tenth of its block's frequency,
// from high to low, and not the order of the spills: 1013, 1005, 600, 574, 274. result has five references: 253 for its two assignments, 73,
// 90 and 184 for the pushes. missions has two in the loop's part: 89 for the store in front of the loop and 485 for the call. So missions needs one more
// reference with 27 or more, in a block of 270 or more. But in the loop each unit also adds 10 to its spill cost (6,660), and above 17 units missions
// is cheaper to keep than the function pointer (262 for each conflict) and gets a register. Result cannot lose 27 without changing the pushes.
// Only a 27th conflict of missions allows both, so more references alone are no way.
// Round 40, 1 attempt, 5 builds, code unchanged: lowering "result" instead. Retail stores it twice and loads it twice, as this code does. Of its sum of 600, 253 come
// from the two conditional assignments, 73 from the push for story missions, 90 from the push for side missions and 184 from the push in the loop. GCC joins
// the first two pushes after the allocation, so the single load in retail does not show fewer references.
// One push behind the branches gives 3,112 bytes and still 600; returns behind the first or the first two branches give the same six words; a return in the second
// branch alone gives 3,212 bytes and 351. By calculation: a smaller share of the first two branches goes to the third, and before "missions" passes "result", the
// strings there (1,005) pass the guard (1,013), whose slots are right now. So lowering "result" in this way contradicts the other slots.
namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);

}

void *operator new(__SIZE_TYPE__ size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

namespace gameswf {

class Player;
class ASValue;

// Partial layout of a 20-byte string that keeps short text inline.
class StringI {
public:
    StringI(const char *text);
    ~StringI()
    {
        if (isOnHeap())
            free_internal(value.heap.text, value.heap.capacity);
    }

private:
    bool isOnHeap() const { return value.local.length == -1; }

    union {
        struct {
            signed char length;
            char text[15];
        } local;
        struct {
            signed char length;
            int size;
            unsigned int capacity;
            char *text;
        } heap;
    } value;
    int hash;
};

class RefCounted {
public:
    void addRef() const;
};

class ASObject : public RefCounted {
public:
    ASObject(Player *player);
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);

private:
    unsigned char members[56];
};

class ASArray : public ASObject {
public:
    void push(const ASValue &value);
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(int from) : type(NUMBER), flags(0)
    {
        const double number = from;
        __builtin_memcpy(value.number, &number, sizeof(number));
    }
    explicit ASValue(bool from) : type(BOOLEAN), flags(0) { value.boolean = from; }
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(ASObject *object_) : type(OBJECT), flags(0)
    {
        value.object = object_;
        if (value.object != 0)
            value.object->addRef();
    }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void setString(const char *text);
    void dropRefs();
    ASObject *toObject() const { return type == OBJECT ? value.object : 0; }

private:
    enum Type { UNDEFINED = 0, BOOLEAN = 1, NUMBER = 2, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        ASObject *object;
        int number[2]; // An unaligned double.
    } value;
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argument_count;
    int first_argument;
};

}

void *CustomAlloc(__SIZE_TYPE__ size);
void CustomFree(void *memory, int hint);

inline void *operator new(__SIZE_TYPE__, void *place) throw() { return place; }

template <class T>
class GameAllocator {
};

namespace std {

// Follows libstdc++, whose link function is unnamed in retail.
struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;

    void hook(_List_node_base *position) throw();
};

template <class T, class Alloc>
class list {
    struct Node : _List_node_base {
        T data;
    };

public:
    struct iterator {
        explicit iterator(_List_node_base *node_) : node(node_) {}
        T &operator*() const { return static_cast<Node *>(node)->data; }
        T *operator->() const { return &static_cast<Node *>(node)->data; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }

        _List_node_base *node;
    };

    list()
    {
        header.next = &header;
        header.previous = &header;
    }
    ~list()
    {
        _List_node_base *node = header.next;
        while (node != &header) {
            _List_node_base *const removed = node;
            node = node->next;
            CustomFree(removed, 0);
        }
    }
    iterator begin() { return iterator(header.next); }
    iterator end() { return iterator(&header); }
    void push_back(const T &value)
    {
        Node *node = static_cast<Node *>(CustomAlloc(sizeof(Node)));
        new (&node->data) T(value);
        node->hook(&header);
    }

private:
    _List_node_base header;
};

template <class T, class Alloc>
class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};

}

class LevelObject;

class Script {
public:
    int getMissionID() const;
};

// An object that is shown on the map and in the tracking view.
struct TrackingSpot {
    enum Icon { RACE = 35, MAIN_MISSION = 36, SIDE_MISSION = 41 };

    bool hasIcon(int wanted) const { return icon == wanted; }

    LevelObject *object;
    int icon;
    int index;
    Script *script;
};

typedef std::list<TrackingSpot, GameAllocator<TrackingSpot> > TrackingSpotList;

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[252];
    TrackingSpotList trackingSpots;
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;
    StringManager *getStringManager() const { return stringManager; }

private:
    unsigned char unknown_00000[97000];
    StringManager *stringManager;
};

// Partial layout; the names of the members follow the keys that the menu receives.
struct MissionEntry {
    unsigned char unknown_00[12];
    const char *giver;
    int character;
    int location;
    unsigned char unknown_18[24];
    int title;
    unsigned char unknown_34[4];
    int typeName;
};

class Mission {
public:
    const MissionEntry *mission(int index) const;
    int getState() const;
    int getLastObjectiveText() const;

    unsigned char unknown_00[20];
    int current;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *missions;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void getAvailableMissionScripts(std::vector<Script *, GameAllocator<Script *> > &scripts, bool unknown) const;

    unsigned char unknown_00[20];
    int missionHistory; // Name inferred from the global variable that receives it.
};

class SideMission {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual int getTitle() const; // Name inferred.
    bool inProgress();

    unsigned char unknown_04_[32];
    const char *objective;
};

class SideMissionManager {
public:
    static SideMission *s_currentMission;
};

extern int g_missionHistory;

// Adds the spots with the given icon to the list.
static inline void collectSpots(std::list<TrackingSpot *, GameAllocator<TrackingSpot *> > &spots, int icon)
{
    TrackingSpotList &all = MenuMgr::getInstance()->trackingSpots;
    for (TrackingSpotList::iterator it = all.begin(); it != all.end(); ++it) {
        if (it->icon == icon)
            spots.push_back(&*it);
    }
}

// Describes the current mission, or else every mission that the map offers. Returns true to the menu when a mission is running.
void NativeGetMissionInfo(const gameswf::FunctionCall &call)
{
    gameswf::ASArray *result = static_cast<gameswf::ASArray *>(call.arg(0).toObject());
    Mission *missions = StoryManager::getInstance()->missions;
    if (missions && missions->mission(missions->current) && missions->getState() != 6) {
        g_missionHistory = ScriptManager::getInstance()->missionHistory;
        gameswf::ASObject *info = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(0);
        const StringManager *strings = Application::s_application->getStringManager();
        *call.result = gameswf::ASValue(true);
        info->setMember("objective_string", strings->getString(missions->getLastObjectiveText()));
        info->setMember("type_string", strings->getString(missions->mission(missions->current)->typeName));
        info->setMember("location_string", strings->getString(missions->mission(missions->current)->location));
        info->setMember("mission_title_string", strings->getString(missions->mission(missions->current)->title));
        info->setMember("character_string", strings->getString(missions->mission(missions->current)->character));
        info->setMember("giver_string", missions->mission(missions->current)->giver);
        result->push(info);
    } else if (SideMissionManager::s_currentMission && SideMissionManager::s_currentMission->inProgress()) {
        gameswf::ASObject *info = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(0);
        const StringManager *strings = Application::s_application->getStringManager();
        *call.result = gameswf::ASValue(true);
        SideMission *mission = SideMissionManager::s_currentMission;
        info->setMember("objective_string", mission->objective);
        info->setMember("mission_title_string", strings->getString(mission->getTitle()));
        result->push(info);
    } else {
        const ScriptManager *scriptManager = ScriptManager::getInstance();
        const StringManager *strings = Application::s_application->getStringManager();
        std::vector<Script *, GameAllocator<Script *> > scripts;
        scriptManager->getAvailableMissionScripts(scripts, false);
        *call.result = gameswf::ASValue(false);
        std::list<TrackingSpot *, GameAllocator<TrackingSpot *> > spots;
        collectSpots(spots, TrackingSpot::MAIN_MISSION);
        collectSpots(spots, TrackingSpot::SIDE_MISSION);
        collectSpots(spots, TrackingSpot::RACE);
        for (std::list<TrackingSpot *, GameAllocator<TrackingSpot *> >::iterator it = spots.begin();
             it != spots.end(); ++it) {
            const TrackingSpot *spot = *it;
            if ((spot->hasIcon(TrackingSpot::MAIN_MISSION) || spot->hasIcon(TrackingSpot::SIDE_MISSION) ||
                 spot->hasIcon(TrackingSpot::RACE)) && spot->script) {
                const int icon = spot->index;
                const MissionEntry *mission = missions->mission(spot->script->getMissionID());
                if (mission) {
                    gameswf::ASObject *info = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(0);
                    info->setMember("icone_id", icon);
                    info->setMember("objective_string", "");
                    info->setMember("type_string", strings->getString(mission->typeName));
                    info->setMember("location_string", strings->getString(mission->location));
                    info->setMember("mission_title_string", strings->getString(mission->title));
                    info->setMember("character_string", strings->getString(mission->character));
                    info->setMember("giver_string", mission->giver);
                    result->push(info);
                }
            }
        }
    }
}
