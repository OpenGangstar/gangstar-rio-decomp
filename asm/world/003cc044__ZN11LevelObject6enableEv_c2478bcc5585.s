/* _ZN11LevelObject6enableEv
 * LevelObject::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17485
 * Address: 0x003cc044  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 17485
 * Status: analysis listing
 */

003cc044 <_ZN11LevelObject6enableEv>:
  3cc044:	e92d4070 	push	{r4, r5, r6, lr}
  3cc048:	e5903008 	ldr	r3, [r0, #8]
  3cc04c:	e1a04000 	mov	r4, r0
  3cc050:	e3c33b02 	bic	r3, r3, #2048	; 0x800
  3cc054:	e5803008 	str	r3, [r0, #8]
  3cc058:	eb000065 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  3cc05c:	e3500000 	cmp	r0, #0	; 0x0
  3cc060:	18bd8070 	popne	{r4, r5, r6, pc}
  3cc064:	e5943008 	ldr	r3, [r4, #8]
  3cc068:	e1a00004 	mov	r0, r4
  3cc06c:	e3833003 	orr	r3, r3, #3	; 0x3
  3cc070:	e5843008 	str	r3, [r4, #8]
  3cc074:	ebfffe4e 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  3cc078:	e3500000 	cmp	r0, #0	; 0x0
  3cc07c:	0a000023 	beq	3cc110 <_ZN11LevelObject6enableEv+0xcc>
  3cc080:	e5941024 	ldr	r1, [r4, #36]
  3cc084:	e3510000 	cmp	r1, #0	; 0x0
  3cc088:	0a000018 	beq	3cc0f0 <_ZN11LevelObject6enableEv+0xac>
  3cc08c:	e59f308c 	ldr	r3, [pc, #140]	; 3cc120 <_ZN11LevelObject6enableEv+0xdc>
  3cc090:	e2845024 	add	r5, r4, #36	; 0x24
  3cc094:	e79f0003 	ldr	r0, [pc, r3]
  3cc098:	eb008856 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  3cc09c:	e1a01005 	mov	r1, r5
  3cc0a0:	e5903000 	ldr	r3, [r0]
  3cc0a4:	e1a0e00f 	mov	lr, pc
  3cc0a8:	e593f070 	ldr	pc, [r3, #112]
  3cc0ac:	e1a00005 	mov	r0, r5
  3cc0b0:	eb00a2f0 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3cc0b4:	e3a01001 	mov	r1, #1	; 0x1
  3cc0b8:	e5903000 	ldr	r3, [r0]
  3cc0bc:	e1a0e00f 	mov	lr, pc
  3cc0c0:	e593f054 	ldr	pc, [r3, #84]
  3cc0c4:	e594300c 	ldr	r3, [r4, #12]
  3cc0c8:	e1a01004 	mov	r1, r4
  3cc0cc:	e1a00003 	mov	r0, r3
  3cc0d0:	e5933000 	ldr	r3, [r3]
  3cc0d4:	e1a0e00f 	mov	lr, pc
  3cc0d8:	e593f008 	ldr	pc, [r3, #8]
  3cc0dc:	e1a01004 	mov	r1, r4
  3cc0e0:	e594000c 	ldr	r0, [r4, #12]
  3cc0e4:	e3a02000 	mov	r2, #0	; 0x0
  3cc0e8:	e8bd4070 	pop	{r4, r5, r6, lr}
  3cc0ec:	ea0846d9 	b	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  3cc0f0:	e594c000 	ldr	ip, [r4]
  3cc0f4:	e1a00004 	mov	r0, r4
  3cc0f8:	e1a02001 	mov	r2, r1
  3cc0fc:	e3a03001 	mov	r3, #1	; 0x1
  3cc100:	e1a0e00f 	mov	lr, pc
  3cc104:	e59cf004 	ldr	pc, [ip, #4]
  3cc108:	e1a00004 	mov	r0, r4
  3cc10c:	ebfffe50 	bl	3cba54 <_ZN11LevelObject16initSunOcclusionEv>
  3cc110:	e5943024 	ldr	r3, [r4, #36]
  3cc114:	e3530000 	cmp	r3, #0	; 0x0
  3cc118:	1affffdb 	bne	3cc08c <_ZN11LevelObject6enableEv+0x48>
  3cc11c:	eaffffe8 	b	3cc0c4 <_ZN11LevelObject6enableEv+0x80>
  3cc120:	00abb9c4 	.word	0x00abb9c4
