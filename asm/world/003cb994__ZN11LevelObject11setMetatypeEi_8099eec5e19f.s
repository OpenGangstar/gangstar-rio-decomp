/* _ZN11LevelObject11setMetatypeEi
 * LevelObject::setMetatype(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5900
 * Address: 0x003cb994  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 5900
 * Status: analysis listing
 */

003cb994 <_ZN11LevelObject11setMetatypeEi>:
  3cb994:	e590300c 	ldr	r3, [r0, #12]
  3cb998:	e1a02301 	lsl	r2, r1, #6
  3cb99c:	e5801050 	str	r1, [r0, #80]
  3cb9a0:	e0421181 	sub	r1, r2, r1, lsl #3
  3cb9a4:	e5933010 	ldr	r3, [r3, #16]
  3cb9a8:	e0831001 	add	r1, r3, r1
  3cb9ac:	e580104c 	str	r1, [r0, #76]
  3cb9b0:	e12fff1e 	bx	lr
