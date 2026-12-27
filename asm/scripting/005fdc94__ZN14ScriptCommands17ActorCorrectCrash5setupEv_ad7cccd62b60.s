/* _ZN14ScriptCommands17ActorCorrectCrash5setupEv
 * ScriptCommands::ActorCorrectCrash::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15370
 * Address: 0x005fdc94  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15370
 * Status: analysis listing
 */

005fdc94 <_ZN14ScriptCommands17ActorCorrectCrash5setupEv>:
  5fdc94:	e59f303c 	ldr	r3, [pc, #60]	; 5fdcd8 <_ZN14ScriptCommands17ActorCorrectCrash5setupEv+0x44>
  5fdc98:	e92d4010 	push	{r4, lr}
  5fdc9c:	e79f3003 	ldr	r3, [pc, r3]
  5fdca0:	e1a04000 	mov	r4, r0
  5fdca4:	e5d33000 	ldrb	r3, [r3]
  5fdca8:	e3530000 	cmp	r3, #0	; 0x0
  5fdcac:	0a000004 	beq	5fdcc4 <_ZN14ScriptCommands17ActorCorrectCrash5setupEv+0x30>
  5fdcb0:	e1a01000 	mov	r1, r0
  5fdcb4:	e5902010 	ldr	r2, [r0, #16]
  5fdcb8:	e59f001c 	ldr	r0, [pc, #28]	; 5fdcdc <_ZN14ScriptCommands17ActorCorrectCrash5setupEv+0x48>
  5fdcbc:	e08f0000 	add	r0, pc, r0
  5fdcc0:	eb0c1c90 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fdcc4:	e2841010 	add	r1, r4, #16	; 0x10
  5fdcc8:	e5940004 	ldr	r0, [r4, #4]
  5fdccc:	ebfa136a 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fdcd0:	e8bd4010 	pop	{r4, lr}
  5fdcd4:	eafde373 	b	576aa8 <_ZN9Character12correctCrashEv>
  5fdcd8:	0088bcec 	.word	0x0088bcec
  5fdcdc:	00755a70 	.word	0x00755a70
