/* _ZNK11TriangleUID20getHeightmapPositionEi
 * TriangleUID::getHeightmapPosition(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4295
 * Address: 0x0039ff14  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TriangleUID
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4295
 * Status: analysis listing
 */

0039ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>:
  39ff14:	e92d00f0 	push	{r4, r5, r6, r7}
  39ff18:	e1d140b2 	ldrh	r4, [r1, #2]
  39ff1c:	e59f5090 	ldr	r5, [pc, #144]	; 39ffb4 <_ZNK11TriangleUID20getHeightmapPositionEi+0xa0>
  39ff20:	e1a02082 	lsl	r2, r2, #1
  39ff24:	e5d1c002 	ldrb	ip, [r1, #2]
  39ff28:	e79f5005 	ldr	r5, [pc, r5]
  39ff2c:	e1a041a4 	lsr	r4, r4, #3
  39ff30:	e20cc007 	and	ip, ip, #7	; 0x7
  39ff34:	e595700c 	ldr	r7, [r5, #12]
  39ff38:	e0844184 	add	r4, r4, r4, lsl #3
  39ff3c:	e1d150b0 	ldrh	r5, [r1]
  39ff40:	e1a0628c 	lsl	r6, ip, #5
  39ff44:	e0871104 	add	r1, r7, r4, lsl #2
  39ff48:	e046410c 	sub	r4, r6, ip, lsl #2
  39ff4c:	e1a0c0a5 	lsr	ip, r5, #1
  39ff50:	e5915008 	ldr	r5, [r1, #8]
  39ff54:	e082228c 	add	r2, r2, ip, lsl #5
  39ff58:	e591c014 	ldr	ip, [r1, #20]
  39ff5c:	e7951004 	ldr	r1, [r5, r4]
  39ff60:	e0812002 	add	r2, r1, r2
  39ff64:	e1d210bc 	ldrh	r1, [r2, #12]
  39ff68:	e0811081 	add	r1, r1, r1, lsl #1
  39ff6c:	e1a01081 	lsl	r1, r1, #1
  39ff70:	e08c2001 	add	r2, ip, r1
  39ff74:	e19cc0f1 	ldrsh	ip, [ip, r1]
  39ff78:	e1d210f2 	ldrsh	r1, [r2, #2]
  39ff7c:	e1d220f4 	ldrsh	r2, [r2, #4]
  39ff80:	ee062a90 	fmsr	s13, r2
  39ff84:	e1a0c10c 	lsl	ip, ip, #2
  39ff88:	eef86ae6 	fsitos	s13, s13
  39ff8c:	ee07ca90 	fmsr	s15, ip
  39ff90:	e1a01101 	lsl	r1, r1, #2
  39ff94:	ee071a10 	fmsr	s14, r1
  39ff98:	eef87ae7 	fsitos	s15, s15
  39ff9c:	edc06a02 	fsts	s13, [r0, #8]
  39ffa0:	eeb87ac7 	fsitos	s14, s14
  39ffa4:	edc07a00 	fsts	s15, [r0]
  39ffa8:	ed807a01 	fsts	s14, [r0, #4]
  39ffac:	e8bd00f0 	pop	{r4, r5, r6, r7}
  39ffb0:	e12fff1e 	bx	lr
  39ffb4:	00ae9bfc 	.word	0x00ae9bfc
