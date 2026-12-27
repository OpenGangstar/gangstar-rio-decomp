/* _Z6GetPos11TriangleUIDRN6glitch4core8vector3dIfEES4_S4_
 * GetPos(TriangleUID, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21517
 * Address: 0x003e2b88  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GetPos
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21517
 * Status: analysis listing
 */

003e2b88 <_Z6GetPos11TriangleUIDRN6glitch4core8vector3dIfEES4_S4_>:
  3e2b88:	e92d0070 	push	{r4, r5, r6}
  3e2b8c:	e1d040b2 	ldrh	r4, [r0, #2]
  3e2b90:	e59f5138 	ldr	r5, [pc, #312]	; 3e2cd0 <_Z6GetPos11TriangleUIDRN6glitch4core8vector3dIfEES4_S4_+0x148>
  3e2b94:	e24dd014 	sub	sp, sp, #20	; 0x14
  3e2b98:	e5d0c002 	ldrb	ip, [r0, #2]
  3e2b9c:	e79f5005 	ldr	r5, [pc, r5]
  3e2ba0:	e1a041a4 	lsr	r4, r4, #3
  3e2ba4:	e20cc007 	and	ip, ip, #7	; 0x7
  3e2ba8:	e58d1004 	str	r1, [sp, #4]
  3e2bac:	e595500c 	ldr	r5, [r5, #12]
  3e2bb0:	e0844184 	add	r4, r4, r4, lsl #3
  3e2bb4:	e1a0628c 	lsl	r6, ip, #5
  3e2bb8:	e58d2008 	str	r2, [sp, #8]
  3e2bbc:	e0854104 	add	r4, r5, r4, lsl #2
  3e2bc0:	e58d300c 	str	r3, [sp, #12]
  3e2bc4:	e1d050b0 	ldrh	r5, [r0]
  3e2bc8:	e046c10c 	sub	ip, r6, ip, lsl #2
  3e2bcc:	e5940008 	ldr	r0, [r4, #8]
  3e2bd0:	e5946014 	ldr	r6, [r4, #20]
  3e2bd4:	e1a050a5 	lsr	r5, r5, #1
  3e2bd8:	e790000c 	ldr	r0, [r0, ip]
  3e2bdc:	e080c285 	add	ip, r0, r5, lsl #5
  3e2be0:	e28c000c 	add	r0, ip, #12	; 0xc
  3e2be4:	e1dc50bc 	ldrh	r5, [ip, #12]
  3e2be8:	e0855085 	add	r5, r5, r5, lsl #1
  3e2bec:	e1a05085 	lsl	r5, r5, #1
  3e2bf0:	e086c005 	add	ip, r6, r5
  3e2bf4:	e19660f5 	ldrsh	r6, [r6, r5]
  3e2bf8:	e1dc50f2 	ldrsh	r5, [ip, #2]
  3e2bfc:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3e2c00:	ee06ca90 	fmsr	s13, ip
  3e2c04:	e1a06106 	lsl	r6, r6, #2
  3e2c08:	eef86ae6 	fsitos	s13, s13
  3e2c0c:	e1a05105 	lsl	r5, r5, #2
  3e2c10:	ee076a90 	fmsr	s15, r6
  3e2c14:	ee075a10 	fmsr	s14, r5
  3e2c18:	eef87ae7 	fsitos	s15, s15
  3e2c1c:	edc16a02 	fsts	s13, [r1, #8]
  3e2c20:	eeb87ac7 	fsitos	s14, s14
  3e2c24:	edc17a00 	fsts	s15, [r1]
  3e2c28:	ed817a01 	fsts	s14, [r1, #4]
  3e2c2c:	e1d0c0b2 	ldrh	ip, [r0, #2]
  3e2c30:	e5945014 	ldr	r5, [r4, #20]
  3e2c34:	e08cc08c 	add	ip, ip, ip, lsl #1
  3e2c38:	e1a0c08c 	lsl	ip, ip, #1
  3e2c3c:	e085100c 	add	r1, r5, ip
  3e2c40:	e19550fc 	ldrsh	r5, [r5, ip]
  3e2c44:	e1d1c0f2 	ldrsh	ip, [r1, #2]
  3e2c48:	e1d110f4 	ldrsh	r1, [r1, #4]
  3e2c4c:	ee061a90 	fmsr	s13, r1
  3e2c50:	e1a05105 	lsl	r5, r5, #2
  3e2c54:	eef86ae6 	fsitos	s13, s13
  3e2c58:	ee075a90 	fmsr	s15, r5
  3e2c5c:	e1a0c10c 	lsl	ip, ip, #2
  3e2c60:	ee07ca10 	fmsr	s14, ip
  3e2c64:	eef87ae7 	fsitos	s15, s15
  3e2c68:	edc26a02 	fsts	s13, [r2, #8]
  3e2c6c:	eeb87ac7 	fsitos	s14, s14
  3e2c70:	edc27a00 	fsts	s15, [r2]
  3e2c74:	ed827a01 	fsts	s14, [r2, #4]
  3e2c78:	e1d010b4 	ldrh	r1, [r0, #4]
  3e2c7c:	e5940014 	ldr	r0, [r4, #20]
  3e2c80:	e0811081 	add	r1, r1, r1, lsl #1
  3e2c84:	e1a01081 	lsl	r1, r1, #1
  3e2c88:	e0802001 	add	r2, r0, r1
  3e2c8c:	e19000f1 	ldrsh	r0, [r0, r1]
  3e2c90:	e1d210f2 	ldrsh	r1, [r2, #2]
  3e2c94:	e1d220f4 	ldrsh	r2, [r2, #4]
  3e2c98:	ee072a90 	fmsr	s15, r2
  3e2c9c:	e1a00100 	lsl	r0, r0, #2
  3e2ca0:	eef87ae7 	fsitos	s15, s15
  3e2ca4:	ee070a10 	fmsr	s14, r0
  3e2ca8:	e1a01101 	lsl	r1, r1, #2
  3e2cac:	ee061a90 	fmsr	s13, r1
  3e2cb0:	eeb87ac7 	fsitos	s14, s14
  3e2cb4:	eef86ae6 	fsitos	s13, s13
  3e2cb8:	edc36a01 	fsts	s13, [r3, #4]
  3e2cbc:	ed837a00 	fsts	s14, [r3]
  3e2cc0:	edc37a02 	fsts	s15, [r3, #8]
  3e2cc4:	e28dd014 	add	sp, sp, #20	; 0x14
  3e2cc8:	e8bd0070 	pop	{r4, r5, r6}
  3e2ccc:	e12fff1e 	bx	lr
  3e2cd0:	00aa6f88 	.word	0x00aa6f88
