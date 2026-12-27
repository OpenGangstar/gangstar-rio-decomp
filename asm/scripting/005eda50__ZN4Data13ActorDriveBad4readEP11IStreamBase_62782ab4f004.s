/* _ZN4Data13ActorDriveBad4readEP11IStreamBase
 * Data::ActorDriveBad::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24768
 * Address: 0x005eda50  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDriveBad
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24768
 * Status: analysis listing
 */

005eda50 <_ZN4Data13ActorDriveBad4readEP11IStreamBase>:
  5eda50:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5eda54:	e1a06001 	mov	r6, r1
  5eda58:	e24dd008 	sub	sp, sp, #8	; 0x8
  5eda5c:	e2801004 	add	r1, r0, #4	; 0x4
  5eda60:	e3a03000 	mov	r3, #0	; 0x0
  5eda64:	e1a05000 	mov	r5, r0
  5eda68:	e596c000 	ldr	ip, [r6]
  5eda6c:	e1a00006 	mov	r0, r6
  5eda70:	e3a02004 	mov	r2, #4	; 0x4
  5eda74:	e1a0e00f 	mov	lr, pc
  5eda78:	e59cf014 	ldr	pc, [ip, #20]
  5eda7c:	e3a03001 	mov	r3, #1	; 0x1
  5eda80:	e3530000 	cmp	r3, #0	; 0x0
  5eda84:	e58d3004 	str	r3, [sp, #4]
  5eda88:	1a00000f 	bne	5edacc <_ZN4Data13ActorDriveBad4readEP11IStreamBase+0x7c>
  5eda8c:	e2853005 	add	r3, r5, #5	; 0x5
  5eda90:	e2852006 	add	r2, r5, #6	; 0x6
  5eda94:	e5d20001 	ldrb	r0, [r2, #1]
  5eda98:	e1530002 	cmp	r3, r2
  5eda9c:	e5531001 	ldrb	r1, [r3, #-1]
  5edaa0:	e0201001 	eor	r1, r0, r1
  5edaa4:	e5431001 	strb	r1, [r3, #-1]
  5edaa8:	e5d20001 	ldrb	r0, [r2, #1]
  5edaac:	e0211000 	eor	r1, r1, r0
  5edab0:	e5c21001 	strb	r1, [r2, #1]
  5edab4:	e5530001 	ldrb	r0, [r3, #-1]
  5edab8:	e2422001 	sub	r2, r2, #1	; 0x1
  5edabc:	e0211000 	eor	r1, r1, r0
  5edac0:	e5431001 	strb	r1, [r3, #-1]
  5edac4:	e2833001 	add	r3, r3, #1	; 0x1
  5edac8:	3afffff1 	bcc	5eda94 <_ZN4Data13ActorDriveBad4readEP11IStreamBase+0x44>
  5edacc:	e2854008 	add	r4, r5, #8	; 0x8
  5edad0:	e3a02004 	mov	r2, #4	; 0x4
  5edad4:	e3a03000 	mov	r3, #0	; 0x0
  5edad8:	e596c000 	ldr	ip, [r6]
  5edadc:	e1a00006 	mov	r0, r6
  5edae0:	e1a01004 	mov	r1, r4
  5edae4:	e1a0e00f 	mov	lr, pc
  5edae8:	e59cf014 	ldr	pc, [ip, #20]
  5edaec:	e1a00004 	mov	r0, r4
  5edaf0:	eb00a1aa 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5edaf4:	e595000c 	ldr	r0, [r5, #12]
  5edaf8:	e3500000 	cmp	r0, #0	; 0x0
  5edafc:	0a000000 	beq	5edb04 <_ZN4Data13ActorDriveBad4readEP11IStreamBase+0xb4>
  5edb00:	ebf67ad9 	bl	38c66c <_ZdaPv>
  5edb04:	e5950008 	ldr	r0, [r5, #8]
  5edb08:	e3a03002 	mov	r3, #2	; 0x2
  5edb0c:	e59f10b4 	ldr	r1, [pc, #180]	; 5edbc8 <_ZN4Data13ActorDriveBad4readEP11IStreamBase+0x178>
  5edb10:	e300215d 	movw	r2, #349	; 0x15d
  5edb14:	e1a00310 	lsl	r0, r0, r3
  5edb18:	e08f1001 	add	r1, pc, r1
  5edb1c:	ebf679e2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5edb20:	e5953008 	ldr	r3, [r5, #8]
  5edb24:	e3530000 	cmp	r3, #0	; 0x0
  5edb28:	e585000c 	str	r0, [r5, #12]
  5edb2c:	0a000023 	beq	5edbc0 <_ZN4Data13ActorDriveBad4readEP11IStreamBase+0x170>
  5edb30:	e3a04000 	mov	r4, #0	; 0x0
  5edb34:	e3a08001 	mov	r8, #1	; 0x1
  5edb38:	e1a07104 	lsl	r7, r4, #2
  5edb3c:	e3a03000 	mov	r3, #0	; 0x0
  5edb40:	e0801007 	add	r1, r0, r7
  5edb44:	e596c000 	ldr	ip, [r6]
  5edb48:	e1a00006 	mov	r0, r6
  5edb4c:	e3a02004 	mov	r2, #4	; 0x4
  5edb50:	e1a0e00f 	mov	lr, pc
  5edb54:	e59cf014 	ldr	pc, [ip, #20]
  5edb58:	e3580000 	cmp	r8, #0	; 0x0
  5edb5c:	e58d8004 	str	r8, [sp, #4]
  5edb60:	e595300c 	ldr	r3, [r5, #12]
  5edb64:	1a000010 	bne	5edbac <_ZN4Data13ActorDriveBad4readEP11IStreamBase+0x15c>
  5edb68:	e0837007 	add	r7, r3, r7
  5edb6c:	e2873002 	add	r3, r7, #2	; 0x2
  5edb70:	e2877001 	add	r7, r7, #1	; 0x1
  5edb74:	e5d31001 	ldrb	r1, [r3, #1]
  5edb78:	e1570003 	cmp	r7, r3
  5edb7c:	e5572001 	ldrb	r2, [r7, #-1]
  5edb80:	e0212002 	eor	r2, r1, r2
  5edb84:	e5472001 	strb	r2, [r7, #-1]
  5edb88:	e5d31001 	ldrb	r1, [r3, #1]
  5edb8c:	e0222001 	eor	r2, r2, r1
  5edb90:	e5c32001 	strb	r2, [r3, #1]
  5edb94:	e5571001 	ldrb	r1, [r7, #-1]
  5edb98:	e2433001 	sub	r3, r3, #1	; 0x1
  5edb9c:	e0222001 	eor	r2, r2, r1
  5edba0:	e5472001 	strb	r2, [r7, #-1]
  5edba4:	e2877001 	add	r7, r7, #1	; 0x1
  5edba8:	3afffff1 	bcc	5edb74 <_ZN4Data13ActorDriveBad4readEP11IStreamBase+0x124>
  5edbac:	e5953008 	ldr	r3, [r5, #8]
  5edbb0:	e2844001 	add	r4, r4, #1	; 0x1
  5edbb4:	e1530004 	cmp	r3, r4
  5edbb8:	8595000c 	ldrhi	r0, [r5, #12]
  5edbbc:	8affffdd 	bhi	5edb38 <_ZN4Data13ActorDriveBad4readEP11IStreamBase+0xe8>
  5edbc0:	e28dd008 	add	sp, sp, #8	; 0x8
  5edbc4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5edbc8:	00765888 	.word	0x00765888
