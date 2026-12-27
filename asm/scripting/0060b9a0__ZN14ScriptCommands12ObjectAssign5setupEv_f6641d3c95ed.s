/* _ZN14ScriptCommands12ObjectAssign5setupEv
 * ScriptCommands::ObjectAssign::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16200
 * Address: 0x0060b9a0  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16200
 * Status: analysis listing
 */

0060b9a0 <_ZN14ScriptCommands12ObjectAssign5setupEv>:
  60b9a0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  60b9a4:	e1a04000 	mov	r4, r0
  60b9a8:	e5900004 	ldr	r0, [r0, #4]
  60b9ac:	e5941010 	ldr	r1, [r4, #16]
  60b9b0:	ebf9dcff 	bl	482db4 <_ZNK6Script10findObjectEi>
  60b9b4:	e5943004 	ldr	r3, [r4, #4]
  60b9b8:	e1a01000 	mov	r1, r0
  60b9bc:	e5930018 	ldr	r0, [r3, #24]
  60b9c0:	e3500000 	cmp	r0, #0	; 0x0
  60b9c4:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  60b9c8:	e5943014 	ldr	r3, [r4, #20]
  60b9cc:	e2433001 	sub	r3, r3, #1	; 0x1
  60b9d0:	e3530003 	cmp	r3, #3	; 0x3
  60b9d4:	908ff103 	addls	pc, pc, r3, lsl #2
  60b9d8:	ea000003 	b	60b9ec <_ZN14ScriptCommands12ObjectAssign5setupEv+0x4c>
  60b9dc:	ea000005 	b	60b9f8 <_ZN14ScriptCommands12ObjectAssign5setupEv+0x58>
  60b9e0:	ea000006 	b	60ba00 <_ZN14ScriptCommands12ObjectAssign5setupEv+0x60>
  60b9e4:	ea000011 	b	60ba30 <_ZN14ScriptCommands12ObjectAssign5setupEv+0x90>
  60b9e8:	ea000000 	b	60b9f0 <_ZN14ScriptCommands12ObjectAssign5setupEv+0x50>
  60b9ec:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  60b9f0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  60b9f4:	eafdc9de 	b	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  60b9f8:	e5801834 	str	r1, [r0, #2100]
  60b9fc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  60ba00:	e5943010 	ldr	r3, [r4, #16]
  60ba04:	e353000b 	cmp	r3, #11	; 0xb
  60ba08:	0a00001a 	beq	60ba78 <_ZN14ScriptCommands12ObjectAssign5setupEv+0xd8>
  60ba0c:	e353000f 	cmp	r3, #15	; 0xf
  60ba10:	0a000018 	beq	60ba78 <_ZN14ScriptCommands12ObjectAssign5setupEv+0xd8>
  60ba14:	e3530007 	cmp	r3, #7	; 0x7
  60ba18:	0a000006 	beq	60ba38 <_ZN14ScriptCommands12ObjectAssign5setupEv+0x98>
  60ba1c:	e5903914 	ldr	r3, [r0, #2324]
  60ba20:	e3530000 	cmp	r3, #0	; 0x0
  60ba24:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  60ba28:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  60ba2c:	eafda807 	b	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  60ba30:	e5801960 	str	r1, [r0, #2400]
  60ba34:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  60ba38:	e3510000 	cmp	r1, #0	; 0x0
  60ba3c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  60ba40:	e5913884 	ldr	r3, [r1, #2180]
  60ba44:	e3530000 	cmp	r3, #0	; 0x0
  60ba48:	0afffff6 	beq	60ba28 <_ZN14ScriptCommands12ObjectAssign5setupEv+0x88>
  60ba4c:	e30038b8 	movw	r3, #2232	; 0x8b8
  60ba50:	e3a04c01 	mov	r4, #256	; 0x100
  60ba54:	e3a05000 	mov	r5, #0	; 0x0
  60ba58:	e18160d3 	ldrd	r6, [r1, r3]
  60ba5c:	e0062004 	and	r2, r6, r4
  60ba60:	e0073005 	and	r3, r7, r5
  60ba64:	e3520c01 	cmp	r2, #256	; 0x100
  60ba68:	1affffee 	bne	60ba28 <_ZN14ScriptCommands12ObjectAssign5setupEv+0x88>
  60ba6c:	e3530000 	cmp	r3, #0	; 0x0
  60ba70:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  60ba74:	eaffffeb 	b	60ba28 <_ZN14ScriptCommands12ObjectAssign5setupEv+0x88>
  60ba78:	e1a01003 	mov	r1, r3
  60ba7c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  60ba80:	eafda7cd 	b	5759bc <_ZN9Character14setDestinationEi>
