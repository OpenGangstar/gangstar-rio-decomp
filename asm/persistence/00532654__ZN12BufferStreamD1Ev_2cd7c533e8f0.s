/* _ZN12BufferStreamD1Ev
 * BufferStream::~BufferStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2471
 * Address: 0x00532654  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 2471
 * Status: analysis listing
 */

00532654 <_ZN12BufferStreamD1Ev>:
  532654:	e59f3024 	ldr	r3, [pc, #36]	; 532680 <_ZN12BufferStreamD1Ev+0x2c>
  532658:	e59f2024 	ldr	r2, [pc, #36]	; 532684 <_ZN12BufferStreamD1Ev+0x30>
  53265c:	e08f3003 	add	r3, pc, r3
  532660:	e92d4010 	push	{r4, lr}
  532664:	e7932002 	ldr	r2, [r3, r2]
  532668:	e1a04000 	mov	r4, r0
  53266c:	e2822008 	add	r2, r2, #8	; 0x8
  532670:	e5802000 	str	r2, [r0]
  532674:	eb000030 	bl	53273c <_ZN12BufferStream5CloseEv>
  532678:	e1a00004 	mov	r0, r4
  53267c:	e8bd8010 	pop	{r4, pc}
  532680:	00952e48 	.word	0x00952e48
  532684:	00001858 	.word	0x00001858
