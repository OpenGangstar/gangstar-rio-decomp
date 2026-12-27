/* _ZN16PhysicAttributesC2EiP6b2Bodyb
 * PhysicAttributes::PhysicAttributes(int, b2Body*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36381
 * Address: 0x003d6960  Size: 0x1e4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 36381
 * Status: analysis listing
 */

003d6960 <_ZN16PhysicAttributesC2EiP6b2Bodyb>:
  3d6960:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d6964:	eddf7a70 	flds	s15, [pc, #448]
  3d6968:	e1a05001 	mov	r5, r1
  3d696c:	edc07a20 	fsts	s15, [r0, #128]
  3d6970:	e3a0104d 	mov	r1, #77	; 0x4d
  3d6974:	edc07a02 	fsts	s15, [r0, #8]
  3d6978:	edc07a05 	fsts	s15, [r0, #20]
  3d697c:	edc07a06 	fsts	s15, [r0, #24]
  3d6980:	e0010591 	mul	r1, r1, r5
  3d6984:	edc07a07 	fsts	s15, [r0, #28]
  3d6988:	edc07a12 	fsts	s15, [r0, #72]
  3d698c:	edc07a13 	fsts	s15, [r0, #76]
  3d6990:	edc07a14 	fsts	s15, [r0, #80]
  3d6994:	edc07a1e 	fsts	s15, [r0, #120]
  3d6998:	edc07a1f 	fsts	s15, [r0, #124]
  3d699c:	e5805098 	str	r5, [r0, #152]
  3d69a0:	e2811001 	add	r1, r1, #1	; 0x1
  3d69a4:	e1a04000 	mov	r4, r0
  3d69a8:	e3a06000 	mov	r6, #0	; 0x0
  3d69ac:	e1a08002 	mov	r8, r2
  3d69b0:	e1a00181 	lsl	r0, r1, #3
  3d69b4:	e59f117c 	ldr	r1, [pc, #380]	; 3d6b38 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x1d8>
  3d69b8:	e1a07003 	mov	r7, r3
  3d69bc:	e5846020 	str	r6, [r4, #32]
  3d69c0:	e3e03000 	mvn	r3, #0	; 0x0
  3d69c4:	e08f1001 	add	r1, pc, r1
  3d69c8:	e5843054 	str	r3, [r4, #84]
  3d69cc:	e30029fb 	movw	r2, #2555	; 0x9fb
  3d69d0:	e5843000 	str	r3, [r4]
  3d69d4:	e3a03002 	mov	r3, #2	; 0x2
  3d69d8:	e5846024 	str	r6, [r4, #36]
  3d69dc:	e5846028 	str	r6, [r4, #40]
  3d69e0:	e5846030 	str	r6, [r4, #48]
  3d69e4:	e5846034 	str	r6, [r4, #52]
  3d69e8:	e5846038 	str	r6, [r4, #56]
  3d69ec:	e584603c 	str	r6, [r4, #60]
  3d69f0:	e5846040 	str	r6, [r4, #64]
  3d69f4:	e5846044 	str	r6, [r4, #68]
  3d69f8:	ebfed62b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3d69fc:	e59f9138 	ldr	r9, [pc, #312]	; 3d6b3c <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x1dc>
  3d6a00:	e1550006 	cmp	r5, r6
  3d6a04:	e3a03f9a 	mov	r3, #616	; 0x268
  3d6a08:	e08f9009 	add	r9, pc, r9
  3d6a0c:	e5805004 	str	r5, [r0, #4]
  3d6a10:	e280b008 	add	fp, r0, #8	; 0x8
  3d6a14:	e5803000 	str	r3, [r0]
  3d6a18:	0a000006 	beq	3d6a38 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0xd8>
  3d6a1c:	e1a0a00b 	mov	sl, fp
  3d6a20:	e1a0000a 	mov	r0, sl
  3d6a24:	e2866001 	add	r6, r6, #1	; 0x1
  3d6a28:	ebffe434 	bl	3cfb00 <_ZN10PhysicInfoC1Ev>
  3d6a2c:	e1550006 	cmp	r5, r6
  3d6a30:	e28aaf9a 	add	sl, sl, #616	; 0x268
  3d6a34:	1afffff9 	bne	3d6a20 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0xc0>
  3d6a38:	e3570000 	cmp	r7, #0	; 0x0
  3d6a3c:	e3a03000 	mov	r3, #0	; 0x0
  3d6a40:	eddf7a39 	flds	s15, [pc, #228]
  3d6a44:	e5c43091 	strb	r3, [r4, #145]
  3d6a48:	e5843058 	str	r3, [r4, #88]
  3d6a4c:	edc47a14 	fsts	s15, [r4, #80]
  3d6a50:	e584305c 	str	r3, [r4, #92]
  3d6a54:	edc47a12 	fsts	s15, [r4, #72]
  3d6a58:	e3e03000 	mvn	r3, #0	; 0x0
  3d6a5c:	e584b094 	str	fp, [r4, #148]
  3d6a60:	e5848004 	str	r8, [r4, #4]
  3d6a64:	edc47a13 	fsts	s15, [r4, #76]
  3d6a68:	e5843054 	str	r3, [r4, #84]
  3d6a6c:	0a000013 	beq	3d6ac0 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x160>
  3d6a70:	e59fc0c8 	ldr	ip, [pc, #200]	; 3d6b40 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x1e0>
  3d6a74:	e799000c 	ldr	r0, [r9, ip]
  3d6a78:	e5d03000 	ldrb	r3, [r0]
  3d6a7c:	e3530000 	cmp	r3, #0	; 0x0
  3d6a80:	01a00003 	moveq	r0, r3
  3d6a84:	0a000009 	beq	3d6ab0 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x150>
  3d6a88:	e2803001 	add	r3, r0, #1	; 0x1
  3d6a8c:	e2801064 	add	r1, r0, #100	; 0x64
  3d6a90:	ea000001 	b	3d6a9c <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x13c>
  3d6a94:	e1530001 	cmp	r3, r1
  3d6a98:	0a000008 	beq	3d6ac0 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x160>
  3d6a9c:	e4d32001 	ldrb	r2, [r3], #1
  3d6aa0:	e3520000 	cmp	r2, #0	; 0x0
  3d6aa4:	1afffffa 	bne	3d6a94 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x134>
  3d6aa8:	e2433001 	sub	r3, r3, #1	; 0x1
  3d6aac:	e0600003 	rsb	r0, r0, r3
  3d6ab0:	e799300c 	ldr	r3, [r9, ip]
  3d6ab4:	e3a02001 	mov	r2, #1	; 0x1
  3d6ab8:	e5840000 	str	r0, [r4]
  3d6abc:	e7c32000 	strb	r2, [r3, r0]
  3d6ac0:	eddf7a19 	flds	s15, [pc, #100]
  3d6ac4:	edc47a1c 	fsts	s15, [r4, #112]
  3d6ac8:	edc47a05 	fsts	s15, [r4, #20]
  3d6acc:	edc47a06 	fsts	s15, [r4, #24]
  3d6ad0:	edc47a18 	fsts	s15, [r4, #96]
  3d6ad4:	edc47a1b 	fsts	s15, [r4, #108]
  3d6ad8:	edc47a1a 	fsts	s15, [r4, #104]
  3d6adc:	edc47a1d 	fsts	s15, [r4, #116]
  3d6ae0:	eddf7a12 	flds	s15, [pc, #72]
  3d6ae4:	edc47a03 	fsts	s15, [r4, #12]
  3d6ae8:	eef77a00 	fconsts	s15, #112
  3d6aec:	e3a03000 	mov	r3, #0	; 0x0
  3d6af0:	e1a00004 	mov	r0, r4
  3d6af4:	e5c43090 	strb	r3, [r4, #144]
  3d6af8:	e5c4302c 	strb	r3, [r4, #44]
  3d6afc:	e5c43064 	strb	r3, [r4, #100]
  3d6b00:	e5c43065 	strb	r3, [r4, #101]
  3d6b04:	e5c43066 	strb	r3, [r4, #102]
  3d6b08:	e5c43084 	strb	r3, [r4, #132]
  3d6b0c:	e5c43085 	strb	r3, [r4, #133]
  3d6b10:	e5843088 	str	r3, [r4, #136]
  3d6b14:	e3e03000 	mvn	r3, #0	; 0x0
  3d6b18:	e584308c 	str	r3, [r4, #140]
  3d6b1c:	edc47a07 	fsts	s15, [r4, #28]
  3d6b20:	eddf7a03 	flds	s15, [pc, #12]
  3d6b24:	edc47a04 	fsts	s15, [r4, #16]
  3d6b28:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d6b2c:	00000000 	.word	0x00000000
  3d6b30:	c97423f0 	.word	0xc97423f0
  3d6b34:	497423f0 	.word	0x497423f0
  3d6b38:	0095715c 	.word	0x0095715c
  3d6b3c:	00aaea9c 	.word	0x00aaea9c
  3d6b40:	00002e80 	.word	0x00002e80
