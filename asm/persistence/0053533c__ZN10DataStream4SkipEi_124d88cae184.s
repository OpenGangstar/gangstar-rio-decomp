/* _ZN10DataStream4SkipEi
 * DataStream::Skip(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6126
 * Address: 0x0053533c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6126
 * Status: analysis listing
 */

0053533c <_ZN10DataStream4SkipEi>:
  53533c:	e92d4010 	push	{r4, lr}
  535340:	e5903000 	ldr	r3, [r0]
  535344:	e3a02001 	mov	r2, #1	; 0x1
  535348:	e1a0e00f 	mov	lr, pc
  53534c:	e593f014 	ldr	pc, [r3, #20]
  535350:	e8bd8010 	pop	{r4, pc}
