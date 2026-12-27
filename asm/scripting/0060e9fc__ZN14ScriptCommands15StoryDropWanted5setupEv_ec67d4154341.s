/* _ZN14ScriptCommands15StoryDropWanted5setupEv
 * ScriptCommands::StoryDropWanted::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26001
 * Address: 0x0060e9fc  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26001
 * Status: analysis listing
 */

0060e9fc <_ZN14ScriptCommands15StoryDropWanted5setupEv>:
  60e9fc:	e59f3094 	ldr	r3, [pc, #148]	; 60ea98 <_ZN14ScriptCommands15StoryDropWanted5setupEv+0x9c>
  60ea00:	e92d4070 	push	{r4, r5, r6, lr}
  60ea04:	e79f3003 	ldr	r3, [pc, r3]
  60ea08:	e1a04000 	mov	r4, r0
  60ea0c:	e5d33000 	ldrb	r3, [r3]
  60ea10:	e3530000 	cmp	r3, #0	; 0x0
  60ea14:	1a00000b 	bne	60ea48 <_ZN14ScriptCommands15StoryDropWanted5setupEv+0x4c>
  60ea18:	e59f307c 	ldr	r3, [pc, #124]	; 60ea9c <_ZN14ScriptCommands15StoryDropWanted5setupEv+0xa0>
  60ea1c:	e79f5003 	ldr	r5, [pc, r3]
  60ea20:	e5956000 	ldr	r6, [r5]
  60ea24:	e3560000 	cmp	r6, #0	; 0x0
  60ea28:	0a00000c 	beq	60ea60 <_ZN14ScriptCommands15StoryDropWanted5setupEv+0x64>
  60ea2c:	e5941010 	ldr	r1, [r4, #16]
  60ea30:	e5963004 	ldr	r3, [r6, #4]
  60ea34:	e1510003 	cmp	r1, r3
  60ea38:	a8bd8070 	popge	{r4, r5, r6, pc}
  60ea3c:	e1a00006 	mov	r0, r6
  60ea40:	e8bd4070 	pop	{r4, r5, r6, lr}
  60ea44:	eaf90abe 	b	451544 <_ZN18WantedLevelManager16forceWantedLevelEi>
  60ea48:	e1a01000 	mov	r1, r0
  60ea4c:	e5902010 	ldr	r2, [r0, #16]
  60ea50:	e59f0048 	ldr	r0, [pc, #72]	; 60eaa0 <_ZN14ScriptCommands15StoryDropWanted5setupEv+0xa4>
  60ea54:	e08f0000 	add	r0, pc, r0
  60ea58:	eb0bd92a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  60ea5c:	eaffffed 	b	60ea18 <_ZN14ScriptCommands15StoryDropWanted5setupEv+0x1c>
  60ea60:	e59f103c 	ldr	r1, [pc, #60]	; 60eaa4 <_ZN14ScriptCommands15StoryDropWanted5setupEv+0xa8>
  60ea64:	e3a03001 	mov	r3, #1	; 0x1
  60ea68:	e3a02085 	mov	r2, #133	; 0x85
  60ea6c:	e3a00080 	mov	r0, #128	; 0x80
  60ea70:	e08f1001 	add	r1, pc, r1
  60ea74:	ebf5f60c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60ea78:	e1a06000 	mov	r6, r0
  60ea7c:	ebf90903 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  60ea80:	e5856000 	str	r6, [r5]
  60ea84:	e5941010 	ldr	r1, [r4, #16]
  60ea88:	e5963004 	ldr	r3, [r6, #4]
  60ea8c:	e1510003 	cmp	r1, r3
  60ea90:	a8bd8070 	popge	{r4, r5, r6, pc}
  60ea94:	eaffffe8 	b	60ea3c <_ZN14ScriptCommands15StoryDropWanted5setupEv+0x40>
  60ea98:	0087af84 	.word	0x0087af84
  60ea9c:	008796dc 	.word	0x008796dc
  60eaa0:	00745e1c 	.word	0x00745e1c
  60eaa4:	0071b4f4 	.word	0x0071b4f4
