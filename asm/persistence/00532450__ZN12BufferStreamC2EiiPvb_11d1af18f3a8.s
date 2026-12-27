/* _ZN12BufferStreamC2EiiPvb
 * BufferStream::BufferStream(int, int, void*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 786
 * Address: 0x00532450  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 786
 * Status: analysis listing
 */

00532450 <_ZN12BufferStreamC2EiiPvb>:
  532450:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  532454:	e24dd00c 	sub	sp, sp, #12	; 0xc
  532458:	e59f5064 	ldr	r5, [pc, #100]	; 5324c4 <_ZN12BufferStreamC2EiiPvb+0x74>
  53245c:	e1a04000 	mov	r4, r0
  532460:	e1a0a001 	mov	sl, r1
  532464:	e1a08002 	mov	r8, r2
  532468:	e1a07003 	mov	r7, r3
  53246c:	e5dd6028 	ldrb	r6, [sp, #40]
  532470:	eb000fbd 	bl	53636c <_ZN6StreamC2Ev>
  532474:	e59f004c 	ldr	r0, [pc, #76]	; 5324c8 <_ZN12BufferStreamC2EiiPvb+0x78>
  532478:	e08f5005 	add	r5, pc, r5
  53247c:	e3a0c000 	mov	ip, #0	; 0x0
  532480:	e3a0e001 	mov	lr, #1	; 0x1
  532484:	e584c418 	str	ip, [r4, #1048]
  532488:	e7950000 	ldr	r0, [r5, r0]
  53248c:	e1a0100a 	mov	r1, sl
  532490:	e5c4e41c 	strb	lr, [r4, #1052]
  532494:	e1a02008 	mov	r2, r8
  532498:	e584c40c 	str	ip, [r4, #1036]
  53249c:	e1a03007 	mov	r3, r7
  5324a0:	e584c414 	str	ip, [r4, #1044]
  5324a4:	e2800008 	add	r0, r0, #8	; 0x8
  5324a8:	e5840000 	str	r0, [r4]
  5324ac:	e1a00004 	mov	r0, r4
  5324b0:	e58d6000 	str	r6, [sp]
  5324b4:	eb00007a 	bl	5326a4 <_ZN12BufferStream4OpenEiiPvb>
  5324b8:	e1a00004 	mov	r0, r4
  5324bc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5324c0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5324c4:	0095302c 	.word	0x0095302c
  5324c8:	00001858 	.word	0x00001858
