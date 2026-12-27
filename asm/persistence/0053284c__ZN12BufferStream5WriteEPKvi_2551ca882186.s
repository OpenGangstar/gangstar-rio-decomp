/* _ZN12BufferStream5WriteEPKvi
 * BufferStream::Write(void const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11774
 * Address: 0x0053284c  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 11774
 * Status: analysis listing
 */

0053284c <_ZN12BufferStream5WriteEPKvi>:
  53284c:	e92d4070 	push	{r4, r5, r6, lr}
  532850:	e5903418 	ldr	r3, [r0, #1048]
  532854:	e1a05002 	mov	r5, r2
  532858:	e5902410 	ldr	r2, [r0, #1040]
  53285c:	e1a06001 	mov	r6, r1
  532860:	e0851003 	add	r1, r5, r3
  532864:	e1510002 	cmp	r1, r2
  532868:	e1a04000 	mov	r4, r0
  53286c:	da000006 	ble	53288c <_ZN12BufferStream5WriteEPKvi+0x40>
  532870:	e5902414 	ldr	r2, [r0, #1044]
  532874:	e1510002 	cmp	r1, r2
  532878:	da000002 	ble	532888 <_ZN12BufferStream5WriteEPKvi+0x3c>
  53287c:	e5d0241c 	ldrb	r2, [r0, #1052]
  532880:	e3520000 	cmp	r2, #0	; 0x0
  532884:	1a00000a 	bne	5328b4 <_ZN12BufferStream5WriteEPKvi+0x68>
  532888:	e5841410 	str	r1, [r4, #1040]
  53288c:	e594040c 	ldr	r0, [r4, #1036]
  532890:	e1a02005 	mov	r2, r5
  532894:	e1a01006 	mov	r1, r6
  532898:	e0800003 	add	r0, r0, r3
  53289c:	ebf8f9c4 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5328a0:	e5943418 	ldr	r3, [r4, #1048]
  5328a4:	e1a00005 	mov	r0, r5
  5328a8:	e0835005 	add	r5, r3, r5
  5328ac:	e5845418 	str	r5, [r4, #1048]
  5328b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5328b4:	ebfffe9d 	bl	532330 <_ZN12BufferStream13ReserveBufferEi>
  5328b8:	e5943418 	ldr	r3, [r4, #1048]
  5328bc:	e0851003 	add	r1, r5, r3
  5328c0:	eafffff0 	b	532888 <_ZN12BufferStream5WriteEPKvi+0x3c>
