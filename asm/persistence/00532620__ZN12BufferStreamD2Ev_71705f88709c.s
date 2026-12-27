/* _ZN12BufferStreamD2Ev
 * BufferStream::~BufferStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9060
 * Address: 0x00532620  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 9060
 * Status: analysis listing
 */

00532620 <_ZN12BufferStreamD2Ev>:
  532620:	e59f3024 	ldr	r3, [pc, #36]	; 53264c <_ZN12BufferStreamD2Ev+0x2c>
  532624:	e59f2024 	ldr	r2, [pc, #36]	; 532650 <_ZN12BufferStreamD2Ev+0x30>
  532628:	e08f3003 	add	r3, pc, r3
  53262c:	e92d4010 	push	{r4, lr}
  532630:	e7932002 	ldr	r2, [r3, r2]
  532634:	e1a04000 	mov	r4, r0
  532638:	e2822008 	add	r2, r2, #8	; 0x8
  53263c:	e5802000 	str	r2, [r0]
  532640:	eb00003d 	bl	53273c <_ZN12BufferStream5CloseEv>
  532644:	e1a00004 	mov	r0, r4
  532648:	e8bd8010 	pop	{r4, pc}
  53264c:	00952e7c 	.word	0x00952e7c
  532650:	00001858 	.word	0x00001858
