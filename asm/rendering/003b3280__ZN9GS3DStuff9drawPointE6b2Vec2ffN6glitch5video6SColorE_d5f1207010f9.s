/* _ZN9GS3DStuff9drawPointE6b2Vec2ffN6glitch5video6SColorE
 * GS3DStuff::drawPoint(b2Vec2, float, float, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18522
 * Address: 0x003b3280  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 18522
 * Status: analysis listing
 */

003b3280 <_ZN9GS3DStuff9drawPointE6b2Vec2ffN6glitch5video6SColorE>:
  3b3280:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  3b3284:	eddf7a11 	flds	s15, [pc, #68]
  3b3288:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3b328c:	ed9f7a10 	flds	s14, [pc, #64]
  3b3290:	e1a0c00d 	mov	ip, sp
  3b3294:	ed8d7a05 	fsts	s14, [sp, #20]
  3b3298:	e88c0003 	stm	ip, {r0, r1}
  3b329c:	ed9d7a00 	flds	s14, [sp]
  3b32a0:	eddd6a01 	flds	s13, [sp, #4]
  3b32a4:	ee277a27 	fmuls	s14, s14, s15
  3b32a8:	e1a01002 	mov	r1, r2
  3b32ac:	e28d000c 	add	r0, sp, #12	; 0xc
  3b32b0:	e1a02003 	mov	r2, r3
  3b32b4:	e59d3020 	ldr	r3, [sp, #32]
  3b32b8:	ee667aa7 	fmuls	s15, s13, s15
  3b32bc:	ed8d7a03 	fsts	s14, [sp, #12]
  3b32c0:	edcd7a04 	fsts	s15, [sp, #16]
  3b32c4:	eb000033 	bl	3b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  3b32c8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3b32cc:	e8bd8000 	pop	{pc}
  3b32d0:	42c80000 	.word	0x42c80000
  3b32d4:	00000000 	.word	0x00000000
