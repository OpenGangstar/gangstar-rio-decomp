/* _ZN16PhysicAttributes22UpdateStaticCollisionsEv
 * PhysicAttributes::UpdateStaticCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21538
 * Address: 0x003e0af0  Size: 0x254
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 21538
 * Status: analysis listing
 */

003e0af0 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv>:
  3e0af0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e0af4:	e59f6234 	ldr	r6, [pc, #564]	; 3e0d30 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x240>
  3e0af8:	e59fa234 	ldr	sl, [pc, #564]	; 3e0d34 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x244>
  3e0afc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3e0b00:	e08f6006 	add	r6, pc, r6
  3e0b04:	e59f122c 	ldr	r1, [pc, #556]	; 3e0d38 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x248>
  3e0b08:	e59f222c 	ldr	r2, [pc, #556]	; 3e0d3c <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x24c>
  3e0b0c:	e796400a 	ldr	r4, [r6, sl]
  3e0b10:	e7960001 	ldr	r0, [r6, r1]
  3e0b14:	e58d1004 	str	r1, [sp, #4]
  3e0b18:	e7961002 	ldr	r1, [r6, r2]
  3e0b1c:	e1d470b0 	ldrh	r7, [r4]
  3e0b20:	e590c004 	ldr	ip, [r0, #4]
  3e0b24:	e5915004 	ldr	r5, [r1, #4]
  3e0b28:	e2877001 	add	r7, r7, #1	; 0x1
  3e0b2c:	e5913000 	ldr	r3, [r1]
  3e0b30:	e5909008 	ldr	r9, [r0, #8]
  3e0b34:	e6ff7077 	uxth	r7, r7
  3e0b38:	e58d200c 	str	r2, [sp, #12]
  3e0b3c:	e3570b01 	cmp	r7, #1024	; 0x400
  3e0b40:	e5902000 	ldr	r2, [r0]
  3e0b44:	e5805004 	str	r5, [r0, #4]
  3e0b48:	e0635005 	rsb	r5, r3, r5
  3e0b4c:	e5918008 	ldr	r8, [r1, #8]
  3e0b50:	e5812000 	str	r2, [r1]
  3e0b54:	e5819008 	str	r9, [r1, #8]
  3e0b58:	e581c004 	str	ip, [r1, #4]
  3e0b5c:	a3a01000 	movge	r1, #0	; 0x0
  3e0b60:	e1c470b0 	strh	r7, [r4]
  3e0b64:	a1c410b0 	strhge	r1, [r4]
  3e0b68:	e1b05145 	asrs	r5, r5, #2
  3e0b6c:	e5803000 	str	r3, [r0]
  3e0b70:	e5808008 	str	r8, [r0, #8]
  3e0b74:	e58d5008 	str	r5, [sp, #8]
  3e0b78:	0a000031 	beq	3e0c44 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x154>
  3e0b7c:	e59f11bc 	ldr	r1, [pc, #444]	; 3e0d40 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x250>
  3e0b80:	e3a04000 	mov	r4, #0	; 0x0
  3e0b84:	e28d9014 	add	r9, sp, #20	; 0x14
  3e0b88:	e7967001 	ldr	r7, [r6, r1]
  3e0b8c:	ea000002 	b	3e0b9c <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0xac>
  3e0b90:	e59d1004 	ldr	r1, [sp, #4]
  3e0b94:	e7963001 	ldr	r3, [r6, r1]
  3e0b98:	e5933000 	ldr	r3, [r3]
  3e0b9c:	e1a01104 	lsl	r1, r4, #2
  3e0ba0:	e597b00c 	ldr	fp, [r7, #12]
  3e0ba4:	e0832001 	add	r2, r3, r1
  3e0ba8:	e597502c 	ldr	r5, [r7, #44]
  3e0bac:	e19310b1 	ldrh	r1, [r3, r1]
  3e0bb0:	e1a00009 	mov	r0, r9
  3e0bb4:	e1d2c0b2 	ldrh	ip, [r2, #2]
  3e0bb8:	e5d22002 	ldrb	r2, [r2, #2]
  3e0bbc:	e1a010a1 	lsr	r1, r1, #1
  3e0bc0:	e1a0c1ac 	lsr	ip, ip, #3
  3e0bc4:	e2022007 	and	r2, r2, #7	; 0x7
  3e0bc8:	e08cc18c 	add	ip, ip, ip, lsl #3
  3e0bcc:	e1a08282 	lsl	r8, r2, #5
  3e0bd0:	e08bc10c 	add	ip, fp, ip, lsl #2
  3e0bd4:	e0482102 	sub	r2, r8, r2, lsl #2
  3e0bd8:	e59cc008 	ldr	ip, [ip, #8]
  3e0bdc:	e79c2002 	ldr	r2, [ip, r2]
  3e0be0:	e0821281 	add	r1, r2, r1, lsl #5
  3e0be4:	e5918014 	ldr	r8, [r1, #20]
  3e0be8:	e7d52088 	ldrb	r2, [r5, r8, lsl #1]
  3e0bec:	e1a08088 	lsl	r8, r8, #1
  3e0bf0:	e3120020 	tst	r2, #32	; 0x20
  3e0bf4:	1a000006 	bne	3e0c14 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x124>
  3e0bf8:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  3e0bfc:	e58d3014 	str	r3, [sp, #20]
  3e0c00:	ebfffbaf 	bl	3dfac4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID>
  3e0c04:	e3500000 	cmp	r0, #0	; 0x0
  3e0c08:	119530b8 	ldrhne	r3, [r5, r8]
  3e0c0c:	13833020 	orrne	r3, r3, #32	; 0x20
  3e0c10:	118530b8 	strhne	r3, [r5, r8]
  3e0c14:	e796200a 	ldr	r2, [r6, sl]
  3e0c18:	e2844001 	add	r4, r4, #1	; 0x1
  3e0c1c:	e59d3008 	ldr	r3, [sp, #8]
  3e0c20:	e1d220b0 	ldrh	r2, [r2]
  3e0c24:	e1540003 	cmp	r4, r3
  3e0c28:	e19530b8 	ldrh	r3, [r5, r8]
  3e0c2c:	e7cf3312 	bfi	r3, r2, #6, #10
  3e0c30:	e18530b8 	strh	r3, [r5, r8]
  3e0c34:	1affffd5 	bne	3e0b90 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0xa0>
  3e0c38:	e59d200c 	ldr	r2, [sp, #12]
  3e0c3c:	e7963002 	ldr	r3, [r6, r2]
  3e0c40:	e8931004 	ldm	r3, {r2, ip}
  3e0c44:	e062c00c 	rsb	ip, r2, ip
  3e0c48:	e1b0c14c 	asrs	ip, ip, #2
  3e0c4c:	e58dc004 	str	ip, [sp, #4]
  3e0c50:	0a000031 	beq	3e0d1c <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x22c>
  3e0c54:	e59f10e4 	ldr	r1, [pc, #228]	; 3e0d40 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x250>
  3e0c58:	e28d3010 	add	r3, sp, #16	; 0x10
  3e0c5c:	e3a04000 	mov	r4, #0	; 0x0
  3e0c60:	e796700a 	ldr	r7, [r6, sl]
  3e0c64:	e58d3008 	str	r3, [sp, #8]
  3e0c68:	e7965001 	ldr	r5, [r6, r1]
  3e0c6c:	ea000002 	b	3e0c7c <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x18c>
  3e0c70:	e59d100c 	ldr	r1, [sp, #12]
  3e0c74:	e7963001 	ldr	r3, [r6, r1]
  3e0c78:	e5932000 	ldr	r2, [r3]
  3e0c7c:	e1a00104 	lsl	r0, r4, #2
  3e0c80:	e595b00c 	ldr	fp, [r5, #12]
  3e0c84:	e0823000 	add	r3, r2, r0
  3e0c88:	e595102c 	ldr	r1, [r5, #44]
  3e0c8c:	e19280b0 	ldrh	r8, [r2, r0]
  3e0c90:	e2844001 	add	r4, r4, #1	; 0x1
  3e0c94:	e1d390b2 	ldrh	r9, [r3, #2]
  3e0c98:	e5d30002 	ldrb	r0, [r3, #2]
  3e0c9c:	e1a080a8 	lsr	r8, r8, #1
  3e0ca0:	e1d7c0b0 	ldrh	ip, [r7]
  3e0ca4:	e1a091a9 	lsr	r9, r9, #3
  3e0ca8:	e2000007 	and	r0, r0, #7	; 0x7
  3e0cac:	e0899189 	add	r9, r9, r9, lsl #3
  3e0cb0:	e1a0a280 	lsl	sl, r0, #5
  3e0cb4:	e08b9109 	add	r9, fp, r9, lsl #2
  3e0cb8:	e04a0100 	sub	r0, sl, r0, lsl #2
  3e0cbc:	e599a008 	ldr	sl, [r9, #8]
  3e0cc0:	e79a0000 	ldr	r0, [sl, r0]
  3e0cc4:	e0808288 	add	r8, r0, r8, lsl #5
  3e0cc8:	e5988014 	ldr	r8, [r8, #20]
  3e0ccc:	e1a0a088 	lsl	sl, r8, #1
  3e0cd0:	e19100ba 	ldrh	r0, [r1, sl]
  3e0cd4:	e15c0320 	cmp	ip, r0, lsr #6
  3e0cd8:	0a00000c 	beq	3e0d10 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x220>
  3e0cdc:	e7d18088 	ldrb	r8, [r1, r8, lsl #1]
  3e0ce0:	e1a0c000 	mov	ip, r0
  3e0ce4:	e7c5c29f 	bfc	ip, #5, #1
  3e0ce8:	e59d0008 	ldr	r0, [sp, #8]
  3e0cec:	e3180020 	tst	r8, #32	; 0x20
  3e0cf0:	0a000006 	beq	3e0d10 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x220>
  3e0cf4:	e181c0ba 	strh	ip, [r1, sl]
  3e0cf8:	e5933000 	ldr	r3, [r3]
  3e0cfc:	e58d3010 	str	r3, [sp, #16]
  3e0d00:	ebfffe58 	bl	3e0668 <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID>
  3e0d04:	e59d100c 	ldr	r1, [sp, #12]
  3e0d08:	e7963001 	ldr	r3, [r6, r1]
  3e0d0c:	e5932000 	ldr	r2, [r3]
  3e0d10:	e59d3004 	ldr	r3, [sp, #4]
  3e0d14:	e1540003 	cmp	r4, r3
  3e0d18:	1affffd4 	bne	3e0c70 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv+0x180>
  3e0d1c:	e59d100c 	ldr	r1, [sp, #12]
  3e0d20:	e7963001 	ldr	r3, [r6, r1]
  3e0d24:	e5832004 	str	r2, [r3, #4]
  3e0d28:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3e0d2c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e0d30:	00aa49a4 	.word	0x00aa49a4
  3e0d34:	000037ec 	.word	0x000037ec
  3e0d38:	00003fb8 	.word	0x00003fb8
  3e0d3c:	00002c1c 	.word	0x00002c1c
  3e0d40:	00004680 	.word	0x00004680
