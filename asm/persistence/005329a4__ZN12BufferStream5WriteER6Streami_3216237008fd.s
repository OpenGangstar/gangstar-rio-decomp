/* _ZN12BufferStream5WriteER6Streami
 * BufferStream::Write(Stream&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8126
 * Address: 0x005329a4  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 8126
 * Status: analysis listing
 */

005329a4 <_ZN12BufferStream5WriteER6Streami>:
  5329a4:	e92d4070 	push	{r4, r5, r6, lr}
  5329a8:	e1a06001 	mov	r6, r1
  5329ac:	e5901418 	ldr	r1, [r0, #1048]
  5329b0:	e1a04000 	mov	r4, r0
  5329b4:	e5903410 	ldr	r3, [r0, #1040]
  5329b8:	e1a05002 	mov	r5, r2
  5329bc:	e0821001 	add	r1, r2, r1
  5329c0:	e1510003 	cmp	r1, r3
  5329c4:	da000006 	ble	5329e4 <_ZN12BufferStream5WriteER6Streami+0x40>
  5329c8:	e5903414 	ldr	r3, [r0, #1044]
  5329cc:	e1510003 	cmp	r1, r3
  5329d0:	d5801410 	strle	r1, [r0, #1040]
  5329d4:	da000002 	ble	5329e4 <_ZN12BufferStream5WriteER6Streami+0x40>
  5329d8:	e5d0341c 	ldrb	r3, [r0, #1052]
  5329dc:	e3530000 	cmp	r3, #0	; 0x0
  5329e0:	1a000009 	bne	532a0c <_ZN12BufferStream5WriteER6Streami+0x68>
  5329e4:	e5963000 	ldr	r3, [r6]
  5329e8:	e1a02005 	mov	r2, r5
  5329ec:	e1a00006 	mov	r0, r6
  5329f0:	e594140c 	ldr	r1, [r4, #1036]
  5329f4:	e1a0e00f 	mov	lr, pc
  5329f8:	e593f00c 	ldr	pc, [r3, #12]
  5329fc:	e5943418 	ldr	r3, [r4, #1048]
  532a00:	e0835005 	add	r5, r3, r5
  532a04:	e5845418 	str	r5, [r4, #1048]
  532a08:	e8bd8070 	pop	{r4, r5, r6, pc}
  532a0c:	ebfffe47 	bl	532330 <_ZN12BufferStream13ReserveBufferEi>
  532a10:	eafffff3 	b	5329e4 <_ZN12BufferStream5WriteER6Streami+0x40>
