/* _ZN14ScriptCommands16ObjectGiveHealth5setupEv
 * ScriptCommands::ObjectGiveHealth::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19981
 * Address: 0x0060afd4  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19981
 * Status: analysis listing
 */

0060afd4 <_ZN14ScriptCommands16ObjectGiveHealth5setupEv>:
  60afd4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  60afd8:	e2801018 	add	r1, r0, #24	; 0x18
  60afdc:	e1a04000 	mov	r4, r0
  60afe0:	e5900004 	ldr	r0, [r0, #4]
  60afe4:	ebf9dea4 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60afe8:	e3a08002 	mov	r8, #2	; 0x2
  60afec:	e3a09000 	mov	r9, #0	; 0x0
  60aff0:	e590104c 	ldr	r1, [r0, #76]
  60aff4:	e1c161d8 	ldrd	r6, [r1, #24]
  60aff8:	e0062008 	and	r2, r6, r8
  60affc:	e0073009 	and	r3, r7, r9
  60b000:	e1925003 	orrs	r5, r2, r3
  60b004:	1a00000e 	bne	60b044 <_ZN14ScriptCommands16ObjectGiveHealth5setupEv+0x70>
  60b008:	e5d13020 	ldrb	r3, [r1, #32]
  60b00c:	e3530000 	cmp	r3, #0	; 0x0
  60b010:	1a000011 	bne	60b05c <_ZN14ScriptCommands16ObjectGiveHealth5setupEv+0x88>
  60b014:	e3a08008 	mov	r8, #8	; 0x8
  60b018:	e3a09000 	mov	r9, #0	; 0x0
  60b01c:	e0062008 	and	r2, r6, r8
  60b020:	e0073009 	and	r3, r7, r9
  60b024:	e1921003 	orrs	r1, r2, r3
  60b028:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  60b02c:	e5903000 	ldr	r3, [r0]
  60b030:	e5d42010 	ldrb	r2, [r4, #16]
  60b034:	e5941014 	ldr	r1, [r4, #20]
  60b038:	e1a0e00f 	mov	lr, pc
  60b03c:	e593f114 	ldr	pc, [r3, #276]
  60b040:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  60b044:	e5903000 	ldr	r3, [r0]
  60b048:	e5d42010 	ldrb	r2, [r4, #16]
  60b04c:	e5941014 	ldr	r1, [r4, #20]
  60b050:	e1a0e00f 	mov	lr, pc
  60b054:	e593f178 	ldr	pc, [r3, #376]
  60b058:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  60b05c:	e5d42010 	ldrb	r2, [r4, #16]
  60b060:	e5941014 	ldr	r1, [r4, #20]
  60b064:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  60b068:	ea007aaf 	b	629b2c <_ZN7Vehicle9addHealthEib>
