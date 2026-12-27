/* _ZN14ScriptCommands19ObjectSpawnFromList5spawnEi
 * ScriptCommands::ObjectSpawnFromList::spawn(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8159
 * Address: 0x00609cf8  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8159
 * Status: analysis listing
 */

00609cf8 <_ZN14ScriptCommands19ObjectSpawnFromList5spawnEi>:
  609cf8:	e92d4030 	push	{r4, r5, lr}
  609cfc:	e59f5090 	ldr	r5, [pc, #144]	; 609d94 <_ZN14ScriptCommands19ObjectSpawnFromList5spawnEi+0x9c>
  609d00:	e59f3090 	ldr	r3, [pc, #144]	; 609d98 <_ZN14ScriptCommands19ObjectSpawnFromList5spawnEi+0xa0>
  609d04:	e24dd00c 	sub	sp, sp, #12	; 0xc
  609d08:	e08f5005 	add	r5, pc, r5
  609d0c:	e1a01000 	mov	r1, r0
  609d10:	e7950003 	ldr	r0, [r5, r3]
  609d14:	ebff4e19 	bl	5dd580 <_ZN17GameObjectManager15SpawnGameObjectEi>
  609d18:	e590204c 	ldr	r2, [r0, #76]
  609d1c:	e1a04000 	mov	r4, r0
  609d20:	e5903000 	ldr	r3, [r0]
  609d24:	e5921010 	ldr	r1, [r2, #16]
  609d28:	e1a0e00f 	mov	lr, pc
  609d2c:	e593f048 	ldr	pc, [r3, #72]
  609d30:	e5943000 	ldr	r3, [r4]
  609d34:	e1a00004 	mov	r0, r4
  609d38:	e1a0e00f 	mov	lr, pc
  609d3c:	e593f040 	ldr	pc, [r3, #64]
  609d40:	e59f3054 	ldr	r3, [pc, #84]	; 609d9c <_ZN14ScriptCommands19ObjectSpawnFromList5spawnEi+0xa4>
  609d44:	e7953003 	ldr	r3, [r5, r3]
  609d48:	e283200c 	add	r2, r3, #12	; 0xc
  609d4c:	e5931008 	ldr	r1, [r3, #8]
  609d50:	e3510000 	cmp	r1, #0	; 0x0
  609d54:	b3a01000 	movlt	r1, #0	; 0x0
  609d58:	b5831008 	strlt	r1, [r3, #8]
  609d5c:	e5940030 	ldr	r0, [r4, #48]
  609d60:	e28d1004 	add	r1, sp, #4	; 0x4
  609d64:	e240000c 	sub	r0, r0, #12	; 0xc
  609d68:	e5903008 	ldr	r3, [r0, #8]
  609d6c:	e3530000 	cmp	r3, #0	; 0x0
  609d70:	b3a03000 	movlt	r3, #0	; 0x0
  609d74:	b5803008 	strlt	r3, [r0, #8]
  609d78:	b5940030 	ldrlt	r0, [r4, #48]
  609d7c:	e5842030 	str	r2, [r4, #48]
  609d80:	b240000c 	sublt	r0, r0, #12	; 0xc
  609d84:	ebf7ecb5 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  609d88:	e1a00004 	mov	r0, r4
  609d8c:	e28dd00c 	add	sp, sp, #12	; 0xc
  609d90:	e8bd8030 	pop	{r4, r5, pc}
  609d94:	0087b79c 	.word	0x0087b79c
  609d98:	00003600 	.word	0x00003600
  609d9c:	000041b8 	.word	0x000041b8
