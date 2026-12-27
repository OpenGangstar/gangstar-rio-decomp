/* _ZN14ScriptCommands17PlayerSetInInputs5setupEv
 * ScriptCommands::PlayerSetInInputs::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13354
 * Address: 0x0060d4bc  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13354
 * Status: analysis listing
 */

0060d4bc <_ZN14ScriptCommands17PlayerSetInInputs5setupEv>:
  60d4bc:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  60d4c0:	e5903004 	ldr	r3, [r0, #4]
  60d4c4:	e1a04000 	mov	r4, r0
  60d4c8:	e5930018 	ldr	r0, [r3, #24]
  60d4cc:	e3500000 	cmp	r0, #0	; 0x0
  60d4d0:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  60d4d4:	e590304c 	ldr	r3, [r0, #76]
  60d4d8:	e3a06002 	mov	r6, #2	; 0x2
  60d4dc:	e3a07000 	mov	r7, #0	; 0x0
  60d4e0:	e1c381d8 	ldrd	r8, [r3, #24]
  60d4e4:	e0082006 	and	r2, r8, r6
  60d4e8:	e0093007 	and	r3, r9, r7
  60d4ec:	e1921003 	orrs	r1, r2, r3
  60d4f0:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  60d4f4:	ebfd7602 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  60d4f8:	e3500000 	cmp	r0, #0	; 0x0
  60d4fc:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  60d500:	e59f3010 	ldr	r3, [pc, #16]	; 60d518 <_ZN14ScriptCommands17PlayerSetInInputs5setupEv+0x5c>
  60d504:	e5d41010 	ldrb	r1, [r4, #16]
  60d508:	e79f3003 	ldr	r3, [pc, r3]
  60d50c:	e5930000 	ldr	r0, [r3]
  60d510:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  60d514:	eafaaeb3 	b	4b8fe8 <_ZN6Player10isInInputsEb>
  60d518:	0087b6e4 	.word	0x0087b6e4
