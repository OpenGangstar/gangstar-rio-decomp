/* _ZN14ScriptCommands14StorySetWanted5setupEv
 * ScriptCommands::StorySetWanted::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28260
 * Address: 0x0060e724  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28260
 * Status: analysis listing
 */

0060e724 <_ZN14ScriptCommands14StorySetWanted5setupEv>:
  60e724:	e59f3074 	ldr	r3, [pc, #116]	; 60e7a0 <_ZN14ScriptCommands14StorySetWanted5setupEv+0x7c>
  60e728:	e92d4070 	push	{r4, r5, r6, lr}
  60e72c:	e79f3003 	ldr	r3, [pc, r3]
  60e730:	e1a04000 	mov	r4, r0
  60e734:	e5d33000 	ldrb	r3, [r3]
  60e738:	e3530000 	cmp	r3, #0	; 0x0
  60e73c:	0a000004 	beq	60e754 <_ZN14ScriptCommands14StorySetWanted5setupEv+0x30>
  60e740:	e1a01000 	mov	r1, r0
  60e744:	e5902010 	ldr	r2, [r0, #16]
  60e748:	e59f0054 	ldr	r0, [pc, #84]	; 60e7a4 <_ZN14ScriptCommands14StorySetWanted5setupEv+0x80>
  60e74c:	e08f0000 	add	r0, pc, r0
  60e750:	eb0bd9ec 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  60e754:	e59f304c 	ldr	r3, [pc, #76]	; 60e7a8 <_ZN14ScriptCommands14StorySetWanted5setupEv+0x84>
  60e758:	e79f5003 	ldr	r5, [pc, r3]
  60e75c:	e5956000 	ldr	r6, [r5]
  60e760:	e3560000 	cmp	r6, #0	; 0x0
  60e764:	0a000003 	beq	60e778 <_ZN14ScriptCommands14StorySetWanted5setupEv+0x54>
  60e768:	e1a00006 	mov	r0, r6
  60e76c:	e5941010 	ldr	r1, [r4, #16]
  60e770:	e8bd4070 	pop	{r4, r5, r6, lr}
  60e774:	eaf90b72 	b	451544 <_ZN18WantedLevelManager16forceWantedLevelEi>
  60e778:	e59f102c 	ldr	r1, [pc, #44]	; 60e7ac <_ZN14ScriptCommands14StorySetWanted5setupEv+0x88>
  60e77c:	e3a02085 	mov	r2, #133	; 0x85
  60e780:	e3a03001 	mov	r3, #1	; 0x1
  60e784:	e3a00080 	mov	r0, #128	; 0x80
  60e788:	e08f1001 	add	r1, pc, r1
  60e78c:	ebf5f6c6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60e790:	e1a06000 	mov	r6, r0
  60e794:	ebf909bd 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  60e798:	e5856000 	str	r6, [r5]
  60e79c:	eafffff1 	b	60e768 <_ZN14ScriptCommands14StorySetWanted5setupEv+0x44>
  60e7a0:	0087b25c 	.word	0x0087b25c
  60e7a4:	007460ac 	.word	0x007460ac
  60e7a8:	008799a0 	.word	0x008799a0
  60e7ac:	0071b7dc 	.word	0x0071b7dc
