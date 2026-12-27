/* _ZN9Character9setOnFireEv
 * Character::setOnFire()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1223
 * Address: 0x00580148  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 1223
 * Status: analysis listing
 */

00580148 <_ZN9Character9setOnFireEv>:
  580148:	e92d4070 	push	{r4, r5, r6, lr}
  58014c:	e5903000 	ldr	r3, [r0]
  580150:	e1a04000 	mov	r4, r0
  580154:	e1a0e00f 	mov	lr, pc
  580158:	e593f068 	ldr	pc, [r3, #104]
  58015c:	e3500000 	cmp	r0, #0	; 0x0
  580160:	08bd8070 	popeq	{r4, r5, r6, pc}
  580164:	e3a03001 	mov	r3, #1	; 0x1
  580168:	e5c43a64 	strb	r3, [r4, #2660]
  58016c:	e59f3098 	ldr	r3, [pc, #152]	; 58020c <_ZN9Character9setOnFireEv+0xc4>
  580170:	e79f3003 	ldr	r3, [pc, r3]
  580174:	e5d33000 	ldrb	r3, [r3]
  580178:	e3530000 	cmp	r3, #0	; 0x0
  58017c:	1a00001f 	bne	580200 <_ZN9Character9setOnFireEv+0xb8>
  580180:	e59f3088 	ldr	r3, [pc, #136]	; 580210 <_ZN9Character9setOnFireEv+0xc8>
  580184:	e3075abc 	movw	r5, #31420	; 0x7abc
  580188:	e3405001 	movt	r5, #1	; 0x1
  58018c:	e79f6003 	ldr	r6, [pc, r3]
  580190:	e5963000 	ldr	r3, [r6]
  580194:	e7933005 	ldr	r3, [r3, r5]
  580198:	e593301c 	ldr	r3, [r3, #28]
  58019c:	e1a00003 	mov	r0, r3
  5801a0:	e5933000 	ldr	r3, [r3]
  5801a4:	e1a0e00f 	mov	lr, pc
  5801a8:	e593f010 	ldr	pc, [r3, #16]
  5801ac:	e5840a68 	str	r0, [r4, #2664]
  5801b0:	e5963000 	ldr	r3, [r6]
  5801b4:	e7933005 	ldr	r3, [r3, r5]
  5801b8:	e593301c 	ldr	r3, [r3, #28]
  5801bc:	e1a00003 	mov	r0, r3
  5801c0:	e5933000 	ldr	r3, [r3]
  5801c4:	e1a0e00f 	mov	lr, pc
  5801c8:	e593f010 	ldr	pc, [r3, #16]
  5801cc:	e3a03001 	mov	r3, #1	; 0x1
  5801d0:	e5c43a65 	strb	r3, [r4, #2661]
  5801d4:	e5943000 	ldr	r3, [r4]
  5801d8:	e5840a6c 	str	r0, [r4, #2668]
  5801dc:	e1a00004 	mov	r0, r4
  5801e0:	e1a0e00f 	mov	lr, pc
  5801e4:	e593f098 	ldr	pc, [r3, #152]
  5801e8:	e3500000 	cmp	r0, #0	; 0x0
  5801ec:	18bd8070 	popne	{r4, r5, r6, pc}
  5801f0:	e1a00004 	mov	r0, r4
  5801f4:	e3a0101d 	mov	r1, #29	; 0x1d
  5801f8:	e8bd4070 	pop	{r4, r5, r6, lr}
  5801fc:	ea00025e 	b	580b7c <_ZN9Character5shoutEi>
  580200:	e1a00004 	mov	r0, r4
  580204:	ebffd3ff 	bl	575208 <_ZN9Character11triggerFireEv>
  580208:	eaffffdc 	b	580180 <_ZN9Character9setOnFireEv+0x38>
  58020c:	00907c1c 	.word	0x00907c1c
  580210:	00909af8 	.word	0x00909af8
