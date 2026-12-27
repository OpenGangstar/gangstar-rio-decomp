/* _ZN12BufferStreamC1EiiPvb
 * BufferStream::BufferStream(int, int, void*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25641
 * Address: 0x005324cc  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 25641
 * Status: analysis listing
 */

005324cc <_ZN12BufferStreamC1EiiPvb>:
  5324cc:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5324d0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5324d4:	e59f5064 	ldr	r5, [pc, #100]	; 532540 <_ZN12BufferStreamC1EiiPvb+0x74>
  5324d8:	e1a04000 	mov	r4, r0
  5324dc:	e1a0a001 	mov	sl, r1
  5324e0:	e1a08002 	mov	r8, r2
  5324e4:	e1a07003 	mov	r7, r3
  5324e8:	e5dd6028 	ldrb	r6, [sp, #40]
  5324ec:	eb000f9e 	bl	53636c <_ZN6StreamC2Ev>
  5324f0:	e59f004c 	ldr	r0, [pc, #76]	; 532544 <_ZN12BufferStreamC1EiiPvb+0x78>
  5324f4:	e08f5005 	add	r5, pc, r5
  5324f8:	e3a0c000 	mov	ip, #0	; 0x0
  5324fc:	e3a0e001 	mov	lr, #1	; 0x1
  532500:	e584c418 	str	ip, [r4, #1048]
  532504:	e7950000 	ldr	r0, [r5, r0]
  532508:	e1a0100a 	mov	r1, sl
  53250c:	e5c4e41c 	strb	lr, [r4, #1052]
  532510:	e1a02008 	mov	r2, r8
  532514:	e584c40c 	str	ip, [r4, #1036]
  532518:	e1a03007 	mov	r3, r7
  53251c:	e584c414 	str	ip, [r4, #1044]
  532520:	e2800008 	add	r0, r0, #8	; 0x8
  532524:	e5840000 	str	r0, [r4]
  532528:	e1a00004 	mov	r0, r4
  53252c:	e58d6000 	str	r6, [sp]
  532530:	eb00005b 	bl	5326a4 <_ZN12BufferStream4OpenEiiPvb>
  532534:	e1a00004 	mov	r0, r4
  532538:	e28dd00c 	add	sp, sp, #12	; 0xc
  53253c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  532540:	00952fb0 	.word	0x00952fb0
  532544:	00001858 	.word	0x00001858
