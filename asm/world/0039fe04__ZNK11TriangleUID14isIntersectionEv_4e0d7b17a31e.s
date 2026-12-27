/* _ZNK11TriangleUID14isIntersectionEv
 * TriangleUID::isIntersection() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25640
 * Address: 0x0039fe04  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TriangleUID
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25640
 * Status: analysis listing
 */

0039fe04 <_ZNK11TriangleUID14isIntersectionEv>:
  39fe04:	e5903000 	ldr	r3, [r0]
  39fe08:	e3730001 	cmn	r3, #1	; 0x1
  39fe0c:	0a000013 	beq	39fe60 <_ZNK11TriangleUID14isIntersectionEv+0x5c>
  39fe10:	e1d020b2 	ldrh	r2, [r0, #2]
  39fe14:	e59f104c 	ldr	r1, [pc, #76]	; 39fe68 <_ZNK11TriangleUID14isIntersectionEv+0x64>
  39fe18:	e5d03002 	ldrb	r3, [r0, #2]
  39fe1c:	e1a021a2 	lsr	r2, r2, #3
  39fe20:	e79f1001 	ldr	r1, [pc, r1]
  39fe24:	e2033007 	and	r3, r3, #7	; 0x7
  39fe28:	e0822182 	add	r2, r2, r2, lsl #3
  39fe2c:	e591100c 	ldr	r1, [r1, #12]
  39fe30:	e1a00283 	lsl	r0, r3, #5
  39fe34:	e081c102 	add	ip, r1, r2, lsl #2
  39fe38:	e0400103 	sub	r0, r0, r3, lsl #2
  39fe3c:	e59cc008 	ldr	ip, [ip, #8]
  39fe40:	e08c0000 	add	r0, ip, r0
  39fe44:	e5d00018 	ldrb	r0, [r0, #24]
  39fe48:	e3500000 	cmp	r0, #0	; 0x0
  39fe4c:	0a000003 	beq	39fe60 <_ZNK11TriangleUID14isIntersectionEv+0x5c>
  39fe50:	e7d10102 	ldrb	r0, [r1, r2, lsl #2]
  39fe54:	e0530000 	subs	r0, r3, r0
  39fe58:	13a00001 	movne	r0, #1	; 0x1
  39fe5c:	e12fff1e 	bx	lr
  39fe60:	e3a00000 	mov	r0, #0	; 0x0
  39fe64:	e12fff1e 	bx	lr
  39fe68:	00ae9d04 	.word	0x00ae9d04
