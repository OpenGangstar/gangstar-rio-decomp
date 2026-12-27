/* _ZN14ScriptCommands15ActorFollowPath6revertEv
 * ScriptCommands::ActorFollowPath::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36314
 * Address: 0x005fb1ac  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 36314
 * Status: analysis listing
 */

005fb1ac <_ZN14ScriptCommands15ActorFollowPath6revertEv>:
  5fb1ac:	e59f3040 	ldr	r3, [pc, #64]	; 5fb1f4 <_ZN14ScriptCommands15ActorFollowPath6revertEv+0x48>
  5fb1b0:	e92d4010 	push	{r4, lr}
  5fb1b4:	e79f3003 	ldr	r3, [pc, r3]
  5fb1b8:	e1a04000 	mov	r4, r0
  5fb1bc:	e5d33000 	ldrb	r3, [r3]
  5fb1c0:	e3530000 	cmp	r3, #0	; 0x0
  5fb1c4:	0a000004 	beq	5fb1dc <_ZN14ScriptCommands15ActorFollowPath6revertEv+0x30>
  5fb1c8:	e1a01000 	mov	r1, r0
  5fb1cc:	e5902010 	ldr	r2, [r0, #16]
  5fb1d0:	e59f0020 	ldr	r0, [pc, #32]	; 5fb1f8 <_ZN14ScriptCommands15ActorFollowPath6revertEv+0x4c>
  5fb1d4:	e08f0000 	add	r0, pc, r0
  5fb1d8:	eb0c274a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fb1dc:	e2841010 	add	r1, r4, #16	; 0x10
  5fb1e0:	e5940004 	ldr	r0, [r4, #4]
  5fb1e4:	ebfa1e24 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fb1e8:	e3e03000 	mvn	r3, #0	; 0x0
  5fb1ec:	e5803924 	str	r3, [r0, #2340]
  5fb1f0:	e8bd8010 	pop	{r4, pc}
  5fb1f4:	0088e7d4 	.word	0x0088e7d4
  5fb1f8:	0075828c 	.word	0x0075828c
