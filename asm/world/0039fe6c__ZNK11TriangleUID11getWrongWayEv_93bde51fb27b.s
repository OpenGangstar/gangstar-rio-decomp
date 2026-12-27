/* _ZNK11TriangleUID11getWrongWayEv
 * TriangleUID::getWrongWay() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6411
 * Address: 0x0039fe6c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TriangleUID
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6411
 * Status: analysis listing
 */

0039fe6c <_ZNK11TriangleUID11getWrongWayEv>:
  39fe6c:	e1d020b2 	ldrh	r2, [r0, #2]
  39fe70:	e59f103c 	ldr	r1, [pc, #60]	; 39feb4 <_ZNK11TriangleUID11getWrongWayEv+0x48>
  39fe74:	e5d03002 	ldrb	r3, [r0, #2]
  39fe78:	e79f1001 	ldr	r1, [pc, r1]
  39fe7c:	e1a021a2 	lsr	r2, r2, #3
  39fe80:	e2033007 	and	r3, r3, #7	; 0x7
  39fe84:	e1d000b0 	ldrh	r0, [r0]
  39fe88:	e591c00c 	ldr	ip, [r1, #12]
  39fe8c:	e0822182 	add	r2, r2, r2, lsl #3
  39fe90:	e1a01283 	lsl	r1, r3, #5
  39fe94:	e08c2102 	add	r2, ip, r2, lsl #2
  39fe98:	e1a000a0 	lsr	r0, r0, #1
  39fe9c:	e0413103 	sub	r3, r1, r3, lsl #2
  39fea0:	e5922008 	ldr	r2, [r2, #8]
  39fea4:	e7923003 	ldr	r3, [r2, r3]
  39fea8:	e0830280 	add	r0, r3, r0, lsl #5
  39feac:	e2800012 	add	r0, r0, #18	; 0x12
  39feb0:	e12fff1e 	bx	lr
  39feb4:	00ae9cac 	.word	0x00ae9cac
