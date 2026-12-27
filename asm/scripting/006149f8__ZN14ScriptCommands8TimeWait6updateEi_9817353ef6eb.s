/* _ZN14ScriptCommands8TimeWait6updateEi
 * ScriptCommands::TimeWait::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35442
 * Address: 0x006149f8  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35442
 * Status: analysis listing
 */

006149f8 <_ZN14ScriptCommands8TimeWait6updateEi>:
  6149f8:	e92d4070 	push	{r4, r5, r6, lr}
  6149fc:	e1a04000 	mov	r4, r0
  614a00:	ebf64759 	bl	3a676c <_ZN7DayTime3GetEv>
  614a04:	ebfef6da 	bl	5d2574 <_ZNK7DayTime7getHourEv>
  614a08:	e1a05000 	mov	r5, r0
  614a0c:	ebf64756 	bl	3a676c <_ZN7DayTime3GetEv>
  614a10:	ebfef6e4 	bl	5d25a8 <_ZNK7DayTime9getMinuteEv>
  614a14:	e5d43018 	ldrb	r3, [r4, #24]
  614a18:	e3530000 	cmp	r3, #0	; 0x0
  614a1c:	05d43019 	ldrbeq	r3, [r4, #25]
  614a20:	0a000008 	beq	614a48 <_ZN14ScriptCommands8TimeWait6updateEi+0x50>
  614a24:	e5d43019 	ldrb	r3, [r4, #25]
  614a28:	e3530000 	cmp	r3, #0	; 0x0
  614a2c:	1a000009 	bne	614a58 <_ZN14ScriptCommands8TimeWait6updateEi+0x60>
  614a30:	e594301c 	ldr	r3, [r4, #28]
  614a34:	e584501c 	str	r5, [r4, #28]
  614a38:	e1550003 	cmp	r5, r3
  614a3c:	a3a03000 	movge	r3, #0	; 0x0
  614a40:	b3a03001 	movlt	r3, #1	; 0x1
  614a44:	e5c43019 	strb	r3, [r4, #25]
  614a48:	e3530000 	cmp	r3, #0	; 0x0
  614a4c:	1a000001 	bne	614a58 <_ZN14ScriptCommands8TimeWait6updateEi+0x60>
  614a50:	e3a00000 	mov	r0, #0	; 0x0
  614a54:	e8bd8070 	pop	{r4, r5, r6, pc}
  614a58:	e5943010 	ldr	r3, [r4, #16]
  614a5c:	e1550003 	cmp	r5, r3
  614a60:	c3a00001 	movgt	r0, #1	; 0x1
  614a64:	c8bd8070 	popgt	{r4, r5, r6, pc}
  614a68:	1afffff8 	bne	614a50 <_ZN14ScriptCommands8TimeWait6updateEi+0x58>
  614a6c:	e5943014 	ldr	r3, [r4, #20]
  614a70:	e1500003 	cmp	r0, r3
  614a74:	b3a00000 	movlt	r0, #0	; 0x0
  614a78:	a3a00001 	movge	r0, #1	; 0x1
  614a7c:	e8bd8070 	pop	{r4, r5, r6, pc}
