/* _ZN5Wheel19processTouchReleaseEv
 * Wheel::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29569
 * Address: 0x0043d920  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29569
 * Status: analysis listing
 */

0043d920 <_ZN5Wheel19processTouchReleaseEv>:
  43d920:	e92d4030 	push	{r4, r5, lr}
  43d924:	e5903024 	ldr	r3, [r0, #36]
  43d928:	e59f50b0 	ldr	r5, [pc, #176]	; 43d9e0 <_ZN5Wheel19processTouchReleaseEv+0xc0>
  43d92c:	e24dd014 	sub	sp, sp, #20	; 0x14
  43d930:	e2033003 	and	r3, r3, #3	; 0x3
  43d934:	e1a04000 	mov	r4, r0
  43d938:	e3530003 	cmp	r3, #3	; 0x3
  43d93c:	e08f5005 	add	r5, pc, r5
  43d940:	0a000014 	beq	43d998 <_ZN5Wheel19processTouchReleaseEv+0x78>
  43d944:	e5943000 	ldr	r3, [r4]
  43d948:	e1a00004 	mov	r0, r4
  43d94c:	e1a0e00f 	mov	lr, pc
  43d950:	e593f018 	ldr	pc, [r3, #24]
  43d954:	e3500000 	cmp	r0, #0	; 0x0
  43d958:	1a000001 	bne	43d964 <_ZN5Wheel19processTouchReleaseEv+0x44>
  43d95c:	e28dd014 	add	sp, sp, #20	; 0x14
  43d960:	e8bd8030 	pop	{r4, r5, pc}
  43d964:	e5943000 	ldr	r3, [r4]
  43d968:	e1a00004 	mov	r0, r4
  43d96c:	e1a0e00f 	mov	lr, pc
  43d970:	e593f020 	ldr	pc, [r3, #32]
  43d974:	e3500000 	cmp	r0, #0	; 0x0
  43d978:	1afffff7 	bne	43d95c <_ZN5Wheel19processTouchReleaseEv+0x3c>
  43d97c:	e5943024 	ldr	r3, [r4, #36]
  43d980:	e3a020ff 	mov	r2, #255	; 0xff
  43d984:	e5840040 	str	r0, [r4, #64]
  43d988:	e3c33002 	bic	r3, r3, #2	; 0x2
  43d98c:	e5842054 	str	r2, [r4, #84]
  43d990:	e5843024 	str	r3, [r4, #36]
  43d994:	eafffff0 	b	43d95c <_ZN5Wheel19processTouchReleaseEv+0x3c>
  43d998:	ebfd4c43 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43d99c:	e59f3040 	ldr	r3, [pc, #64]	; 43d9e4 <_ZN5Wheel19processTouchReleaseEv+0xc4>
  43d9a0:	e5d42068 	ldrb	r2, [r4, #104]
  43d9a4:	e1a0100d 	mov	r1, sp
  43d9a8:	edd47a1b 	flds	s15, [r4, #108]
  43d9ac:	edcd7a03 	fsts	s15, [sp, #12]
  43d9b0:	e7953003 	ldr	r3, [r5, r3]
  43d9b4:	e5cd2008 	strb	r2, [sp, #8]
  43d9b8:	e3a0200f 	mov	r2, #15	; 0xf
  43d9bc:	e2833008 	add	r3, r3, #8	; 0x8
  43d9c0:	e58d2004 	str	r2, [sp, #4]
  43d9c4:	e58d3000 	str	r3, [sp]
  43d9c8:	eb062d3a 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43d9cc:	e59f3014 	ldr	r3, [pc, #20]	; 43d9e8 <_ZN5Wheel19processTouchReleaseEv+0xc8>
  43d9d0:	e7953003 	ldr	r3, [r5, r3]
  43d9d4:	e2833008 	add	r3, r3, #8	; 0x8
  43d9d8:	e58d3000 	str	r3, [sp]
  43d9dc:	eaffffd8 	b	43d944 <_ZN5Wheel19processTouchReleaseEv+0x24>
  43d9e0:	00a47b68 	.word	0x00a47b68
  43d9e4:	00003814 	.word	0x00003814
  43d9e8:	00000b74 	.word	0x00000b74
