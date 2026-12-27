# Source forms that gave retail's code

Collected from matched functions. Check a pattern against the function at hand
before relying on it: each only says what worked elsewhere.

## Which calls are expanded

- See UNITS.md first. `-fdump-ipa-inline` shows what was expanded and why,
  `-fdump-tree-optimized` the result.
- An explicit instance of a library member (`push_back`, `_M_check_len`, `size`,
  `string::find`, `vector3d::getLength`, `operator+`) keeps it a call, delays
  its expansion, and can decide ties.
- `__attribute__((used))` on a real small inline helper delays its expansion
  until after branch prediction, which fixes block order. This includes the
  out-of-class string functions of libstdc++ (`assign`, `_M_mutate`,
  `_M_replace_safe`, `_M_clone`, `_M_copy`, `_M_grab`).
- An explicit instance of the string constructor can replace
  `-fno-early-inlining`.
- Explicit instances of string members (`_Rep::_M_grab`, `operator=`,
  `operator+=(const char *)`) set expansion and the order of cold blocks.
- Instantiate the destructors of string and `intrusive_ptr` together for
  `delete[]` of structs. Explicit instances of the copy constructor,
  `operator=` or destructor of `intrusive_ptr` choose which are expanded and
  the stack slots of equal size.
- For vector growth that is expanded in place, keep the unused first half of
  `_M_insert_aux` and use the iterator difference.
- `extern template` together with an `inline` body expands a member late and
  fixes the stack order of temporaries.
- `GAME_COPY_ADVANCES_RESULT` in LibraryContainers.h, with
  `-fno-tree-copy-prop`, fixes vector growth that keeps the insert position.
- An implicit constructor emits C1 only and leaves more of the budget.
- A `vector::resize` without a visible body stays a call.
- Duplicated source instead of a helper reproduces repeated calls.

## Order of blocks

- `-fdump-rtl-bbro` lists blocks and frequencies. Cold blocks follow falling
  frequency; compare them with `-fdump-tree-profile-details-blocks`.
- A helper that is not expanded early counts as a call and makes its block cold.
  Writing its text out fixes that.
- An explicit `operator->` instance of `intrusive_ptr` changes the probability
  of assertions. A guard object with a destructor (unmap) orders cold
  assertion blocks.
- Calling `intrusive_ptr_add_ref(px)` through the counter base adds the null
  check of the cast, which hides the call from branch prediction and fixes the
  order of early assertion blocks.
- `if (p) return;` against `if (!p) { ... }`; nested `if` against `&&`; an early
  `continue`; a trailing `continue`, which moves a loop body out of line; an
  empty `case N: break;`; a repeated `else` call.
- `switch` instead of `if (type == N)` avoids the unlikely-call guess. The
  order of cases decides ties.
- A helper with `if (x) return true; return false;` differs from `return x;`.
  In `isOnHeap()` and `IsNull()` it fixes cold blocks and registers.
- `a && b` in an inline bool member or in a named bool changes block order.
  Naming both float products of an `||` puts its block out of line.
- `const bool x = ...; if (x && ...) ... else if (!x)` replaces a hint.
- Values reused across a cold path mean that retail's block was colder.
- `count > 0 && items[0]` threads repeated tests.
- As a last resort, and counted as a hint: an inline
  `equals(const T &, const T &)` on a bool makes GCC guess 28 percent.
- `while (i++ < last)` keeps the loop test at the top.

## Registers, stack and scheduling

- Declaring zeroed vectors after the loop index changes scheduling.
- Declare scene nodes as `intrusive_ptr`, not as raw pointers. Test one through
  `unspecified_bool_type`, clear it with `p = intrusive_ptr<T>()`.
- Use an external `atomicAdd(&references, 1)`, not `__sync_*`.
- Copying a changed parameter into a local lowers its register priority.
- `int i` against `size()` keeps the unreduced index; casting the index to
  unsigned flips the compare.
- `static_cast<int>(count)` on an unsigned count swaps the operands of the loop
  compare.
- `int next; const unsigned int i = next++;` keeps both indices alive.
- Same-type locals share a stack slot only if each branch is a real block. An
  inline wrapper reverses stack temporaries. The nesting depth of members and
  helpers decides the stack slots of allocators.
- `char` arrays inside types move stack slots under `-fstack-protector`.
- A reference local to a member vector computes the address early.
- The return type of a callee changes scheduling even if the result is unused.
- An argument register that seems to be set for nothing can mean that an
  indirect call has one more argument.
- Moving a constructor's `memcpy` into a setter can fix scratch registers.
- A member object with its own destructor fixes release order. A reference
  count in a non-virtual base is stored before the vtable pointer.
- In the string constructor from a range, the test
  `first == last && allocator == Allocator()` and the true return types of
  callees (such as `unsigned short`) fix spill slots.
- Returning a constructed struct fixes store order. Initialise a result first
  instead of assigning it in each branch.
- Separate `_S_value` and `_S_key` for links and base pointers fix the stack
  slots of a map search.

## Floating point and vectors

- Loading y before x changes the order of multiply operands. An inline helper
  that takes a `const float &` scale fixes `fmacs` operands.
- For binary vector `+` and `-`, copy the left operand and then `+=` or `-=`
  each member.
- A member `operator+=` of a vector can fix the order of a later comparison.
- `x *= y` in place stops a division from moving past calls. Name a quotient so
  that `1 - a/b` stays `fsubs`. `/ 2.0f` and `* 0.5f` differ.
- `!(a <= b)` instead of `a > b` gives `bhi`. For swapped `fcmpes` operands,
  write the call inside the comparison.
- Normalise a vector inside each branch, or through a by-value helper.
- An array `float[4]` stays in memory where separate fields go to registers. A
  local array fixes the order of constants.
- `min` and `max` that take `const T &`, with named intermediates, give
  retail's comparisons.
- `(unsigned char)(unsigned int)(x * 255.0f)` gives the extra `uxtb`.

## Types

- `b2FixtureDef` assigns its members in the constructor body; `b2Vec2` needs
  real constructors.
- `b2Shape` and its derived shapes need their constructors as in Box2D.
- `vector::empty()` as `begin() == end()` on `__normal_iterator`, with a plain
  `while`, replaces `-fno-tree-ch`. Clamp a capacity with `?:`.
- Use real list iterators, not node pointers.
- `string::find` with count 0 returns the position unchecked.
- A faithful `vector` has `__normal_iterator`, `begin() + n` and real destroy
  loops.
- `SColor` has 8-bit bit fields.
- `gameswf::String` is a union with a signed char length, and its class name is
  `StringI`. `ASObject::setMember` returns `bool`.
- `strcmp(s, "") != 0` gives `ldrb` where `*s` gives `ldrsb`.
- `vector3df(node->getAbsolutePosition())` gives retail's copy order.
