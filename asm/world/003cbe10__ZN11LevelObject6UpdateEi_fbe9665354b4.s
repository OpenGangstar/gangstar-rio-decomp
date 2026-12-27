/* _ZN11LevelObject6UpdateEi
 * LevelObject::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31658
 * Address: 0x003cbe10  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 31658
 * Status: analysis listing
 */

003cbe10 <_ZN11LevelObject6UpdateEi>:
  3cbe10:	e92d4010 	push	{r4, lr}
  3cbe14:	e1a04000 	mov	r4, r0
  3cbe18:	ebfffee5 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  3cbe1c:	e3500000 	cmp	r0, #0	; 0x0
  3cbe20:	0a000005 	beq	3cbe3c <_ZN11LevelObject6UpdateEi+0x2c>
  3cbe24:	e5941024 	ldr	r1, [r4, #36]
  3cbe28:	e3510000 	cmp	r1, #0	; 0x0
  3cbe2c:	0a00000e 	beq	3cbe6c <_ZN11LevelObject6UpdateEi+0x5c>
  3cbe30:	e5943008 	ldr	r3, [r4, #8]
  3cbe34:	e3130002 	tst	r3, #2	; 0x2
  3cbe38:	0a000006 	beq	3cbe58 <_ZN11LevelObject6UpdateEi+0x48>
  3cbe3c:	e1a00004 	mov	r0, r4
  3cbe40:	eb000015 	bl	3cbe9c <_ZN11LevelObject9updateLodEv>
  3cbe44:	e1a00004 	mov	r0, r4
  3cbe48:	e5943000 	ldr	r3, [r4]
  3cbe4c:	e1a0e00f 	mov	lr, pc
  3cbe50:	e593f0ec 	ldr	pc, [r3, #236]
  3cbe54:	e8bd8010 	pop	{r4, pc}
  3cbe58:	e5943000 	ldr	r3, [r4]
  3cbe5c:	e1a00004 	mov	r0, r4
  3cbe60:	e1a0e00f 	mov	lr, pc
  3cbe64:	e593f008 	ldr	pc, [r3, #8]
  3cbe68:	eafffff3 	b	3cbe3c <_ZN11LevelObject6UpdateEi+0x2c>
  3cbe6c:	e5943008 	ldr	r3, [r4, #8]
  3cbe70:	e3130002 	tst	r3, #2	; 0x2
  3cbe74:	0afffff0 	beq	3cbe3c <_ZN11LevelObject6UpdateEi+0x2c>
  3cbe78:	e594c000 	ldr	ip, [r4]
  3cbe7c:	e1a00004 	mov	r0, r4
  3cbe80:	e1a02001 	mov	r2, r1
  3cbe84:	e3a03001 	mov	r3, #1	; 0x1
  3cbe88:	e1a0e00f 	mov	lr, pc
  3cbe8c:	e59cf004 	ldr	pc, [ip, #4]
  3cbe90:	e1a00004 	mov	r0, r4
  3cbe94:	ebfffeee 	bl	3cba54 <_ZN11LevelObject16initSunOcclusionEv>
  3cbe98:	eaffffe7 	b	3cbe3c <_ZN11LevelObject6UpdateEi+0x2c>
