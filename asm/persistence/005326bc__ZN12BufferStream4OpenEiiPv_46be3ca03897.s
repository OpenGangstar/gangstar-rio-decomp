/* _ZN12BufferStream4OpenEiiPv
 * BufferStream::Open(int, int, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23700
 * Address: 0x005326bc  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 23700
 * Status: analysis listing
 */

005326bc <_ZN12BufferStream4OpenEiiPv>:
  5326bc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5326c0:	e1a05003 	mov	r5, r3
  5326c4:	e5903000 	ldr	r3, [r0]
  5326c8:	e1a04000 	mov	r4, r0
  5326cc:	e1a07001 	mov	r7, r1
  5326d0:	e1a06002 	mov	r6, r2
  5326d4:	e1a0e00f 	mov	lr, pc
  5326d8:	e593f008 	ldr	pc, [r3, #8]
  5326dc:	e3550000 	cmp	r5, #0	; 0x0
  5326e0:	e3a03000 	mov	r3, #0	; 0x0
  5326e4:	e5847408 	str	r7, [r4, #1032]
  5326e8:	e5843418 	str	r3, [r4, #1048]
  5326ec:	e5843410 	str	r3, [r4, #1040]
  5326f0:	0a000006 	beq	532710 <_ZN12BufferStream4OpenEiiPv+0x54>
  5326f4:	e584540c 	str	r5, [r4, #1036]
  5326f8:	e5846410 	str	r6, [r4, #1040]
  5326fc:	e5c4341c 	strb	r3, [r4, #1052]
  532700:	e5846414 	str	r6, [r4, #1044]
  532704:	e3a03001 	mov	r3, #1	; 0x1
  532708:	e5c43004 	strb	r3, [r4, #4]
  53270c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  532710:	e3a03001 	mov	r3, #1	; 0x1
  532714:	e1a00004 	mov	r0, r4
  532718:	e5c4341c 	strb	r3, [r4, #1052]
  53271c:	e1a01006 	mov	r1, r6
  532720:	e2843005 	add	r3, r4, #5	; 0x5
  532724:	e584340c 	str	r3, [r4, #1036]
  532728:	e3a03b01 	mov	r3, #1024	; 0x400
  53272c:	e5843414 	str	r3, [r4, #1044]
  532730:	ebfffefe 	bl	532330 <_ZN12BufferStream13ReserveBufferEi>
  532734:	e5846410 	str	r6, [r4, #1040]
  532738:	eafffff1 	b	532704 <_ZN12BufferStream4OpenEiiPv+0x48>
