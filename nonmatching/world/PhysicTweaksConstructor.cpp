// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// The constructor of PhysicTweaks. The other members are in src/game/world/PhysicTweaks.cpp.
//
// 0x3a468c: 3884 bytes as in retail, 6 of 971 words differ, all in the last compare of the find that is expanded in line.
// There retail holds the size of the key in r4 and that of the node in r6, and GCC here takes r6 and r4.
//
// Sections by retail offset:
//   0x000-0x190  entry, first registrations        exact
//   0x190-0x320  registrations, layer names        exact
//   0x320-0x4b0  find, push_back                   same shape, two registers exchanged (6 words)
//   0x4b0-0x640  Mapping, releases, second group   exact
//   0x640-0xaf0  Airplane, Car, Moto (3 sections)  exact
//   0xaf0-0xf2c  Moto, return, releases, literals  exact
//
// Round 8, two attempts (before: 3880 bytes with -fno-early-inlining):
// 1. The library templates of WorldTweakSwitchSelector.cpp, compare() in the library's order and no fitted flag: 13 words.
// 2. A constructor of Mapping and a registerInline for the type of the variable, in place of a type argument: 6 words.
//    With the constant argument, ipa-cp makes a clone of registerInline, and that extra copy reversed the stack slots of
//    the two temporary keys.
// What is left: both sizes have equal costs and conflicts in IRA, so the lower allocno number is coloured first and takes
// r4. IRA numbers in reverse order of the instructions and meets "key - node" first, which gives the node the lower
// number. In retail the key has it. WorldTweak::SwitchSelector has the same difference four times.
//
// Round 9, one attempt: this is not the effect of GCSE's hash buckets that BulletTraceManager's constructors show. Neither size
// is an expression that GCSE shares, so no label number reaches them. Checked with the constructor and Create of Update2Debugs and
// PhysicTweaks::Create in front, in one file (all three match there): the 6 words stay, and the two temporary keys exchange their
// stack slots as well (13 words). In retail SpawnZoneTweaker's constructors have the key in the lower register, too.
#include <stddef.h>

extern "C" {
size_t strlen(const char *text);
int memcmp(const void *left, const void *right, size_t size);
int sprintf(char *buffer, const char *format, ...);
}

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);

inline int __exchange_and_add_dispatch(int *value, int amount) { return __exchange_and_add(value, amount); }
}

namespace std {
template <class T> class new_allocator {
public:
    new_allocator() throw() {}
    new_allocator(const new_allocator &) throw() {}
    ~new_allocator() throw() {}
};
template <class T> class allocator : public new_allocator<T> {
public:
    allocator() throw() {}
    allocator(const allocator &other) throw() : new_allocator<T>(other) {}
    ~allocator() throw() {}
};

template <class T> inline const T &min(const T &left, const T &right)
{
    if (right < left)
        return right;
    return left;
}

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
    static int compare(const T *left, const T *right, size_t size) { return memcmp(left, right, size); }
};

template <class Char, class Traits, class Alloc> class basic_string {
    struct _Rep {
        void _M_destroy(const Alloc &allocator) throw();
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add_dispatch(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
        static _Rep &_S_empty_rep()
        {
            void *const storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        Char *_M_refdata() { return reinterpret_cast<Char *>(this + 1); }

        size_t length;
        size_t capacity;
        int references;
        static size_t _S_empty_rep_storage[];
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *text, const Alloc &allocator) : Alloc(allocator), _M_p(text) {}
        Char *_M_p;
    };

public:
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Alloc()) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    basic_string(const basic_string &other);
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    basic_string &operator=(const Char *text) { return assign(text); }
    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &assign(const basic_string &other);
    basic_string &assign(const Char *text) { return assign(text, Traits::length(text)); }
    basic_string &assign(const Char *text, size_t count);
    size_t size() const { return _M_rep()->length; }
    const Char *data() const { return _M_data(); }
    // Compares the common part first, then the lengths.
    int compare(const basic_string &other) const
    {
        size_t ownSize = this->size();
        size_t otherSize = other.size();
        const size_t length = min(ownSize, otherSize);
        int result = Traits::compare(_M_data(), other.data(), length);
        if (!result)
            result = _S_compare(ownSize, otherSize);
        return result;
    }
    static int _S_compare(size_t left, size_t right)
    {
        const ptrdiff_t difference = ptrdiff_t(left - right);
        if (difference > 0x7fffffff)
            return 0x7fffffff;
        else if (difference < -0x7fffffff - 1)
            return -0x7fffffff - 1;
        else
            return int(difference);
    }
    const Char *c_str() const { return _M_dataplus._M_p; }
    Alloc get_allocator() const { return _M_dataplus; }

private:
    Char *_M_data() const { return _M_dataplus._M_p; }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }

    _Alloc_hider _M_dataplus;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <class Char, class Traits, class Alloc>
inline bool operator<(const basic_string<Char, Traits, Alloc> &left, const basic_string<Char, Traits, Alloc> &right)
{
    return left.compare(right) < 0;
}

template <class T, class Alloc = allocator<T> > class vector {
public:
    void push_back(const T &value);
    size_t size() const { return last - first; }
    T *begin() const { return first; }
    T *end() const { return last; }
    bool empty() const { return first == last; }
    T &operator[](size_t index) { return first[index]; }

private:
    T *first;
    T *last;
    T *capacity;
};

template <class T> struct less {
    bool operator()(const T &left, const T &right) const { return left < right; }
};

template <class First, class Second> struct pair {
    First first;
    Second second;
};

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

template <class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value value;
};

template <class Value> struct _Rb_tree_iterator {
    _Rb_tree_iterator() : _M_node() {}
    explicit _Rb_tree_iterator(_Rb_tree_node<Value> *position) : _M_node(position) {}
    bool operator==(const _Rb_tree_iterator &other) const { return _M_node == other._M_node; }
    bool operator!=(const _Rb_tree_iterator &other) const { return _M_node != other._M_node; }

    Value *operator->() const { return &static_cast<_Rb_tree_node<Value> *>(_M_node)->value; }

    _Rb_tree_node_base *_M_node;
};

template <class Pair> struct _Select1st {
    template <class First, class Second> const First &operator()(const pair<First, Second> &value) const
    {
        return value.first;
    }
};

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc = allocator<Value> > class _Rb_tree {
    typedef _Rb_tree_node<Value> *_Link_type;

public:
    typedef _Rb_tree_iterator<Value> iterator;
    iterator end() { return iterator(static_cast<_Link_type>(&_M_impl._M_header)); }
    iterator find(const Key &key)
    {
        iterator position = _M_lower_bound(_M_begin(), _M_end(), key);
        return (position == end() || _M_impl._M_key_compare(key, _S_key(position._M_node))) ? end() : position;
    }

private:
    typedef const _Rb_tree_node<Value> *_Const_Link_type;
    typedef const _Rb_tree_node_base *_Const_Base_ptr;
    static const Value &_S_value(_Const_Link_type node) { return node->value; }
    static const Key &_S_key(_Const_Link_type node) { return KeyOfValue()(_S_value(node)); }
    static const Value &_S_value(_Const_Base_ptr node) { return static_cast<_Const_Link_type>(node)->value; }
    static const Key &_S_key(_Const_Base_ptr node) { return KeyOfValue()(_S_value(node)); }
    static _Link_type _S_left(_Rb_tree_node_base *node) { return static_cast<_Link_type>(node->left); }
    static _Link_type _S_right(_Rb_tree_node_base *node) { return static_cast<_Link_type>(node->right); }
    _Link_type _M_begin() { return static_cast<_Link_type>(_M_impl._M_header.parent); }
    _Link_type _M_end() { return static_cast<_Link_type>(&_M_impl._M_header); }
    iterator _M_lower_bound(_Link_type node, _Link_type bound, const Key &key)
    {
        while (node != 0)
            if (!_M_impl._M_key_compare(_S_key(node), key)) {
                bound = node;
                node = _S_left(node);
            } else {
                node = _S_right(node);
            }
        return iterator(bound);
    }

    struct _Rb_tree_impl : Alloc {
        Compare _M_key_compare;
        _Rb_tree_node_base _M_header;
        size_t _M_node_count;
    };

    _Rb_tree_impl _M_impl;
};

template <class Key, class T, class Compare = less<Key>, class Alloc = allocator<pair<const Key, T> > > class map {
    typedef _Rb_tree<Key, pair<const Key, T>, _Select1st<pair<const Key, T> >, Compare, Alloc> _Rep_type;

public:
    typedef typename _Rep_type::iterator iterator;
    iterator end() { return _M_t.end(); }
    iterator find(const Key &key) { return _M_t.find(key); }
    size_t count(const Key &key) { return _M_t.find(key) == _M_t.end() ? 0 : 1; }
    T &operator[](const Key &key);

private:
    _Rep_type _M_t;
};
}

namespace glitch {
class IDevice;
}

namespace glf {
namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

protected:
    enum Type { TYPE_FLOAT = 2, TYPE_BOOL = 4 };

    // What the menu knows about one registered variable.
    struct Mapping {
        Mapping(bool *variable) : type(TYPE_BOOL), variable(variable) {}

        Type type;
        void *variable;
        std::string range;
        std::string description;
    };

    // A node of the tree that groups the tweaks.
    struct Group {
        int unknown_00;
        std::vector<std::string> names;
        unsigned char unknown_10[12];
        Group *parent;

        void add(const char *name) { names.push_back(name); }
    };

    __attribute__((used)) void RegisterVariableName(const char *name)
    {
        if (variables.find(name) == variables.end())
            currentGroup->names.push_back(name);
    }
    void registerInline(const char *name, bool *variable)
    {
        RegisterVariableName(name);
        variables[name] = Mapping(variable);
    }

    __attribute__((used)) void SetRangeDesc(const char *name, const char *range, const char *description)
    {
        std::map<std::string, Mapping>::iterator position = variables.find(name);
        if (position != variables.end()) {
            position->second.range = range;
            position->second.description = description;
        }
    }

    std::map<std::string, Mapping> variables;
    unsigned char unknown_1c[32];
    Group *currentGroup;
    std::string instanceName;
    unsigned char unknown_44[16];
};
}
}

namespace glitch {
namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(void *instance) : instance(instance) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, float &value);
    void registerVariable(const char *name, std::string &value);
    void setRangeDesc(const char *name, const char *range, const char *description);
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
}
}

static const int HEIGHTMAP_LAYERS = 9;

extern bool gTogglePhysic;
extern bool gDrawDebugOnMap;
extern bool gDebugCollisionShape;
extern bool gDebugCollisionAABB;
extern bool gDebugCollisionFatAABB;
extern bool gDebugCollisionContactPair;
extern bool gDebugAllHeightmap;
extern bool gDebugWrongWay;
extern bool gDebugIntersectionQueue;
extern bool gDebugCollisionMesh;
extern bool gDebugBoundingBoxes;
extern bool gDebugPathFinding;
extern bool gDebugCurrentTriangle;
extern bool gDebugAStar;
extern bool gPrintShapeCount;
extern float gCollisionInstancingRadius;
extern bool gDebugJumpMarkers;
extern float g_planeMaxPitchRate;
extern float g_planeXYFallForce;
extern float g_planeZFallForce;
extern float g_planeThrottleZForceScaler;
extern float g_planeCoefAirDrag;
extern float g_planeMaxZControlLossSpeed;
extern float g_planeMaxControlLoss;
extern float g_planeUserInputPitchModScaler;
extern float g_planeXYPitchModScaler;
extern float g_planeZPitchModScaler;
extern float g_planeMaxNegZVelocity;
extern float g_planeMaxPosZVelocity;
extern float g_planeRollCapScaler;
extern float g_planeZRollForce;
extern float g_planeMinStallInfluence;
extern float g_planeSafeWaterLanding;
extern float g_planeFatalWaterLanding;
extern float g_planeSafeGroundLanding;
extern float g_planeFatalGroundLanding;
extern std::string btn;
extern bool g_overrideCarSpecs;
extern float g_mass;
extern float g_braking;
extern float g_frontRearRatio;
extern float g_frontRearRatioBreaking;
extern float g_frontRearRatioBreakingReturnTime;
extern float g_tireGrip;
extern float g_turning;
extern bool g_overrideMotoSpecs;
extern float g_springStiffness;
extern float g_springDamping;
extern float g_springLengthOverWheel;
extern float g_springLengthUnderWheel;
extern float g_massMoto;
extern float g_brakingMoto;
extern float g_tireGripMoto;
extern float g_tireGripBrakingFactorMoto;
extern float g_turningMoto;
extern float g_frontRearRatioMoto;
extern float g_frontRearRatioBreakingMoto;
extern bool gDebugHeightmap[HEIGHTMAP_LAYERS];

// Debugger panel for the physics and the vehicles.
class PhysicTweaks : public glitch::debugger::CTweakable {
public:
    PhysicTweaks(glitch::IDevice *device);
    virtual ~PhysicTweaks() {}
    virtual void onSetValue(const std::string &name);
};

PhysicTweaks::PhysicTweaks(glitch::IDevice *device) : CTweakable(device)
{
    instanceName = "Physic";
    pushGroup("General");
    registerVariable("gTogglePhysic", gTogglePhysic);
    registerVariable("gDrawDebugOnMap", gDrawDebugOnMap);
    registerVariable("gDebugCollisionShape", gDebugCollisionShape);
    registerVariable("gDebugCollisionAABB", gDebugCollisionAABB);
    registerVariable("gDebugCollisionFatAABB", gDebugCollisionFatAABB);
    registerVariable("gDebugCollisionContactPair", gDebugCollisionContactPair);
    registerVariable("gDebugAllHeightmap", gDebugAllHeightmap);
    registerVariable("gDebugWrongWay", gDebugWrongWay);
    registerVariable("gDebugIntersectionQueue", gDebugIntersectionQueue);
    registerVariable("gDebugCollisionMesh", gDebugCollisionMesh);
    registerVariable("gDebugBoundingBoxes", gDebugBoundingBoxes);
    registerVariable("gDebugPathFinding", gDebugPathFinding);
    registerVariable("gDebugCurrentTriangle", gDebugCurrentTriangle);
    registerVariable("gDebugAStar", gDebugAStar);
    registerVariable("gPrintShapeCount", gPrintShapeCount);
    registerVariable("gCollisionInstancingRadius", gCollisionInstancingRadius);
    setRangeDesc("gCollisionInstancingRadius", "[0,10000]", "");
    registerVariable("gDebugJumpMarkers", gDebugJumpMarkers);
    popGroup();
    pushGroup("heightmap");
    const char *layers[HEIGHTMAP_LAYERS] = { "road", "sidewalk", "park", "buildingBase", "intersection", "cliff", "water", "deathWater", "other" };
    for (int i = 0; i < HEIGHTMAP_LAYERS; ++i) {
        char name[256];
        sprintf(name, "show %s", layers[i]);
        registerInline(name, &gDebugHeightmap[i]);
    }
    registerVariable("gDebugAllHeightmap", gDebugAllHeightmap);
    popGroup();
    pushGroup("Airplane");
    registerVariable("max pitch rate (deg)", g_planeMaxPitchRate);
    registerVariable("fall force (XY)", g_planeXYFallForce);
    registerVariable("fall force (Z)", g_planeZFallForce);
    registerVariable("throttle force scaler (Z)", g_planeThrottleZForceScaler);
    registerVariable("air drag force", g_planeCoefAirDrag);
    registerVariable("max control loss speed (cm/s)", g_planeMaxZControlLossSpeed);
    registerVariable("max control loss (%)", g_planeMaxControlLoss);
    registerVariable("scale user input pitch influence (%)", g_planeUserInputPitchModScaler);
    registerVariable("scale xy velocity pitch influence (%)", g_planeXYPitchModScaler);
    registerVariable("scale z velocity pitch influence (%)", g_planeZPitchModScaler);
    registerVariable("max up speed (km/h)", g_planeMaxNegZVelocity);
    registerVariable("max down speed (km/h)", g_planeMaxPosZVelocity);
    registerVariable("scale roll capping influence (%)", g_planeRollCapScaler);
    registerVariable("roll force (Z)", g_planeZRollForce);
    registerVariable("min stall influence on pitch (%)", g_planeMinStallInfluence);
    registerVariable("safe water landing speed (km/h)", g_planeSafeWaterLanding);
    registerVariable("fatal water landing speed (km/h)", g_planeFatalWaterLanding);
    registerVariable("safe ground landing speed (km/h)", g_planeSafeGroundLanding);
    registerVariable("fatal ground landing speed (km/h)", g_planeFatalGroundLanding);
    popGroup();
    pushGroup("Car");
    registerVariable("Refresh", btn);
    registerVariable("OverrideCarSpecs", g_overrideCarSpecs);
    registerVariable("mass", g_mass);
    setRangeDesc("mass", "[1.0,7000.0]", "");
    registerVariable("braking", g_braking);
    setRangeDesc("braking", "[0.0,50000.0]", "");
    registerVariable("frontRearRatio", g_frontRearRatio);
    setRangeDesc("frontRearRatio", "[0,1.0]", "");
    registerVariable("frontRearRatioBreaking", g_frontRearRatioBreaking);
    setRangeDesc("frontRearRatioBreaking", "[0,1.0]", "");
    registerVariable("frontRearRatioBreakingReturnTime", g_frontRearRatioBreakingReturnTime);
    setRangeDesc("frontRearRatioBreakingReturnTime", "[0.001,5.0]", "");
    registerVariable("tireGrip", g_tireGrip);
    setRangeDesc("tireGrip", "[0,20.0]", "");
    registerVariable("turning", g_turning);
    setRangeDesc("turning", "[0,180.0]", "");
    popGroup();
    pushGroup("Moto");
    registerVariable("RefreshMoto", btn);
    registerVariable("OverrideMotoSpecs", g_overrideMotoSpecs);
    registerVariable("springStiffness", g_springStiffness);
    setRangeDesc("springStiffness", "[0.0,100.0]", "");
    registerVariable("springDamping", g_springDamping);
    setRangeDesc("springDamping", "[0.0,100.0]", "");
    registerVariable("springLengthOverWheel", g_springLengthOverWheel);
    setRangeDesc("springLengthOverWheel", "[0.0,100.0]", "");
    registerVariable("springLengthUnderWheel", g_springLengthUnderWheel);
    setRangeDesc("springLengthUnderWheel", "[0.0,100.0]", "");
    registerVariable("mass(moto)", g_massMoto);
    setRangeDesc("mass(moto)", "[1.0,400.0]", "");
    registerVariable("braking(moto)", g_brakingMoto);
    setRangeDesc("braking(moto)", "[0.0,5000.0]", "");
    registerVariable("tireGrip(moto)", g_tireGripMoto);
    setRangeDesc("tireGrip(moto)", "[0,2.0]", "");
    registerVariable("tireGripBrakingFactor(moto)", g_tireGripBrakingFactorMoto);
    setRangeDesc("tireGripBrakingFactor(moto)", "[0,1.0]", "");
    registerVariable("turning(moto)", g_turningMoto);
    setRangeDesc("turning(moto)", "[0,180.0]", "");
    registerVariable("frontRearRatioMoto", g_frontRearRatioMoto);
    setRangeDesc("frontRearRatioMoto", "[0,1.0]", "");
    registerVariable("frontRearRatioBreakingMoto", g_frontRearRatioBreakingMoto);
    setRangeDesc("frontRearRatioBreakingMoto", "[0,1.0]", "");
    popGroup();
}
