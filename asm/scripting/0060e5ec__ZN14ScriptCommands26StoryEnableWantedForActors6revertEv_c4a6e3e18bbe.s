/* _ZN14ScriptCommands26StoryEnableWantedForActors6revertEv
 * ScriptCommands::StoryEnableWantedForActors::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7157
 * Address: 0x0060e5ec  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7157
 * Status: analysis listing
 */

0060e5ec <_ZN14ScriptCommands26StoryEnableWantedForActors6revertEv>:
  60e5ec:	e59f3058 	ldr	r3, [pc, #88]	; 60e64c <_ZN14ScriptCommands26StoryEnableWantedForActors6revertEv+0x60>
  60e5f0:	e92d4070 	push	{r4, r5, r6, lr}
  60e5f4:	e79f4003 	ldr	r4, [pc, r3]
  60e5f8:	e1a05000 	mov	r5, r0
  60e5fc:	e5946000 	ldr	r6, [r4]
  60e600:	e3560000 	cmp	r6, #0	; 0x0
  60e604:	0a000003 	beq	60e618 <_ZN14ScriptCommands26StoryEnableWantedForActors6revertEv+0x2c>
  60e608:	e5d53010 	ldrb	r3, [r5, #16]
  60e60c:	e2233001 	eor	r3, r3, #1	; 0x1
  60e610:	e5c6306c 	strb	r3, [r6, #108]
  60e614:	e8bd8070 	pop	{r4, r5, r6, pc}
  60e618:	e59f1030 	ldr	r1, [pc, #48]	; 60e650 <_ZN14ScriptCommands26StoryEnableWantedForActors6revertEv+0x64>
  60e61c:	e3a03001 	mov	r3, #1	; 0x1
  60e620:	e3a02085 	mov	r2, #133	; 0x85
  60e624:	e3a00080 	mov	r0, #128	; 0x80
  60e628:	e08f1001 	add	r1, pc, r1
  60e62c:	ebf5f71e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60e630:	e1a06000 	mov	r6, r0
  60e634:	ebf90a15 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  60e638:	e5846000 	str	r6, [r4]
  60e63c:	e5d53010 	ldrb	r3, [r5, #16]
  60e640:	e2233001 	eor	r3, r3, #1	; 0x1
  60e644:	e5c6306c 	strb	r3, [r6, #108]
  60e648:	e8bd8070 	pop	{r4, r5, r6, pc}
  60e64c:	00879b04 	.word	0x00879b04
  60e650:	0071b93c 	.word	0x0071b93c
