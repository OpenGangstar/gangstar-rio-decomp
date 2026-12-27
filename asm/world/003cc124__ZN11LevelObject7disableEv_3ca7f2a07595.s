/* _ZN11LevelObject7disableEv
 * LevelObject::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10761
 * Address: 0x003cc124  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 10761
 * Status: analysis listing
 */

003cc124 <_ZN11LevelObject7disableEv>:
  3cc124:	e92d4070 	push	{r4, r5, r6, lr}
  3cc128:	e1a04000 	mov	r4, r0
  3cc12c:	eb000030 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  3cc130:	e3500000 	cmp	r0, #0	; 0x0
  3cc134:	08bd8070 	popeq	{r4, r5, r6, pc}
  3cc138:	e1a00004 	mov	r0, r4
  3cc13c:	eb0006f3 	bl	3cdd10 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv>
  3cc140:	e5942024 	ldr	r2, [r4, #36]
  3cc144:	e5943008 	ldr	r3, [r4, #8]
  3cc148:	e3520000 	cmp	r2, #0	; 0x0
  3cc14c:	e594500c 	ldr	r5, [r4, #12]
  3cc150:	e3c33b02 	bic	r3, r3, #2048	; 0x800
  3cc154:	e3c33003 	bic	r3, r3, #3	; 0x3
  3cc158:	e5843008 	str	r3, [r4, #8]
  3cc15c:	0a00000f 	beq	3cc1a0 <_ZN11LevelObject7disableEv+0x7c>
  3cc160:	e2846024 	add	r6, r4, #36	; 0x24
  3cc164:	e1a00006 	mov	r0, r6
  3cc168:	eb00a2c2 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3cc16c:	e3a01000 	mov	r1, #0	; 0x0
  3cc170:	e5903000 	ldr	r3, [r0]
  3cc174:	e1a0e00f 	mov	lr, pc
  3cc178:	e593f054 	ldr	pc, [r3, #84]
  3cc17c:	e1a00006 	mov	r0, r6
  3cc180:	eb00a2bc 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3cc184:	e5903000 	ldr	r3, [r0]
  3cc188:	e1a0e00f 	mov	lr, pc
  3cc18c:	e593f07c 	ldr	pc, [r3, #124]
  3cc190:	e1a00004 	mov	r0, r4
  3cc194:	ebfffe06 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  3cc198:	e3500000 	cmp	r0, #0	; 0x0
  3cc19c:	1a00000f 	bne	3cc1e0 <_ZN11LevelObject7disableEv+0xbc>
  3cc1a0:	e5953000 	ldr	r3, [r5]
  3cc1a4:	e1a01004 	mov	r1, r4
  3cc1a8:	e1a00005 	mov	r0, r5
  3cc1ac:	e1a0e00f 	mov	lr, pc
  3cc1b0:	e593f008 	ldr	pc, [r3, #8]
  3cc1b4:	e1a00005 	mov	r0, r5
  3cc1b8:	e1a01004 	mov	r1, r4
  3cc1bc:	e3a02002 	mov	r2, #2	; 0x2
  3cc1c0:	eb0846a4 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  3cc1c4:	e594204c 	ldr	r2, [r4, #76]
  3cc1c8:	e1a00004 	mov	r0, r4
  3cc1cc:	e5943000 	ldr	r3, [r4]
  3cc1d0:	e5921010 	ldr	r1, [r2, #16]
  3cc1d4:	e1a0e00f 	mov	lr, pc
  3cc1d8:	e593f048 	ldr	pc, [r3, #72]
  3cc1dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  3cc1e0:	e5943000 	ldr	r3, [r4]
  3cc1e4:	e1a00004 	mov	r0, r4
  3cc1e8:	e1a0e00f 	mov	lr, pc
  3cc1ec:	e593f008 	ldr	pc, [r3, #8]
  3cc1f0:	eaffffea 	b	3cc1a0 <_ZN11LevelObject7disableEv+0x7c>
