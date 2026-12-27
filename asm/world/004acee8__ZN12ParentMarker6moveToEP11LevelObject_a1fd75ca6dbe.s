/* _ZN12ParentMarker6moveToEP11LevelObject
 * ParentMarker::moveTo(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3389
 * Address: 0x004acee8  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 3389
 * Status: analysis listing
 */

004acee8 <_ZN12ParentMarker6moveToEP11LevelObject>:
  4acee8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4aceec:	e1a04000 	mov	r4, r0
  4acef0:	e24dd014 	sub	sp, sp, #20	; 0x14
  4acef4:	e5913000 	ldr	r3, [r1]
  4acef8:	e5942000 	ldr	r2, [r4]
  4acefc:	e1a00001 	mov	r0, r1
  4acf00:	e1a05001 	mov	r5, r1
  4acf04:	e28d6004 	add	r6, sp, #4	; 0x4
  4acf08:	e5927084 	ldr	r7, [r2, #132]
  4acf0c:	e1a0e00f 	mov	lr, pc
  4acf10:	e593f070 	ldr	pc, [r3, #112]
  4acf14:	e1a01000 	mov	r1, r0
  4acf18:	e1a00004 	mov	r0, r4
  4acf1c:	e12fff37 	blx	r7
  4acf20:	e5942000 	ldr	r2, [r4]
  4acf24:	e1a01005 	mov	r1, r5
  4acf28:	e5953000 	ldr	r3, [r5]
  4acf2c:	e1a00006 	mov	r0, r6
  4acf30:	e592507c 	ldr	r5, [r2, #124]
  4acf34:	e1a0e00f 	mov	lr, pc
  4acf38:	e593f06c 	ldr	pc, [r3, #108]
  4acf3c:	e1a00004 	mov	r0, r4
  4acf40:	e1a01006 	mov	r1, r6
  4acf44:	e12fff35 	blx	r5
  4acf48:	e28dd014 	add	sp, sp, #20	; 0x14
  4acf4c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
