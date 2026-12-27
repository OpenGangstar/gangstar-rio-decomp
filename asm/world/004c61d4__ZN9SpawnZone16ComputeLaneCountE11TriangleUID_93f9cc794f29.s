/* _ZN9SpawnZone16ComputeLaneCountE11TriangleUID
 * SpawnZone::ComputeLaneCount(TriangleUID)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4110
 * Address: 0x004c61d4  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4110
 * Status: analysis listing
 */

004c61d4 <_ZN9SpawnZone16ComputeLaneCountE11TriangleUID>:
  4c61d4:	e5913000 	ldr	r3, [r1]
  4c61d8:	e3730001 	cmn	r3, #1	; 0x1
  4c61dc:	0a000012 	beq	4c622c <_ZN9SpawnZone16ComputeLaneCountE11TriangleUID+0x58>
  4c61e0:	e1d120b2 	ldrh	r2, [r1, #2]
  4c61e4:	e59f0048 	ldr	r0, [pc, #72]	; 4c6234 <_ZN9SpawnZone16ComputeLaneCountE11TriangleUID+0x60>
  4c61e8:	e5d13002 	ldrb	r3, [r1, #2]
  4c61ec:	e79f0000 	ldr	r0, [pc, r0]
  4c61f0:	e1a021a2 	lsr	r2, r2, #3
  4c61f4:	e2033007 	and	r3, r3, #7	; 0x7
  4c61f8:	e1d110b0 	ldrh	r1, [r1]
  4c61fc:	e590c00c 	ldr	ip, [r0, #12]
  4c6200:	e0822182 	add	r2, r2, r2, lsl #3
  4c6204:	e1a00283 	lsl	r0, r3, #5
  4c6208:	e08c2102 	add	r2, ip, r2, lsl #2
  4c620c:	e1a010a1 	lsr	r1, r1, #1
  4c6210:	e0403103 	sub	r3, r0, r3, lsl #2
  4c6214:	e5922008 	ldr	r2, [r2, #8]
  4c6218:	e7922003 	ldr	r2, [r2, r3]
  4c621c:	e0823281 	add	r3, r2, r1, lsl #5
  4c6220:	e5d30012 	ldrb	r0, [r3, #18]
  4c6224:	e1b00320 	lsrs	r0, r0, #6
  4c6228:	112fff1e 	bxne	lr
  4c622c:	e3a00001 	mov	r0, #1	; 0x1
  4c6230:	e12fff1e 	bx	lr
  4c6234:	009c3938 	.word	0x009c3938
