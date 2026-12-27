/* _ZN14ScriptCommands16StoryRaiseWanted5setupEv
 * ScriptCommands::StoryRaiseWanted::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10935
 * Address: 0x0060e880  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10935
 * Status: analysis listing
 */

0060e880 <_ZN14ScriptCommands16StoryRaiseWanted5setupEv>:
  60e880:	e59f3094 	ldr	r3, [pc, #148]	; 60e91c <_ZN14ScriptCommands16StoryRaiseWanted5setupEv+0x9c>
  60e884:	e92d4070 	push	{r4, r5, r6, lr}
  60e888:	e79f3003 	ldr	r3, [pc, r3]
  60e88c:	e1a04000 	mov	r4, r0
  60e890:	e5d33000 	ldrb	r3, [r3]
  60e894:	e3530000 	cmp	r3, #0	; 0x0
  60e898:	1a00000b 	bne	60e8cc <_ZN14ScriptCommands16StoryRaiseWanted5setupEv+0x4c>
  60e89c:	e59f307c 	ldr	r3, [pc, #124]	; 60e920 <_ZN14ScriptCommands16StoryRaiseWanted5setupEv+0xa0>
  60e8a0:	e79f5003 	ldr	r5, [pc, r3]
  60e8a4:	e5956000 	ldr	r6, [r5]
  60e8a8:	e3560000 	cmp	r6, #0	; 0x0
  60e8ac:	0a00000c 	beq	60e8e4 <_ZN14ScriptCommands16StoryRaiseWanted5setupEv+0x64>
  60e8b0:	e5941010 	ldr	r1, [r4, #16]
  60e8b4:	e5963004 	ldr	r3, [r6, #4]
  60e8b8:	e1510003 	cmp	r1, r3
  60e8bc:	d8bd8070 	pople	{r4, r5, r6, pc}
  60e8c0:	e1a00006 	mov	r0, r6
  60e8c4:	e8bd4070 	pop	{r4, r5, r6, lr}
  60e8c8:	eaf90b1d 	b	451544 <_ZN18WantedLevelManager16forceWantedLevelEi>
  60e8cc:	e1a01000 	mov	r1, r0
  60e8d0:	e5902010 	ldr	r2, [r0, #16]
  60e8d4:	e59f0048 	ldr	r0, [pc, #72]	; 60e924 <_ZN14ScriptCommands16StoryRaiseWanted5setupEv+0xa4>
  60e8d8:	e08f0000 	add	r0, pc, r0
  60e8dc:	eb0bd989 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  60e8e0:	eaffffed 	b	60e89c <_ZN14ScriptCommands16StoryRaiseWanted5setupEv+0x1c>
  60e8e4:	e59f103c 	ldr	r1, [pc, #60]	; 60e928 <_ZN14ScriptCommands16StoryRaiseWanted5setupEv+0xa8>
  60e8e8:	e3a03001 	mov	r3, #1	; 0x1
  60e8ec:	e3a02085 	mov	r2, #133	; 0x85
  60e8f0:	e3a00080 	mov	r0, #128	; 0x80
  60e8f4:	e08f1001 	add	r1, pc, r1
  60e8f8:	ebf5f66b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60e8fc:	e1a06000 	mov	r6, r0
  60e900:	ebf90962 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  60e904:	e5856000 	str	r6, [r5]
  60e908:	e5941010 	ldr	r1, [r4, #16]
  60e90c:	e5963004 	ldr	r3, [r6, #4]
  60e910:	e1510003 	cmp	r1, r3
  60e914:	d8bd8070 	pople	{r4, r5, r6, pc}
  60e918:	eaffffe8 	b	60e8c0 <_ZN14ScriptCommands16StoryRaiseWanted5setupEv+0x40>
  60e91c:	0087b100 	.word	0x0087b100
  60e920:	00879858 	.word	0x00879858
  60e924:	00745f5c 	.word	0x00745f5c
  60e928:	0071b670 	.word	0x0071b670
