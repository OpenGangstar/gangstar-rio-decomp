/* _ZNK11LevelObject7isActorEv
 * LevelObject::isActor() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32112
 * Address: 0x003cba1c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 32112
 * Status: analysis listing
 */

003cba1c <_ZNK11LevelObject7isActorEv>:
  3cba1c:	e5903030 	ldr	r3, [r0, #48]
  3cba20:	e513300c 	ldr	r3, [r3, #-12]
  3cba24:	e3530000 	cmp	r3, #0	; 0x0
  3cba28:	0a000001 	beq	3cba34 <_ZNK11LevelObject7isActorEv+0x18>
  3cba2c:	e3a00001 	mov	r0, #1	; 0x1
  3cba30:	e12fff1e 	bx	lr
  3cba34:	e59f3008 	ldr	r3, [pc, #8]	; 3cba44 <_ZNK11LevelObject7isActorEv+0x28>
  3cba38:	e1a01000 	mov	r1, r0
  3cba3c:	e79f0003 	ldr	r0, [pc, r3]
  3cba40:	ea084c33 	b	5deb14 <_ZNK17GameObjectManager8HasAliasEPK11LevelObject>
  3cba44:	00abd068 	.word	0x00abd068
