/* _ZN4Data14ActorDriveWell4readEP11IStreamBase
 * Data::ActorDriveWell::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14734
 * Address: 0x005eddec  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDriveWell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14734
 * Status: analysis listing
 */

005eddec <_ZN4Data14ActorDriveWell4readEP11IStreamBase>:
  5eddec:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5eddf0:	e1a06001 	mov	r6, r1
  5eddf4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5eddf8:	e2801004 	add	r1, r0, #4	; 0x4
  5eddfc:	e3a03000 	mov	r3, #0	; 0x0
  5ede00:	e1a05000 	mov	r5, r0
  5ede04:	e596c000 	ldr	ip, [r6]
  5ede08:	e1a00006 	mov	r0, r6
  5ede0c:	e3a02004 	mov	r2, #4	; 0x4
  5ede10:	e1a0e00f 	mov	lr, pc
  5ede14:	e59cf014 	ldr	pc, [ip, #20]
  5ede18:	e3a03001 	mov	r3, #1	; 0x1
  5ede1c:	e3530000 	cmp	r3, #0	; 0x0
  5ede20:	e58d3004 	str	r3, [sp, #4]
  5ede24:	1a00000f 	bne	5ede68 <_ZN4Data14ActorDriveWell4readEP11IStreamBase+0x7c>
  5ede28:	e2853005 	add	r3, r5, #5	; 0x5
  5ede2c:	e2852006 	add	r2, r5, #6	; 0x6
  5ede30:	e5d20001 	ldrb	r0, [r2, #1]
  5ede34:	e1530002 	cmp	r3, r2
  5ede38:	e5531001 	ldrb	r1, [r3, #-1]
  5ede3c:	e0201001 	eor	r1, r0, r1
  5ede40:	e5431001 	strb	r1, [r3, #-1]
  5ede44:	e5d20001 	ldrb	r0, [r2, #1]
  5ede48:	e0211000 	eor	r1, r1, r0
  5ede4c:	e5c21001 	strb	r1, [r2, #1]
  5ede50:	e5530001 	ldrb	r0, [r3, #-1]
  5ede54:	e2422001 	sub	r2, r2, #1	; 0x1
  5ede58:	e0211000 	eor	r1, r1, r0
  5ede5c:	e5431001 	strb	r1, [r3, #-1]
  5ede60:	e2833001 	add	r3, r3, #1	; 0x1
  5ede64:	3afffff1 	bcc	5ede30 <_ZN4Data14ActorDriveWell4readEP11IStreamBase+0x44>
  5ede68:	e2854008 	add	r4, r5, #8	; 0x8
  5ede6c:	e3a02004 	mov	r2, #4	; 0x4
  5ede70:	e3a03000 	mov	r3, #0	; 0x0
  5ede74:	e596c000 	ldr	ip, [r6]
  5ede78:	e1a00006 	mov	r0, r6
  5ede7c:	e1a01004 	mov	r1, r4
  5ede80:	e1a0e00f 	mov	lr, pc
  5ede84:	e59cf014 	ldr	pc, [ip, #20]
  5ede88:	e1a00004 	mov	r0, r4
  5ede8c:	eb00a0c3 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ede90:	e595000c 	ldr	r0, [r5, #12]
  5ede94:	e3500000 	cmp	r0, #0	; 0x0
  5ede98:	0a000000 	beq	5edea0 <_ZN4Data14ActorDriveWell4readEP11IStreamBase+0xb4>
  5ede9c:	ebf679f2 	bl	38c66c <_ZdaPv>
  5edea0:	e5950008 	ldr	r0, [r5, #8]
  5edea4:	e3a03002 	mov	r3, #2	; 0x2
  5edea8:	e59f10b4 	ldr	r1, [pc, #180]	; 5edf64 <_ZN4Data14ActorDriveWell4readEP11IStreamBase+0x178>
  5edeac:	e300219a 	movw	r2, #410	; 0x19a
  5edeb0:	e1a00310 	lsl	r0, r0, r3
  5edeb4:	e08f1001 	add	r1, pc, r1
  5edeb8:	ebf678fb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5edebc:	e5953008 	ldr	r3, [r5, #8]
  5edec0:	e3530000 	cmp	r3, #0	; 0x0
  5edec4:	e585000c 	str	r0, [r5, #12]
  5edec8:	0a000023 	beq	5edf5c <_ZN4Data14ActorDriveWell4readEP11IStreamBase+0x170>
  5edecc:	e3a04000 	mov	r4, #0	; 0x0
  5eded0:	e3a08001 	mov	r8, #1	; 0x1
  5eded4:	e1a07104 	lsl	r7, r4, #2
  5eded8:	e3a03000 	mov	r3, #0	; 0x0
  5ededc:	e0801007 	add	r1, r0, r7
  5edee0:	e596c000 	ldr	ip, [r6]
  5edee4:	e1a00006 	mov	r0, r6
  5edee8:	e3a02004 	mov	r2, #4	; 0x4
  5edeec:	e1a0e00f 	mov	lr, pc
  5edef0:	e59cf014 	ldr	pc, [ip, #20]
  5edef4:	e3580000 	cmp	r8, #0	; 0x0
  5edef8:	e58d8004 	str	r8, [sp, #4]
  5edefc:	e595300c 	ldr	r3, [r5, #12]
  5edf00:	1a000010 	bne	5edf48 <_ZN4Data14ActorDriveWell4readEP11IStreamBase+0x15c>
  5edf04:	e0837007 	add	r7, r3, r7
  5edf08:	e2873002 	add	r3, r7, #2	; 0x2
  5edf0c:	e2877001 	add	r7, r7, #1	; 0x1
  5edf10:	e5d31001 	ldrb	r1, [r3, #1]
  5edf14:	e1570003 	cmp	r7, r3
  5edf18:	e5572001 	ldrb	r2, [r7, #-1]
  5edf1c:	e0212002 	eor	r2, r1, r2
  5edf20:	e5472001 	strb	r2, [r7, #-1]
  5edf24:	e5d31001 	ldrb	r1, [r3, #1]
  5edf28:	e0222001 	eor	r2, r2, r1
  5edf2c:	e5c32001 	strb	r2, [r3, #1]
  5edf30:	e5571001 	ldrb	r1, [r7, #-1]
  5edf34:	e2433001 	sub	r3, r3, #1	; 0x1
  5edf38:	e0222001 	eor	r2, r2, r1
  5edf3c:	e5472001 	strb	r2, [r7, #-1]
  5edf40:	e2877001 	add	r7, r7, #1	; 0x1
  5edf44:	3afffff1 	bcc	5edf10 <_ZN4Data14ActorDriveWell4readEP11IStreamBase+0x124>
  5edf48:	e5953008 	ldr	r3, [r5, #8]
  5edf4c:	e2844001 	add	r4, r4, #1	; 0x1
  5edf50:	e1530004 	cmp	r3, r4
  5edf54:	8595000c 	ldrhi	r0, [r5, #12]
  5edf58:	8affffdd 	bhi	5eded4 <_ZN4Data14ActorDriveWell4readEP11IStreamBase+0xe8>
  5edf5c:	e28dd008 	add	sp, sp, #8	; 0x8
  5edf60:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5edf64:	007654ec 	.word	0x007654ec
