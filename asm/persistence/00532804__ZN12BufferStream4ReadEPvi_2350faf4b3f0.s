/* _ZN12BufferStream4ReadEPvi
 * BufferStream::Read(void*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9440
 * Address: 0x00532804  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 9440
 * Status: analysis listing
 */

00532804 <_ZN12BufferStream4ReadEPvi>:
  532804:	e92d4070 	push	{r4, r5, r6, lr}
  532808:	e5903418 	ldr	r3, [r0, #1048]
  53280c:	e1a05002 	mov	r5, r2
  532810:	e1a04000 	mov	r4, r0
  532814:	e5902410 	ldr	r2, [r0, #1040]
  532818:	e0850003 	add	r0, r5, r3
  53281c:	e594c40c 	ldr	ip, [r4, #1036]
  532820:	e1500002 	cmp	r0, r2
  532824:	e1a00001 	mov	r0, r1
  532828:	c0635002 	rsbgt	r5, r3, r2
  53282c:	e08c1003 	add	r1, ip, r3
  532830:	e1a02005 	mov	r2, r5
  532834:	ebf8f9de 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  532838:	e5943418 	ldr	r3, [r4, #1048]
  53283c:	e1a00005 	mov	r0, r5
  532840:	e0835005 	add	r5, r3, r5
  532844:	e5845418 	str	r5, [r4, #1048]
  532848:	e8bd8070 	pop	{r4, r5, r6, pc}
