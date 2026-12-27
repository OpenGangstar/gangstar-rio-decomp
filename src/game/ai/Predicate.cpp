// FLAGS: -O3 -fno-strict-aliasing
// Adapted from the matched Miami Vindication Predicate.cpp. Rio reads the
// targets from the object directly.
//
// Predicate::evaluate runs a prefix expression that is stored as a list of ints: values below
// 0 are literals, 1..23 are operators and values from 24 on are non-negative literals
// (value - 24). The operator and target names are descriptive.
extern "C" long lrand48();

class LevelObject {
public:
    virtual void unknownSlot00();
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual int getProperty(int id) const;
};

// The object that a target operator is evaluated on; that it is a Character is inferred.
class Character : public LevelObject {
public:
    unsigned char unknown_004[2096];
    LevelObject* aiSource;
    LevelObject* aiDestination;
    LevelObject* aiVehicle;
    unsigned char unknown_840[288];
    LevelObject* aiTarget;
};

class Predicate {
public:
    enum Operator {
        And = 1,
        Or,
        Xor,
        Not,
        BitAnd,
        BitOr,
        BitXor,
        BitNot,
        Less,
        LessEqual,
        Equal,
        GreaterEqual,
        Greater,
        Add,
        Subtract,
        Multiply,
        Divide,
        Negate,
        Modulo,
        Random,
        Target,
        Property,
        Unknown23, // no code handles this value
        FirstLiteral
    };

    static int evaluate(int*& program, const LevelObject* object, bool skip);
};

// Evaluates the expression at program and moves program past it. With skip set the operands are
// only stepped over: properties are not read and no random number is drawn.
int Predicate::evaluate(int*& program, const LevelObject* object, bool skip)
{
    int value = *program++;
    if (value >= 0) {
        if (value < FirstLiteral) {
            switch (value) {
            case And: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip || !left);
                return left && right;
            }
            case Or: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip || left);
                return left || right;
            }
            case Xor: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return (left && !right) || (!left && right);
            }
            case Not:
                return !evaluate(program, object, skip);
            case BitAnd: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left & right;
            }
            case BitOr: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left | right;
            }
            case BitXor: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left ^ right;
            }
            case BitNot:
                return ~evaluate(program, object, skip);
            case Less: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left < right;
            }
            case LessEqual: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left <= right;
            }
            case Equal: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left == right;
            }
            case GreaterEqual: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left >= right;
            }
            case Greater: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left > right;
            }
            case Add: {
                int left = evaluate(program, object, skip);
                return left + evaluate(program, object, skip);
            }
            case Subtract: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left - right;
            }
            case Multiply: {
                int left = evaluate(program, object, skip);
                return left * evaluate(program, object, skip);
            }
            case Divide: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left / right;
            }
            case Negate:
                return -evaluate(program, object, skip);
            case Modulo: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left % right;
            }
            case Random: {
                int range = evaluate(program, object, skip);
                if (skip)
                    return range;
                return lrand48() % range;
            }
            case Target:
                switch (evaluate(program, object, skip)) {
                case 0: // the object itself
                    break;
                case 1:
                    object = static_cast<const Character*>(object)->aiSource;
                    break;
                case 2:
                    object = static_cast<const Character*>(object)->aiDestination;
                    break;
                case 3:
                    object = static_cast<const Character*>(object)->aiTarget;
                    break;
                case 4:
                    object = static_cast<const Character*>(object)->aiVehicle;
                    break;
                }
                return evaluate(program, object, skip);
            case Property: {
                int id = *program++ - FirstLiteral;
                if (skip || !object)
                    return id;
                return object->getProperty(id);
            }
            default:
                return 0;
            }
        }
        value -= FirstLiteral;
    }
    return value;
}
