/* _ZN14ScriptCommands16ObjectSetVisible5setupEv
 * ScriptCommands::ObjectSetVisible::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2483
 * Address: 0x0060b8c8  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2483
 * Status: analysis listing
 */

0060b8c8 <_ZN14ScriptCommands16ObjectSetVisible5setupEv>:
  60b8c8:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  60b8cc:	e2801010 	add	r1, r0, #16	; 0x10
  60b8d0:	e1a04000 	mov	r4, r0
  60b8d4:	e5900004 	ldr	r0, [r0, #4]
  60b8d8:	ebf9dc67 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60b8dc:	e3a06002 	mov	r6, #2	; 0x2
  60b8e0:	e3a07000 	mov	r7, #0	; 0x0
  60b8e4:	e590304c 	ldr	r3, [r0, #76]
  60b8e8:	e1c381d8 	ldrd	r8, [r3, #24]
  60b8ec:	e0082006 	and	r2, r8, r6
  60b8f0:	e0093007 	and	r3, r9, r7
  60b8f4:	e1921003 	orrs	r1, r2, r3
  60b8f8:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  60b8fc:	e5d41014 	ldrb	r1, [r4, #20]
  60b900:	e3510000 	cmp	r1, #0	; 0x0
  60b904:	1a000003 	bne	60b918 <_ZN14ScriptCommands16ObjectSetVisible5setupEv+0x50>
  60b908:	e5903000 	ldr	r3, [r0]
  60b90c:	e1a0e00f 	mov	lr, pc
  60b910:	e593f0dc 	ldr	pc, [r3, #220]
  60b914:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  60b918:	e5903000 	ldr	r3, [r0]
  60b91c:	e3a01000 	mov	r1, #0	; 0x0
  60b920:	e1a0e00f 	mov	lr, pc
  60b924:	e593f0e0 	ldr	pc, [r3, #224]
  60b928:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
