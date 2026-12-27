/* _ZN12BufferStreamC1Ev
 * BufferStream::BufferStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19456
 * Address: 0x00532400  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 19456
 * Status: analysis listing
 */

00532400 <_ZN12BufferStreamC1Ev>:
  532400:	e92d4070 	push	{r4, r5, r6, lr}
  532404:	e59f503c 	ldr	r5, [pc, #60]	; 532448 <_ZN12BufferStreamC1Ev+0x48>
  532408:	e1a04000 	mov	r4, r0
  53240c:	eb000fd6 	bl	53636c <_ZN6StreamC2Ev>
  532410:	e59f2034 	ldr	r2, [pc, #52]	; 53244c <_ZN12BufferStreamC1Ev+0x4c>
  532414:	e08f5005 	add	r5, pc, r5
  532418:	e3a03000 	mov	r3, #0	; 0x0
  53241c:	e1a00004 	mov	r0, r4
  532420:	e5c4341c 	strb	r3, [r4, #1052]
  532424:	e7952002 	ldr	r2, [r5, r2]
  532428:	e5843408 	str	r3, [r4, #1032]
  53242c:	e2822008 	add	r2, r2, #8	; 0x8
  532430:	e584340c 	str	r3, [r4, #1036]
  532434:	e5842000 	str	r2, [r4]
  532438:	e5843410 	str	r3, [r4, #1040]
  53243c:	e5843414 	str	r3, [r4, #1044]
  532440:	e5843418 	str	r3, [r4, #1048]
  532444:	e8bd8070 	pop	{r4, r5, r6, pc}
  532448:	00953090 	.word	0x00953090
  53244c:	00001858 	.word	0x00001858
