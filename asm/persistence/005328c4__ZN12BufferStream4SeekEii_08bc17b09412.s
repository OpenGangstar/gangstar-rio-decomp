/* _ZN12BufferStream4SeekEii
 * BufferStream::Seek(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20632
 * Address: 0x005328c4  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 20632
 * Status: analysis listing
 */

005328c4 <_ZN12BufferStream4SeekEii>:
  5328c4:	e3520000 	cmp	r2, #0	; 0x0
  5328c8:	e92d4010 	push	{r4, lr}
  5328cc:	e1a04000 	mov	r4, r0
  5328d0:	e5903418 	ldr	r3, [r0, #1048]
  5328d4:	01a03001 	moveq	r3, r1
  5328d8:	0a000003 	beq	5328ec <_ZN12BufferStream4SeekEii+0x28>
  5328dc:	e3520001 	cmp	r2, #1	; 0x1
  5328e0:	0a000019 	beq	53294c <_ZN12BufferStream4SeekEii+0x88>
  5328e4:	e3520002 	cmp	r2, #2	; 0x2
  5328e8:	0a000016 	beq	532948 <_ZN12BufferStream4SeekEii+0x84>
  5328ec:	e3530000 	cmp	r3, #0	; 0x0
  5328f0:	b3a03000 	movlt	r3, #0	; 0x0
  5328f4:	b5843418 	strlt	r3, [r4, #1048]
  5328f8:	b8bd8010 	poplt	{r4, pc}
  5328fc:	e5942410 	ldr	r2, [r4, #1040]
  532900:	e1530002 	cmp	r3, r2
  532904:	d5843418 	strle	r3, [r4, #1048]
  532908:	d8bd8010 	pople	{r4, pc}
  53290c:	e5d4141c 	ldrb	r1, [r4, #1052]
  532910:	e3510000 	cmp	r1, #0	; 0x0
  532914:	08bd8010 	popeq	{r4, pc}
  532918:	e5941408 	ldr	r1, [r4, #1032]
  53291c:	e3110002 	tst	r1, #2	; 0x2
  532920:	08bd8010 	popeq	{r4, pc}
  532924:	e5941414 	ldr	r1, [r4, #1044]
  532928:	e1530001 	cmp	r3, r1
  53292c:	da000003 	ble	532940 <_ZN12BufferStream4SeekEii+0x7c>
  532930:	e1a01003 	mov	r1, r3
  532934:	e1a00004 	mov	r0, r4
  532938:	ebfffe7c 	bl	532330 <_ZN12BufferStream13ReserveBufferEi>
  53293c:	e5942410 	ldr	r2, [r4, #1040]
  532940:	e5842418 	str	r2, [r4, #1048]
  532944:	e8bd8010 	pop	{r4, pc}
  532948:	e5903410 	ldr	r3, [r0, #1040]
  53294c:	e0813003 	add	r3, r1, r3
  532950:	e3530000 	cmp	r3, #0	; 0x0
  532954:	b3a03000 	movlt	r3, #0	; 0x0
  532958:	b5843418 	strlt	r3, [r4, #1048]
  53295c:	aaffffe6 	bge	5328fc <_ZN12BufferStream4SeekEii+0x38>
  532960:	e8bd8010 	pop	{r4, pc}
