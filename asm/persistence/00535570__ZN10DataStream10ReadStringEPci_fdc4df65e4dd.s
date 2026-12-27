/* _ZN10DataStream10ReadStringEPci
 * DataStream::ReadString(char*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24169
 * Address: 0x00535570  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24169
 * Status: analysis listing
 */

00535570 <_ZN10DataStream10ReadStringEPci>:
  535570:	e92d4070 	push	{r4, r5, r6, lr}
  535574:	e1a04001 	mov	r4, r1
  535578:	e1a06000 	mov	r6, r0
  53557c:	ebffff99 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  535580:	e1a01004 	mov	r1, r4
  535584:	e5963000 	ldr	r3, [r6]
  535588:	e1a05000 	mov	r5, r0
  53558c:	e1a00006 	mov	r0, r6
  535590:	e1a02005 	mov	r2, r5
  535594:	e1a0e00f 	mov	lr, pc
  535598:	e593f00c 	ldr	pc, [r3, #12]
  53559c:	e3a03000 	mov	r3, #0	; 0x0
  5355a0:	e1a00004 	mov	r0, r4
  5355a4:	e7c43005 	strb	r3, [r4, r5]
  5355a8:	e8bd8070 	pop	{r4, r5, r6, pc}
