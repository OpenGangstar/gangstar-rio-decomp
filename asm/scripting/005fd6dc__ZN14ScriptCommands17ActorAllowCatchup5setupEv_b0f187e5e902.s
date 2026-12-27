/* _ZN14ScriptCommands17ActorAllowCatchup5setupEv
 * ScriptCommands::ActorAllowCatchup::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28033
 * Address: 0x005fd6dc  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28033
 * Status: analysis listing
 */

005fd6dc <_ZN14ScriptCommands17ActorAllowCatchup5setupEv>:
  5fd6dc:	e59f3038 	ldr	r3, [pc, #56]	; 5fd71c <_ZN14ScriptCommands17ActorAllowCatchup5setupEv+0x40>
  5fd6e0:	e92d4010 	push	{r4, lr}
  5fd6e4:	e79f3003 	ldr	r3, [pc, r3]
  5fd6e8:	e1a04000 	mov	r4, r0
  5fd6ec:	e5d33000 	ldrb	r3, [r3]
  5fd6f0:	e3530000 	cmp	r3, #0	; 0x0
  5fd6f4:	0a000004 	beq	5fd70c <_ZN14ScriptCommands17ActorAllowCatchup5setupEv+0x30>
  5fd6f8:	e1a01000 	mov	r1, r0
  5fd6fc:	e5902010 	ldr	r2, [r0, #16]
  5fd700:	e59f0018 	ldr	r0, [pc, #24]	; 5fd720 <_ZN14ScriptCommands17ActorAllowCatchup5setupEv+0x44>
  5fd704:	e08f0000 	add	r0, pc, r0
  5fd708:	eb0c1dfe 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fd70c:	e5943004 	ldr	r3, [r4, #4]
  5fd710:	e5930018 	ldr	r0, [r3, #24]
  5fd714:	e8bd4010 	pop	{r4, lr}
  5fd718:	eafde679 	b	577104 <_ZN9Character12allowCatchupEv>
  5fd71c:	0088c2a4 	.word	0x0088c2a4
  5fd720:	00755f88 	.word	0x00755f88
