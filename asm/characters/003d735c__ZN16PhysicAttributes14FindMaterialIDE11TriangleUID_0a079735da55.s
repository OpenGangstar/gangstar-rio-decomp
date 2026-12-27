/* _ZN16PhysicAttributes14FindMaterialIDE11TriangleUID
 * PhysicAttributes::FindMaterialID(TriangleUID)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26874
 * Address: 0x003d735c  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 26874
 * Status: analysis listing
 */

003d735c <_ZN16PhysicAttributes14FindMaterialIDE11TriangleUID>:
  3d735c:	e5903000 	ldr	r3, [r0]
  3d7360:	e3730001 	cmn	r3, #1	; 0x1
  3d7364:	0a000028 	beq	3d740c <_ZN16PhysicAttributes14FindMaterialIDE11TriangleUID+0xb0>
  3d7368:	e1d020b2 	ldrh	r2, [r0, #2]
  3d736c:	e5d03002 	ldrb	r3, [r0, #2]
  3d7370:	e1a001a2 	lsr	r0, r2, #3
  3d7374:	e59f2098 	ldr	r2, [pc, #152]	; 3d7414 <_ZN16PhysicAttributes14FindMaterialIDE11TriangleUID+0xb8>
  3d7378:	e2033007 	and	r3, r3, #7	; 0x7
  3d737c:	e79f2002 	ldr	r2, [pc, r2]
  3d7380:	e0800180 	add	r0, r0, r0, lsl #3
  3d7384:	e592100c 	ldr	r1, [r2, #12]
  3d7388:	e0812100 	add	r2, r1, r0, lsl #2
  3d738c:	e7d11100 	ldrb	r1, [r1, r0, lsl #2]
  3d7390:	e1510003 	cmp	r1, r3
  3d7394:	03a00000 	moveq	r0, #0	; 0x0
  3d7398:	012fff1e 	bxeq	lr
  3d739c:	e5d21001 	ldrb	r1, [r2, #1]
  3d73a0:	e1510003 	cmp	r1, r3
  3d73a4:	03a00001 	moveq	r0, #1	; 0x1
  3d73a8:	012fff1e 	bxeq	lr
  3d73ac:	e5d21002 	ldrb	r1, [r2, #2]
  3d73b0:	e1510003 	cmp	r1, r3
  3d73b4:	03a00002 	moveq	r0, #2	; 0x2
  3d73b8:	012fff1e 	bxeq	lr
  3d73bc:	e5d21003 	ldrb	r1, [r2, #3]
  3d73c0:	e1510003 	cmp	r1, r3
  3d73c4:	03a00003 	moveq	r0, #3	; 0x3
  3d73c8:	012fff1e 	bxeq	lr
  3d73cc:	e5d21004 	ldrb	r1, [r2, #4]
  3d73d0:	e1510003 	cmp	r1, r3
  3d73d4:	03a00004 	moveq	r0, #4	; 0x4
  3d73d8:	012fff1e 	bxeq	lr
  3d73dc:	e5d21005 	ldrb	r1, [r2, #5]
  3d73e0:	e1510003 	cmp	r1, r3
  3d73e4:	03a00005 	moveq	r0, #5	; 0x5
  3d73e8:	012fff1e 	bxeq	lr
  3d73ec:	e5d21006 	ldrb	r1, [r2, #6]
  3d73f0:	e1510003 	cmp	r1, r3
  3d73f4:	03a00006 	moveq	r0, #6	; 0x6
  3d73f8:	012fff1e 	bxeq	lr
  3d73fc:	e5d22007 	ldrb	r2, [r2, #7]
  3d7400:	e1520003 	cmp	r2, r3
  3d7404:	03a00007 	moveq	r0, #7	; 0x7
  3d7408:	012fff1e 	bxeq	lr
  3d740c:	e3a00008 	mov	r0, #8	; 0x8
  3d7410:	e12fff1e 	bx	lr
  3d7414:	00ab27a8 	.word	0x00ab27a8
