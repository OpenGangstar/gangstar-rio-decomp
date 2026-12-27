/* _ZN16CollisionBodyDefD2Ev
 * CollisionBodyDef::~CollisionBodyDef()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7719
 * Address: 0x0052989c  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionBodyDef
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7719
 * Status: analysis listing
 */

0052989c <_ZN16CollisionBodyDefD2Ev>:
  52989c:	e92d4070 	push	{r4, r5, r6, lr}
  5298a0:	e590302c 	ldr	r3, [r0, #44]
  5298a4:	e3a02000 	mov	r2, #0	; 0x0
  5298a8:	e1a04000 	mov	r4, r0
  5298ac:	e1530002 	cmp	r3, r2
  5298b0:	e580202c 	str	r2, [r0, #44]
  5298b4:	0a000003 	beq	5298c8 <_ZN16CollisionBodyDefD2Ev+0x2c>
  5298b8:	e3e02000 	mvn	r2, #0	; 0x0
  5298bc:	e1a00003 	mov	r0, r3
  5298c0:	e5832000 	str	r2, [r3]
  5298c4:	ebf98b66 	bl	38c664 <_ZdlPv>
  5298c8:	e594203c 	ldr	r2, [r4, #60]
  5298cc:	e5943040 	ldr	r3, [r4, #64]
  5298d0:	e0623003 	rsb	r3, r2, r3
  5298d4:	e1b03123 	lsrs	r3, r3, #2
  5298d8:	0a000017 	beq	52993c <_ZN16CollisionBodyDefD2Ev+0xa0>
  5298dc:	e1a03002 	mov	r3, r2
  5298e0:	e3a05000 	mov	r5, #0	; 0x0
  5298e4:	e7922105 	ldr	r2, [r2, r5, lsl #2]
  5298e8:	e1a06105 	lsl	r6, r5, #2
  5298ec:	e2855001 	add	r5, r5, #1	; 0x1
  5298f0:	e5922004 	ldr	r2, [r2, #4]
  5298f4:	e2520000 	subs	r0, r2, #0	; 0x0
  5298f8:	0a000003 	beq	52990c <_ZN16CollisionBodyDefD2Ev+0x70>
  5298fc:	e5923000 	ldr	r3, [r2]
  529900:	e1a0e00f 	mov	lr, pc
  529904:	e593f004 	ldr	pc, [r3, #4]
  529908:	e594303c 	ldr	r3, [r4, #60]
  52990c:	e7932006 	ldr	r2, [r3, r6]
  529910:	e2520000 	subs	r0, r2, #0	; 0x0
  529914:	0a000003 	beq	529928 <_ZN16CollisionBodyDefD2Ev+0x8c>
  529918:	e5923000 	ldr	r3, [r2]
  52991c:	e1a0e00f 	mov	lr, pc
  529920:	e593f004 	ldr	pc, [r3, #4]
  529924:	e594303c 	ldr	r3, [r4, #60]
  529928:	e5941040 	ldr	r1, [r4, #64]
  52992c:	e1a02003 	mov	r2, r3
  529930:	e0631001 	rsb	r1, r3, r1
  529934:	e1550141 	cmp	r5, r1, asr #2
  529938:	3affffe9 	bcc	5298e4 <_ZN16CollisionBodyDefD2Ev+0x48>
  52993c:	e594003c 	ldr	r0, [r4, #60]
  529940:	e3500000 	cmp	r0, #0	; 0x0
  529944:	0a000001 	beq	529950 <_ZN16CollisionBodyDefD2Ev+0xb4>
  529948:	e3a01000 	mov	r1, #0	; 0x0
  52994c:	ebf98a8b 	bl	38c380 <_Z10CustomFreePvi>
  529950:	e1a00004 	mov	r0, r4
  529954:	e8bd8070 	pop	{r4, r5, r6, pc}
