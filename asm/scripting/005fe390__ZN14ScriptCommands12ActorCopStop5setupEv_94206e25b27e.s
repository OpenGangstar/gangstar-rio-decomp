/* _ZN14ScriptCommands12ActorCopStop5setupEv
 * ScriptCommands::ActorCopStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28661
 * Address: 0x005fe390  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28661
 * Status: analysis listing
 */

005fe390 <_ZN14ScriptCommands12ActorCopStop5setupEv>:
  5fe390:	e59f303c 	ldr	r3, [pc, #60]	; 5fe3d4 <_ZN14ScriptCommands12ActorCopStop5setupEv+0x44>
  5fe394:	e92d4010 	push	{r4, lr}
  5fe398:	e79f3003 	ldr	r3, [pc, r3]
  5fe39c:	e1a04000 	mov	r4, r0
  5fe3a0:	e5d33000 	ldrb	r3, [r3]
  5fe3a4:	e3530000 	cmp	r3, #0	; 0x0
  5fe3a8:	0a000004 	beq	5fe3c0 <_ZN14ScriptCommands12ActorCopStop5setupEv+0x30>
  5fe3ac:	e1a01000 	mov	r1, r0
  5fe3b0:	e5902010 	ldr	r2, [r0, #16]
  5fe3b4:	e59f001c 	ldr	r0, [pc, #28]	; 5fe3d8 <_ZN14ScriptCommands12ActorCopStop5setupEv+0x48>
  5fe3b8:	e08f0000 	add	r0, pc, r0
  5fe3bc:	eb0c1ad1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fe3c0:	e2841010 	add	r1, r4, #16	; 0x10
  5fe3c4:	e5940004 	ldr	r0, [r4, #4]
  5fe3c8:	ebfa11ab 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe3cc:	e8bd4010 	pop	{r4, lr}
  5fe3d0:	eafdb16d 	b	56a98c <_ZN9Character7copStopEv>
  5fe3d4:	0088b5f0 	.word	0x0088b5f0
  5fe3d8:	007554cc 	.word	0x007554cc
