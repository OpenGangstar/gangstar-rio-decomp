/* _ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_
 * TriangleUID::getHeightmapPositions(glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32084
 * Address: 0x0039ffb8  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TriangleUID
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32084
 * Status: analysis listing
 */

0039ffb8 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_>:
  39ffb8:	e92d0070 	push	{r4, r5, r6}
  39ffbc:	e1d040b2 	ldrh	r4, [r0, #2]
  39ffc0:	e59f5138 	ldr	r5, [pc, #312]	; 3a0100 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_+0x148>
  39ffc4:	e24dd014 	sub	sp, sp, #20	; 0x14
  39ffc8:	e5d0c002 	ldrb	ip, [r0, #2]
  39ffcc:	e79f5005 	ldr	r5, [pc, r5]
  39ffd0:	e1a041a4 	lsr	r4, r4, #3
  39ffd4:	e20cc007 	and	ip, ip, #7	; 0x7
  39ffd8:	e58d1004 	str	r1, [sp, #4]
  39ffdc:	e595500c 	ldr	r5, [r5, #12]
  39ffe0:	e0844184 	add	r4, r4, r4, lsl #3
  39ffe4:	e1a0628c 	lsl	r6, ip, #5
  39ffe8:	e58d2008 	str	r2, [sp, #8]
  39ffec:	e0854104 	add	r4, r5, r4, lsl #2
  39fff0:	e58d300c 	str	r3, [sp, #12]
  39fff4:	e1d050b0 	ldrh	r5, [r0]
  39fff8:	e046c10c 	sub	ip, r6, ip, lsl #2
  39fffc:	e5940008 	ldr	r0, [r4, #8]
  3a0000:	e5946014 	ldr	r6, [r4, #20]
  3a0004:	e1a050a5 	lsr	r5, r5, #1
  3a0008:	e790000c 	ldr	r0, [r0, ip]
  3a000c:	e080c285 	add	ip, r0, r5, lsl #5
  3a0010:	e28c000c 	add	r0, ip, #12	; 0xc
  3a0014:	e1dc50bc 	ldrh	r5, [ip, #12]
  3a0018:	e0855085 	add	r5, r5, r5, lsl #1
  3a001c:	e1a05085 	lsl	r5, r5, #1
  3a0020:	e086c005 	add	ip, r6, r5
  3a0024:	e19660f5 	ldrsh	r6, [r6, r5]
  3a0028:	e1dc50f2 	ldrsh	r5, [ip, #2]
  3a002c:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3a0030:	ee06ca90 	fmsr	s13, ip
  3a0034:	e1a06106 	lsl	r6, r6, #2
  3a0038:	eef86ae6 	fsitos	s13, s13
  3a003c:	e1a05105 	lsl	r5, r5, #2
  3a0040:	ee076a90 	fmsr	s15, r6
  3a0044:	ee075a10 	fmsr	s14, r5
  3a0048:	eef87ae7 	fsitos	s15, s15
  3a004c:	edc16a02 	fsts	s13, [r1, #8]
  3a0050:	eeb87ac7 	fsitos	s14, s14
  3a0054:	edc17a00 	fsts	s15, [r1]
  3a0058:	ed817a01 	fsts	s14, [r1, #4]
  3a005c:	e1d0c0b2 	ldrh	ip, [r0, #2]
  3a0060:	e5945014 	ldr	r5, [r4, #20]
  3a0064:	e08cc08c 	add	ip, ip, ip, lsl #1
  3a0068:	e1a0c08c 	lsl	ip, ip, #1
  3a006c:	e085100c 	add	r1, r5, ip
  3a0070:	e19550fc 	ldrsh	r5, [r5, ip]
  3a0074:	e1d1c0f2 	ldrsh	ip, [r1, #2]
  3a0078:	e1d110f4 	ldrsh	r1, [r1, #4]
  3a007c:	ee061a90 	fmsr	s13, r1
  3a0080:	e1a05105 	lsl	r5, r5, #2
  3a0084:	eef86ae6 	fsitos	s13, s13
  3a0088:	ee075a90 	fmsr	s15, r5
  3a008c:	e1a0c10c 	lsl	ip, ip, #2
  3a0090:	ee07ca10 	fmsr	s14, ip
  3a0094:	eef87ae7 	fsitos	s15, s15
  3a0098:	edc26a02 	fsts	s13, [r2, #8]
  3a009c:	eeb87ac7 	fsitos	s14, s14
  3a00a0:	edc27a00 	fsts	s15, [r2]
  3a00a4:	ed827a01 	fsts	s14, [r2, #4]
  3a00a8:	e1d010b4 	ldrh	r1, [r0, #4]
  3a00ac:	e5940014 	ldr	r0, [r4, #20]
  3a00b0:	e0811081 	add	r1, r1, r1, lsl #1
  3a00b4:	e1a01081 	lsl	r1, r1, #1
  3a00b8:	e0802001 	add	r2, r0, r1
  3a00bc:	e19000f1 	ldrsh	r0, [r0, r1]
  3a00c0:	e1d210f2 	ldrsh	r1, [r2, #2]
  3a00c4:	e1d220f4 	ldrsh	r2, [r2, #4]
  3a00c8:	ee072a90 	fmsr	s15, r2
  3a00cc:	e1a00100 	lsl	r0, r0, #2
  3a00d0:	eef87ae7 	fsitos	s15, s15
  3a00d4:	ee070a10 	fmsr	s14, r0
  3a00d8:	e1a01101 	lsl	r1, r1, #2
  3a00dc:	ee061a90 	fmsr	s13, r1
  3a00e0:	eeb87ac7 	fsitos	s14, s14
  3a00e4:	eef86ae6 	fsitos	s13, s13
  3a00e8:	edc36a01 	fsts	s13, [r3, #4]
  3a00ec:	ed837a00 	fsts	s14, [r3]
  3a00f0:	edc37a02 	fsts	s15, [r3, #8]
  3a00f4:	e28dd014 	add	sp, sp, #20	; 0x14
  3a00f8:	e8bd0070 	pop	{r4, r5, r6}
  3a00fc:	e12fff1e 	bx	lr
  3a0100:	00ae9b58 	.word	0x00ae9b58
