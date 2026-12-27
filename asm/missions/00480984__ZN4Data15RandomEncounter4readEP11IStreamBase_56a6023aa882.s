/* _ZN4Data15RandomEncounter4readEP11IStreamBase
 * Data::RandomEncounter::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6768
 * Address: 0x00480984  Size: 0x2a0
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::RandomEncounter
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6768
 * Status: analysis listing
 */

00480984 <_ZN4Data15RandomEncounter4readEP11IStreamBase>:
  480984:	e92d4030 	push	{r4, r5, lr}
  480988:	e1a05001 	mov	r5, r1
  48098c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  480990:	e2801004 	add	r1, r0, #4	; 0x4
  480994:	e3a03000 	mov	r3, #0	; 0x0
  480998:	e1a04000 	mov	r4, r0
  48099c:	e595c000 	ldr	ip, [r5]
  4809a0:	e1a00005 	mov	r0, r5
  4809a4:	e3a02004 	mov	r2, #4	; 0x4
  4809a8:	e1a0e00f 	mov	lr, pc
  4809ac:	e59cf014 	ldr	pc, [ip, #20]
  4809b0:	e3a03001 	mov	r3, #1	; 0x1
  4809b4:	e3530000 	cmp	r3, #0	; 0x0
  4809b8:	e58d3004 	str	r3, [sp, #4]
  4809bc:	1a00000f 	bne	480a00 <_ZN4Data15RandomEncounter4readEP11IStreamBase+0x7c>
  4809c0:	e2843005 	add	r3, r4, #5	; 0x5
  4809c4:	e2842006 	add	r2, r4, #6	; 0x6
  4809c8:	e5d20001 	ldrb	r0, [r2, #1]
  4809cc:	e1530002 	cmp	r3, r2
  4809d0:	e5531001 	ldrb	r1, [r3, #-1]
  4809d4:	e0201001 	eor	r1, r0, r1
  4809d8:	e5431001 	strb	r1, [r3, #-1]
  4809dc:	e5d20001 	ldrb	r0, [r2, #1]
  4809e0:	e0211000 	eor	r1, r1, r0
  4809e4:	e5c21001 	strb	r1, [r2, #1]
  4809e8:	e5530001 	ldrb	r0, [r3, #-1]
  4809ec:	e2422001 	sub	r2, r2, #1	; 0x1
  4809f0:	e0211000 	eor	r1, r1, r0
  4809f4:	e5431001 	strb	r1, [r3, #-1]
  4809f8:	e2833001 	add	r3, r3, #1	; 0x1
  4809fc:	3afffff1 	bcc	4809c8 <_ZN4Data15RandomEncounter4readEP11IStreamBase+0x44>
  480a00:	e3a03000 	mov	r3, #0	; 0x0
  480a04:	e595c000 	ldr	ip, [r5]
  480a08:	e1a00005 	mov	r0, r5
  480a0c:	e2841008 	add	r1, r4, #8	; 0x8
  480a10:	e3a02004 	mov	r2, #4	; 0x4
  480a14:	e1a0e00f 	mov	lr, pc
  480a18:	e59cf014 	ldr	pc, [ip, #20]
  480a1c:	e3a03001 	mov	r3, #1	; 0x1
  480a20:	e3530000 	cmp	r3, #0	; 0x0
  480a24:	e58d3004 	str	r3, [sp, #4]
  480a28:	1a00000f 	bne	480a6c <_ZN4Data15RandomEncounter4readEP11IStreamBase+0xe8>
  480a2c:	e2843009 	add	r3, r4, #9	; 0x9
  480a30:	e284200a 	add	r2, r4, #10	; 0xa
  480a34:	e5d20001 	ldrb	r0, [r2, #1]
  480a38:	e1530002 	cmp	r3, r2
  480a3c:	e5531001 	ldrb	r1, [r3, #-1]
  480a40:	e0201001 	eor	r1, r0, r1
  480a44:	e5431001 	strb	r1, [r3, #-1]
  480a48:	e5d20001 	ldrb	r0, [r2, #1]
  480a4c:	e0211000 	eor	r1, r1, r0
  480a50:	e5c21001 	strb	r1, [r2, #1]
  480a54:	e5530001 	ldrb	r0, [r3, #-1]
  480a58:	e2422001 	sub	r2, r2, #1	; 0x1
  480a5c:	e0211000 	eor	r1, r1, r0
  480a60:	e5431001 	strb	r1, [r3, #-1]
  480a64:	e2833001 	add	r3, r3, #1	; 0x1
  480a68:	3afffff1 	bcc	480a34 <_ZN4Data15RandomEncounter4readEP11IStreamBase+0xb0>
  480a6c:	e3a03000 	mov	r3, #0	; 0x0
  480a70:	e595c000 	ldr	ip, [r5]
  480a74:	e1a00005 	mov	r0, r5
  480a78:	e284100c 	add	r1, r4, #12	; 0xc
  480a7c:	e3a02004 	mov	r2, #4	; 0x4
  480a80:	e1a0e00f 	mov	lr, pc
  480a84:	e59cf014 	ldr	pc, [ip, #20]
  480a88:	e3a03001 	mov	r3, #1	; 0x1
  480a8c:	e3530000 	cmp	r3, #0	; 0x0
  480a90:	e58d3004 	str	r3, [sp, #4]
  480a94:	1a00000f 	bne	480ad8 <_ZN4Data15RandomEncounter4readEP11IStreamBase+0x154>
  480a98:	e284300d 	add	r3, r4, #13	; 0xd
  480a9c:	e284200e 	add	r2, r4, #14	; 0xe
  480aa0:	e5d20001 	ldrb	r0, [r2, #1]
  480aa4:	e1530002 	cmp	r3, r2
  480aa8:	e5531001 	ldrb	r1, [r3, #-1]
  480aac:	e0201001 	eor	r1, r0, r1
  480ab0:	e5431001 	strb	r1, [r3, #-1]
  480ab4:	e5d20001 	ldrb	r0, [r2, #1]
  480ab8:	e0211000 	eor	r1, r1, r0
  480abc:	e5c21001 	strb	r1, [r2, #1]
  480ac0:	e5530001 	ldrb	r0, [r3, #-1]
  480ac4:	e2422001 	sub	r2, r2, #1	; 0x1
  480ac8:	e0211000 	eor	r1, r1, r0
  480acc:	e5431001 	strb	r1, [r3, #-1]
  480ad0:	e2833001 	add	r3, r3, #1	; 0x1
  480ad4:	3afffff1 	bcc	480aa0 <_ZN4Data15RandomEncounter4readEP11IStreamBase+0x11c>
  480ad8:	e3a03000 	mov	r3, #0	; 0x0
  480adc:	e595c000 	ldr	ip, [r5]
  480ae0:	e1a00005 	mov	r0, r5
  480ae4:	e2841010 	add	r1, r4, #16	; 0x10
  480ae8:	e3a02004 	mov	r2, #4	; 0x4
  480aec:	e1a0e00f 	mov	lr, pc
  480af0:	e59cf014 	ldr	pc, [ip, #20]
  480af4:	e3a03001 	mov	r3, #1	; 0x1
  480af8:	e3530000 	cmp	r3, #0	; 0x0
  480afc:	e58d3004 	str	r3, [sp, #4]
  480b00:	1a00000f 	bne	480b44 <_ZN4Data15RandomEncounter4readEP11IStreamBase+0x1c0>
  480b04:	e2843011 	add	r3, r4, #17	; 0x11
  480b08:	e2842012 	add	r2, r4, #18	; 0x12
  480b0c:	e5d20001 	ldrb	r0, [r2, #1]
  480b10:	e1530002 	cmp	r3, r2
  480b14:	e5531001 	ldrb	r1, [r3, #-1]
  480b18:	e0201001 	eor	r1, r0, r1
  480b1c:	e5431001 	strb	r1, [r3, #-1]
  480b20:	e5d20001 	ldrb	r0, [r2, #1]
  480b24:	e0211000 	eor	r1, r1, r0
  480b28:	e5c21001 	strb	r1, [r2, #1]
  480b2c:	e5530001 	ldrb	r0, [r3, #-1]
  480b30:	e2422001 	sub	r2, r2, #1	; 0x1
  480b34:	e0211000 	eor	r1, r1, r0
  480b38:	e5431001 	strb	r1, [r3, #-1]
  480b3c:	e2833001 	add	r3, r3, #1	; 0x1
  480b40:	3afffff1 	bcc	480b0c <_ZN4Data15RandomEncounter4readEP11IStreamBase+0x188>
  480b44:	e3a03000 	mov	r3, #0	; 0x0
  480b48:	e595c000 	ldr	ip, [r5]
  480b4c:	e1a00005 	mov	r0, r5
  480b50:	e2841014 	add	r1, r4, #20	; 0x14
  480b54:	e3a02004 	mov	r2, #4	; 0x4
  480b58:	e1a0e00f 	mov	lr, pc
  480b5c:	e59cf014 	ldr	pc, [ip, #20]
  480b60:	e3a03001 	mov	r3, #1	; 0x1
  480b64:	e3530000 	cmp	r3, #0	; 0x0
  480b68:	e58d3004 	str	r3, [sp, #4]
  480b6c:	1a00000f 	bne	480bb0 <_ZN4Data15RandomEncounter4readEP11IStreamBase+0x22c>
  480b70:	e2843015 	add	r3, r4, #21	; 0x15
  480b74:	e2842016 	add	r2, r4, #22	; 0x16
  480b78:	e5d20001 	ldrb	r0, [r2, #1]
  480b7c:	e1530002 	cmp	r3, r2
  480b80:	e5531001 	ldrb	r1, [r3, #-1]
  480b84:	e0201001 	eor	r1, r0, r1
  480b88:	e5431001 	strb	r1, [r3, #-1]
  480b8c:	e5d20001 	ldrb	r0, [r2, #1]
  480b90:	e0211000 	eor	r1, r1, r0
  480b94:	e5c21001 	strb	r1, [r2, #1]
  480b98:	e5530001 	ldrb	r0, [r3, #-1]
  480b9c:	e2422001 	sub	r2, r2, #1	; 0x1
  480ba0:	e0211000 	eor	r1, r1, r0
  480ba4:	e5431001 	strb	r1, [r3, #-1]
  480ba8:	e2833001 	add	r3, r3, #1	; 0x1
  480bac:	3afffff1 	bcc	480b78 <_ZN4Data15RandomEncounter4readEP11IStreamBase+0x1f4>
  480bb0:	e3a03000 	mov	r3, #0	; 0x0
  480bb4:	e1a00005 	mov	r0, r5
  480bb8:	e595c000 	ldr	ip, [r5]
  480bbc:	e2841018 	add	r1, r4, #24	; 0x18
  480bc0:	e3a02004 	mov	r2, #4	; 0x4
  480bc4:	e1a0e00f 	mov	lr, pc
  480bc8:	e59cf014 	ldr	pc, [ip, #20]
  480bcc:	e3a03001 	mov	r3, #1	; 0x1
  480bd0:	e3530000 	cmp	r3, #0	; 0x0
  480bd4:	e58d3004 	str	r3, [sp, #4]
  480bd8:	1a00000f 	bne	480c1c <_ZN4Data15RandomEncounter4readEP11IStreamBase+0x298>
  480bdc:	e284301a 	add	r3, r4, #26	; 0x1a
  480be0:	e2844019 	add	r4, r4, #25	; 0x19
  480be4:	e5d31001 	ldrb	r1, [r3, #1]
  480be8:	e1530004 	cmp	r3, r4
  480bec:	e5542001 	ldrb	r2, [r4, #-1]
  480bf0:	e0212002 	eor	r2, r1, r2
  480bf4:	e5442001 	strb	r2, [r4, #-1]
  480bf8:	e5d31001 	ldrb	r1, [r3, #1]
  480bfc:	e0222001 	eor	r2, r2, r1
  480c00:	e5c32001 	strb	r2, [r3, #1]
  480c04:	e5541001 	ldrb	r1, [r4, #-1]
  480c08:	e2433001 	sub	r3, r3, #1	; 0x1
  480c0c:	e0222001 	eor	r2, r2, r1
  480c10:	e5442001 	strb	r2, [r4, #-1]
  480c14:	e2844001 	add	r4, r4, #1	; 0x1
  480c18:	8afffff1 	bhi	480be4 <_ZN4Data15RandomEncounter4readEP11IStreamBase+0x260>
  480c1c:	e28dd00c 	add	sp, sp, #12	; 0xc
  480c20:	e8bd8030 	pop	{r4, r5, pc}
