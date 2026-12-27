/* _ZN14ScriptCommands24StorySetWantedLevelRange5setupEv
 * ScriptCommands::StorySetWantedLevelRange::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32133
 * Address: 0x0060edb4  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32133
 * Status: analysis listing
 */

0060edb4 <_ZN14ScriptCommands24StorySetWantedLevelRange5setupEv>:
  60edb4:	e59f3050 	ldr	r3, [pc, #80]	; 60ee0c <_ZN14ScriptCommands24StorySetWantedLevelRange5setupEv+0x58>
  60edb8:	e92d4070 	push	{r4, r5, r6, lr}
  60edbc:	e79f5003 	ldr	r5, [pc, r3]
  60edc0:	e1a04000 	mov	r4, r0
  60edc4:	e5956000 	ldr	r6, [r5]
  60edc8:	e3560000 	cmp	r6, #0	; 0x0
  60edcc:	0a000004 	beq	60ede4 <_ZN14ScriptCommands24StorySetWantedLevelRange5setupEv+0x30>
  60edd0:	e1a00006 	mov	r0, r6
  60edd4:	e5942010 	ldr	r2, [r4, #16]
  60edd8:	e5941014 	ldr	r1, [r4, #20]
  60eddc:	e8bd4070 	pop	{r4, r5, r6, lr}
  60ede0:	eaf90b87 	b	451c04 <_ZN18WantedLevelManager19setWantedLevelRangeEii>
  60ede4:	e59f1024 	ldr	r1, [pc, #36]	; 60ee10 <_ZN14ScriptCommands24StorySetWantedLevelRange5setupEv+0x5c>
  60ede8:	e3a02085 	mov	r2, #133	; 0x85
  60edec:	e3a03001 	mov	r3, #1	; 0x1
  60edf0:	e3a00080 	mov	r0, #128	; 0x80
  60edf4:	e08f1001 	add	r1, pc, r1
  60edf8:	ebf5f52b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60edfc:	e1a06000 	mov	r6, r0
  60ee00:	ebf90822 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  60ee04:	e5856000 	str	r6, [r5]
  60ee08:	eafffff0 	b	60edd0 <_ZN14ScriptCommands24StorySetWantedLevelRange5setupEv+0x1c>
  60ee0c:	0087933c 	.word	0x0087933c
  60ee10:	0071b170 	.word	0x0071b170
