/* _ZN12BufferStream13ReserveBufferEi
 * BufferStream::ReserveBuffer(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30049
 * Address: 0x00532330  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 30049
 * Status: analysis listing
 */

00532330 <_ZN12BufferStream13ReserveBufferEi>:
  532330:	e92d4070 	push	{r4, r5, r6, lr}
  532334:	e5903414 	ldr	r3, [r0, #1044]
  532338:	e1a04000 	mov	r4, r0
  53233c:	e1530001 	cmp	r3, r1
  532340:	a8bd8070 	popge	{r4, r5, r6, pc}
  532344:	e1a05081 	lsl	r5, r1, #1
  532348:	e59f105c 	ldr	r1, [pc, #92]	; 5323ac <_ZN12BufferStream13ReserveBufferEi+0x7c>
  53234c:	e3550b01 	cmp	r5, #1024	; 0x400
  532350:	e3a020e2 	mov	r2, #226	; 0xe2
  532354:	b3a00b01 	movlt	r0, #1024	; 0x400
  532358:	a1a00005 	movge	r0, r5
  53235c:	e3a03002 	mov	r3, #2	; 0x2
  532360:	e08f1001 	add	r1, pc, r1
  532364:	b1a05000 	movlt	r5, r0
  532368:	ebf967cf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53236c:	e5942410 	ldr	r2, [r4, #1040]
  532370:	e3520000 	cmp	r2, #0	; 0x0
  532374:	e1a06000 	mov	r6, r0
  532378:	da000001 	ble	532384 <_ZN12BufferStream13ReserveBufferEi+0x54>
  53237c:	e594140c 	ldr	r1, [r4, #1036]
  532380:	ebf8fb0b 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  532384:	e594040c 	ldr	r0, [r4, #1036]
  532388:	e2843005 	add	r3, r4, #5	; 0x5
  53238c:	e1500003 	cmp	r0, r3
  532390:	0a000002 	beq	5323a0 <_ZN12BufferStream13ReserveBufferEi+0x70>
  532394:	e3500000 	cmp	r0, #0	; 0x0
  532398:	0a000000 	beq	5323a0 <_ZN12BufferStream13ReserveBufferEi+0x70>
  53239c:	ebf968b2 	bl	38c66c <_ZdaPv>
  5323a0:	e5845414 	str	r5, [r4, #1044]
  5323a4:	e584640c 	str	r6, [r4, #1036]
  5323a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5323ac:	00813ea8 	.word	0x00813ea8
