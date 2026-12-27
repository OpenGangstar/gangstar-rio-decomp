/* _ZN6Camera4zoomEf
 * Camera::zoom(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16640
 * Address: 0x0050126c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 16640
 * Status: analysis listing
 */

0050126c <_ZN6Camera4zoomEf>:
  50126c:	e5d02028 	ldrb	r2, [r0, #40]
  501270:	ee071a90 	fmsr	s15, r1
  501274:	e59f3060 	ldr	r3, [pc, #96]	; 5012dc <_ZN6Camera4zoomEf+0x70>
  501278:	e3520000 	cmp	r2, #0	; 0x0
  50127c:	e59f205c 	ldr	r2, [pc, #92]	; 5012e0 <_ZN6Camera4zoomEf+0x74>
  501280:	e08f3003 	add	r3, pc, r3
  501284:	07931002 	ldreq	r1, [r3, r2]
  501288:	0d917a00 	fldseq	s14, [r1]
  50128c:	17932002 	ldrne	r2, [r3, r2]
  501290:	0d807a09 	fstseq	s14, [r0, #36]
  501294:	01a02001 	moveq	r2, r1
  501298:	eeb77a00 	fconsts	s14, #112
  50129c:	edd26a00 	flds	s13, [r2]
  5012a0:	ee767ae7 	fsubs	s15, s13, s15
  5012a4:	eef47ac7 	fcmpes	s15, s14
  5012a8:	edc27a00 	fsts	s15, [r2]
  5012ac:	eef1fa10 	fmstat
  5012b0:	9ef07a47 	fcpysls	s15, s14
  5012b4:	9d827a00 	fstsls	s14, [r2]
  5012b8:	e59f2024 	ldr	r2, [pc, #36]	; 5012e4 <_ZN6Camera4zoomEf+0x78>
  5012bc:	eec77aa6 	fdivs	s15, s15, s13
  5012c0:	e7933002 	ldr	r3, [r3, r2]
  5012c4:	ed937a00 	flds	s14, [r3]
  5012c8:	ee677a27 	fmuls	s15, s14, s15
  5012cc:	edc37a00 	fsts	s15, [r3]
  5012d0:	e3a03001 	mov	r3, #1	; 0x1
  5012d4:	e5c03028 	strb	r3, [r0, #40]
  5012d8:	e12fff1e 	bx	lr
  5012dc:	00984224 	.word	0x00984224
  5012e0:	00000bb0 	.word	0x00000bb0
  5012e4:	00002b4c 	.word	0x00002b4c
