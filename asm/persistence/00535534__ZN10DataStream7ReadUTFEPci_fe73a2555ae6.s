/* _ZN10DataStream7ReadUTFEPci
 * DataStream::ReadUTF(char*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34012
 * Address: 0x00535534  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34012
 * Status: analysis listing
 */

00535534 <_ZN10DataStream7ReadUTFEPci>:
  535534:	e92d4070 	push	{r4, r5, r6, lr}
  535538:	e1a04001 	mov	r4, r1
  53553c:	e1a06000 	mov	r6, r0
  535540:	ebffff91 	bl	53538c <_ZN10DataStream9ReadShortEv>
  535544:	e1a01004 	mov	r1, r4
  535548:	e5963000 	ldr	r3, [r6]
  53554c:	e6bf5070 	sxth	r5, r0
  535550:	e1a00006 	mov	r0, r6
  535554:	e1a02005 	mov	r2, r5
  535558:	e1a0e00f 	mov	lr, pc
  53555c:	e593f00c 	ldr	pc, [r3, #12]
  535560:	e3a03000 	mov	r3, #0	; 0x0
  535564:	e1a00004 	mov	r0, r4
  535568:	e7c43005 	strb	r3, [r4, r5]
  53556c:	e8bd8070 	pop	{r4, r5, r6, pc}
