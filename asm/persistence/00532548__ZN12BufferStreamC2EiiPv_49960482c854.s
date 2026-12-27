/* _ZN12BufferStreamC2EiiPv
 * BufferStream::BufferStream(int, int, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28972
 * Address: 0x00532548  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 28972
 * Status: analysis listing
 */

00532548 <_ZN12BufferStreamC2EiiPv>:
  532548:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  53254c:	e59f5058 	ldr	r5, [pc, #88]	; 5325ac <_ZN12BufferStreamC2EiiPv+0x64>
  532550:	e1a04000 	mov	r4, r0
  532554:	e1a08001 	mov	r8, r1
  532558:	e1a07002 	mov	r7, r2
  53255c:	e1a06003 	mov	r6, r3
  532560:	eb000f81 	bl	53636c <_ZN6StreamC2Ev>
  532564:	e59fe044 	ldr	lr, [pc, #68]	; 5325b0 <_ZN12BufferStreamC2EiiPv+0x68>
  532568:	e08f5005 	add	r5, pc, r5
  53256c:	e3a0c000 	mov	ip, #0	; 0x0
  532570:	e1a03006 	mov	r3, r6
  532574:	e1a00004 	mov	r0, r4
  532578:	e795e00e 	ldr	lr, [r5, lr]
  53257c:	e1a01008 	mov	r1, r8
  532580:	e1a02007 	mov	r2, r7
  532584:	e584c418 	str	ip, [r4, #1048]
  532588:	e28ee008 	add	lr, lr, #8	; 0x8
  53258c:	e3a06001 	mov	r6, #1	; 0x1
  532590:	e584e000 	str	lr, [r4]
  532594:	e5c4641c 	strb	r6, [r4, #1052]
  532598:	e584c40c 	str	ip, [r4, #1036]
  53259c:	e584c414 	str	ip, [r4, #1044]
  5325a0:	eb000045 	bl	5326bc <_ZN12BufferStream4OpenEiiPv>
  5325a4:	e1a00004 	mov	r0, r4
  5325a8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5325ac:	00952f3c 	.word	0x00952f3c
  5325b0:	00001858 	.word	0x00001858
