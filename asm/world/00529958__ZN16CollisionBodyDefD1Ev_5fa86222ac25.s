/* _ZN16CollisionBodyDefD1Ev
 * CollisionBodyDef::~CollisionBodyDef()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15940
 * Address: 0x00529958  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionBodyDef
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15940
 * Status: analysis listing
 */

00529958 <_ZN16CollisionBodyDefD1Ev>:
  529958:	e92d4070 	push	{r4, r5, r6, lr}
  52995c:	e590302c 	ldr	r3, [r0, #44]
  529960:	e3a02000 	mov	r2, #0	; 0x0
  529964:	e1a04000 	mov	r4, r0
  529968:	e1530002 	cmp	r3, r2
  52996c:	e580202c 	str	r2, [r0, #44]
  529970:	0a000003 	beq	529984 <_ZN16CollisionBodyDefD1Ev+0x2c>
  529974:	e3e02000 	mvn	r2, #0	; 0x0
  529978:	e1a00003 	mov	r0, r3
  52997c:	e5832000 	str	r2, [r3]
  529980:	ebf98b37 	bl	38c664 <_ZdlPv>
  529984:	e594203c 	ldr	r2, [r4, #60]
  529988:	e5943040 	ldr	r3, [r4, #64]
  52998c:	e0623003 	rsb	r3, r2, r3
  529990:	e1b03123 	lsrs	r3, r3, #2
  529994:	0a000017 	beq	5299f8 <_ZN16CollisionBodyDefD1Ev+0xa0>
  529998:	e1a03002 	mov	r3, r2
  52999c:	e3a05000 	mov	r5, #0	; 0x0
  5299a0:	e7922105 	ldr	r2, [r2, r5, lsl #2]
  5299a4:	e1a06105 	lsl	r6, r5, #2
  5299a8:	e2855001 	add	r5, r5, #1	; 0x1
  5299ac:	e5922004 	ldr	r2, [r2, #4]
  5299b0:	e2520000 	subs	r0, r2, #0	; 0x0
  5299b4:	0a000003 	beq	5299c8 <_ZN16CollisionBodyDefD1Ev+0x70>
  5299b8:	e5923000 	ldr	r3, [r2]
  5299bc:	e1a0e00f 	mov	lr, pc
  5299c0:	e593f004 	ldr	pc, [r3, #4]
  5299c4:	e594303c 	ldr	r3, [r4, #60]
  5299c8:	e7932006 	ldr	r2, [r3, r6]
  5299cc:	e2520000 	subs	r0, r2, #0	; 0x0
  5299d0:	0a000003 	beq	5299e4 <_ZN16CollisionBodyDefD1Ev+0x8c>
  5299d4:	e5923000 	ldr	r3, [r2]
  5299d8:	e1a0e00f 	mov	lr, pc
  5299dc:	e593f004 	ldr	pc, [r3, #4]
  5299e0:	e594303c 	ldr	r3, [r4, #60]
  5299e4:	e5941040 	ldr	r1, [r4, #64]
  5299e8:	e1a02003 	mov	r2, r3
  5299ec:	e0631001 	rsb	r1, r3, r1
  5299f0:	e1550141 	cmp	r5, r1, asr #2
  5299f4:	3affffe9 	bcc	5299a0 <_ZN16CollisionBodyDefD1Ev+0x48>
  5299f8:	e594003c 	ldr	r0, [r4, #60]
  5299fc:	e3500000 	cmp	r0, #0	; 0x0
  529a00:	0a000001 	beq	529a0c <_ZN16CollisionBodyDefD1Ev+0xb4>
  529a04:	e3a01000 	mov	r1, #0	; 0x0
  529a08:	ebf98a5c 	bl	38c380 <_Z10CustomFreePvi>
  529a0c:	e1a00004 	mov	r0, r4
  529a10:	e8bd8070 	pop	{r4, r5, r6, pc}
