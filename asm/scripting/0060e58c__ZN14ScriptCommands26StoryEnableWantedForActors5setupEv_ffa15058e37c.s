/* _ZN14ScriptCommands26StoryEnableWantedForActors5setupEv
 * ScriptCommands::StoryEnableWantedForActors::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7454
 * Address: 0x0060e58c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7454
 * Status: analysis listing
 */

0060e58c <_ZN14ScriptCommands26StoryEnableWantedForActors5setupEv>:
  60e58c:	e59f3050 	ldr	r3, [pc, #80]	; 60e5e4 <_ZN14ScriptCommands26StoryEnableWantedForActors5setupEv+0x58>
  60e590:	e92d4070 	push	{r4, r5, r6, lr}
  60e594:	e79f4003 	ldr	r4, [pc, r3]
  60e598:	e1a05000 	mov	r5, r0
  60e59c:	e5946000 	ldr	r6, [r4]
  60e5a0:	e3560000 	cmp	r6, #0	; 0x0
  60e5a4:	0a000002 	beq	60e5b4 <_ZN14ScriptCommands26StoryEnableWantedForActors5setupEv+0x28>
  60e5a8:	e5d53010 	ldrb	r3, [r5, #16]
  60e5ac:	e5c6306c 	strb	r3, [r6, #108]
  60e5b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  60e5b4:	e59f102c 	ldr	r1, [pc, #44]	; 60e5e8 <_ZN14ScriptCommands26StoryEnableWantedForActors5setupEv+0x5c>
  60e5b8:	e3a03001 	mov	r3, #1	; 0x1
  60e5bc:	e3a02085 	mov	r2, #133	; 0x85
  60e5c0:	e3a00080 	mov	r0, #128	; 0x80
  60e5c4:	e08f1001 	add	r1, pc, r1
  60e5c8:	ebf5f737 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60e5cc:	e1a06000 	mov	r6, r0
  60e5d0:	ebf90a2e 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  60e5d4:	e5846000 	str	r6, [r4]
  60e5d8:	e5d53010 	ldrb	r3, [r5, #16]
  60e5dc:	e5c6306c 	strb	r3, [r6, #108]
  60e5e0:	e8bd8070 	pop	{r4, r5, r6, pc}
  60e5e4:	00879b64 	.word	0x00879b64
  60e5e8:	0071b9a0 	.word	0x0071b9a0
