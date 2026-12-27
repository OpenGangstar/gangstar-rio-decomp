/* _ZNK11LevelObject11getIdStringEv
 * LevelObject::getIdString() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30580
 * Address: 0x003cdc20  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 30580
 * Status: analysis listing
 */

003cdc20 <_ZNK11LevelObject11getIdStringEv>:
  3cdc20:	e59f3014 	ldr	r3, [pc, #20]	; 3cdc3c <_ZNK11LevelObject11getIdStringEv+0x1c>
  3cdc24:	e59f2014 	ldr	r2, [pc, #20]	; 3cdc40 <_ZNK11LevelObject11getIdStringEv+0x20>
  3cdc28:	e08f3003 	add	r3, pc, r3
  3cdc2c:	e7932002 	ldr	r2, [r3, r2]
  3cdc30:	e282200c 	add	r2, r2, #12	; 0xc
  3cdc34:	e5802000 	str	r2, [r0]
  3cdc38:	e12fff1e 	bx	lr
  3cdc3c:	00ab787c 	.word	0x00ab787c
  3cdc40:	00002a74 	.word	0x00002a74
