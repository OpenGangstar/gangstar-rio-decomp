/* _ZN16PhysicAttributesC1EiP6b2Bodyb
 * PhysicAttributes::PhysicAttributes(int, b2Body*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4666
 * Address: 0x003d6b44  Size: 0x1e4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 4666
 * Status: analysis listing
 */

003d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>:
  3d6b44:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d6b48:	eddf7a70 	flds	s15, [pc, #448]
  3d6b4c:	e1a05001 	mov	r5, r1
  3d6b50:	edc07a20 	fsts	s15, [r0, #128]
  3d6b54:	e3a0104d 	mov	r1, #77	; 0x4d
  3d6b58:	edc07a02 	fsts	s15, [r0, #8]
  3d6b5c:	edc07a05 	fsts	s15, [r0, #20]
  3d6b60:	edc07a06 	fsts	s15, [r0, #24]
  3d6b64:	e0010591 	mul	r1, r1, r5
  3d6b68:	edc07a07 	fsts	s15, [r0, #28]
  3d6b6c:	edc07a12 	fsts	s15, [r0, #72]
  3d6b70:	edc07a13 	fsts	s15, [r0, #76]
  3d6b74:	edc07a14 	fsts	s15, [r0, #80]
  3d6b78:	edc07a1e 	fsts	s15, [r0, #120]
  3d6b7c:	edc07a1f 	fsts	s15, [r0, #124]
  3d6b80:	e5805098 	str	r5, [r0, #152]
  3d6b84:	e2811001 	add	r1, r1, #1	; 0x1
  3d6b88:	e1a04000 	mov	r4, r0
  3d6b8c:	e3a06000 	mov	r6, #0	; 0x0
  3d6b90:	e1a08002 	mov	r8, r2
  3d6b94:	e1a00181 	lsl	r0, r1, #3
  3d6b98:	e59f117c 	ldr	r1, [pc, #380]	; 3d6d1c <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x1d8>
  3d6b9c:	e1a07003 	mov	r7, r3
  3d6ba0:	e5846020 	str	r6, [r4, #32]
  3d6ba4:	e3e03000 	mvn	r3, #0	; 0x0
  3d6ba8:	e08f1001 	add	r1, pc, r1
  3d6bac:	e5843054 	str	r3, [r4, #84]
  3d6bb0:	e30029fb 	movw	r2, #2555	; 0x9fb
  3d6bb4:	e5843000 	str	r3, [r4]
  3d6bb8:	e3a03002 	mov	r3, #2	; 0x2
  3d6bbc:	e5846024 	str	r6, [r4, #36]
  3d6bc0:	e5846028 	str	r6, [r4, #40]
  3d6bc4:	e5846030 	str	r6, [r4, #48]
  3d6bc8:	e5846034 	str	r6, [r4, #52]
  3d6bcc:	e5846038 	str	r6, [r4, #56]
  3d6bd0:	e584603c 	str	r6, [r4, #60]
  3d6bd4:	e5846040 	str	r6, [r4, #64]
  3d6bd8:	e5846044 	str	r6, [r4, #68]
  3d6bdc:	ebfed5b2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3d6be0:	e59f9138 	ldr	r9, [pc, #312]	; 3d6d20 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x1dc>
  3d6be4:	e1550006 	cmp	r5, r6
  3d6be8:	e3a03f9a 	mov	r3, #616	; 0x268
  3d6bec:	e08f9009 	add	r9, pc, r9
  3d6bf0:	e5805004 	str	r5, [r0, #4]
  3d6bf4:	e280b008 	add	fp, r0, #8	; 0x8
  3d6bf8:	e5803000 	str	r3, [r0]
  3d6bfc:	0a000006 	beq	3d6c1c <_ZN16PhysicAttributesC1EiP6b2Bodyb+0xd8>
  3d6c00:	e1a0a00b 	mov	sl, fp
  3d6c04:	e1a0000a 	mov	r0, sl
  3d6c08:	e2866001 	add	r6, r6, #1	; 0x1
  3d6c0c:	ebffe3bb 	bl	3cfb00 <_ZN10PhysicInfoC1Ev>
  3d6c10:	e1550006 	cmp	r5, r6
  3d6c14:	e28aaf9a 	add	sl, sl, #616	; 0x268
  3d6c18:	1afffff9 	bne	3d6c04 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0xc0>
  3d6c1c:	e3570000 	cmp	r7, #0	; 0x0
  3d6c20:	e3a03000 	mov	r3, #0	; 0x0
  3d6c24:	eddf7a39 	flds	s15, [pc, #228]
  3d6c28:	e5c43091 	strb	r3, [r4, #145]
  3d6c2c:	e5843058 	str	r3, [r4, #88]
  3d6c30:	edc47a14 	fsts	s15, [r4, #80]
  3d6c34:	e584305c 	str	r3, [r4, #92]
  3d6c38:	edc47a12 	fsts	s15, [r4, #72]
  3d6c3c:	e3e03000 	mvn	r3, #0	; 0x0
  3d6c40:	e584b094 	str	fp, [r4, #148]
  3d6c44:	e5848004 	str	r8, [r4, #4]
  3d6c48:	edc47a13 	fsts	s15, [r4, #76]
  3d6c4c:	e5843054 	str	r3, [r4, #84]
  3d6c50:	0a000013 	beq	3d6ca4 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x160>
  3d6c54:	e59fc0c8 	ldr	ip, [pc, #200]	; 3d6d24 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x1e0>
  3d6c58:	e799000c 	ldr	r0, [r9, ip]
  3d6c5c:	e5d03000 	ldrb	r3, [r0]
  3d6c60:	e3530000 	cmp	r3, #0	; 0x0
  3d6c64:	01a00003 	moveq	r0, r3
  3d6c68:	0a000009 	beq	3d6c94 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x150>
  3d6c6c:	e2803001 	add	r3, r0, #1	; 0x1
  3d6c70:	e2801064 	add	r1, r0, #100	; 0x64
  3d6c74:	ea000001 	b	3d6c80 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x13c>
  3d6c78:	e1530001 	cmp	r3, r1
  3d6c7c:	0a000008 	beq	3d6ca4 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x160>
  3d6c80:	e4d32001 	ldrb	r2, [r3], #1
  3d6c84:	e3520000 	cmp	r2, #0	; 0x0
  3d6c88:	1afffffa 	bne	3d6c78 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x134>
  3d6c8c:	e2433001 	sub	r3, r3, #1	; 0x1
  3d6c90:	e0600003 	rsb	r0, r0, r3
  3d6c94:	e799300c 	ldr	r3, [r9, ip]
  3d6c98:	e3a02001 	mov	r2, #1	; 0x1
  3d6c9c:	e5840000 	str	r0, [r4]
  3d6ca0:	e7c32000 	strb	r2, [r3, r0]
  3d6ca4:	eddf7a19 	flds	s15, [pc, #100]
  3d6ca8:	edc47a1c 	fsts	s15, [r4, #112]
  3d6cac:	edc47a05 	fsts	s15, [r4, #20]
  3d6cb0:	edc47a06 	fsts	s15, [r4, #24]
  3d6cb4:	edc47a18 	fsts	s15, [r4, #96]
  3d6cb8:	edc47a1b 	fsts	s15, [r4, #108]
  3d6cbc:	edc47a1a 	fsts	s15, [r4, #104]
  3d6cc0:	edc47a1d 	fsts	s15, [r4, #116]
  3d6cc4:	eddf7a12 	flds	s15, [pc, #72]
  3d6cc8:	edc47a03 	fsts	s15, [r4, #12]
  3d6ccc:	eef77a00 	fconsts	s15, #112
  3d6cd0:	e3a03000 	mov	r3, #0	; 0x0
  3d6cd4:	e1a00004 	mov	r0, r4
  3d6cd8:	e5c43090 	strb	r3, [r4, #144]
  3d6cdc:	e5c4302c 	strb	r3, [r4, #44]
  3d6ce0:	e5c43064 	strb	r3, [r4, #100]
  3d6ce4:	e5c43065 	strb	r3, [r4, #101]
  3d6ce8:	e5c43066 	strb	r3, [r4, #102]
  3d6cec:	e5c43084 	strb	r3, [r4, #132]
  3d6cf0:	e5c43085 	strb	r3, [r4, #133]
  3d6cf4:	e5843088 	str	r3, [r4, #136]
  3d6cf8:	e3e03000 	mvn	r3, #0	; 0x0
  3d6cfc:	e584308c 	str	r3, [r4, #140]
  3d6d00:	edc47a07 	fsts	s15, [r4, #28]
  3d6d04:	eddf7a03 	flds	s15, [pc, #12]
  3d6d08:	edc47a04 	fsts	s15, [r4, #16]
  3d6d0c:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d6d10:	00000000 	.word	0x00000000
  3d6d14:	c97423f0 	.word	0xc97423f0
  3d6d18:	497423f0 	.word	0x497423f0
  3d6d1c:	00956f78 	.word	0x00956f78
  3d6d20:	00aae8b8 	.word	0x00aae8b8
  3d6d24:	00002e80 	.word	0x00002e80
