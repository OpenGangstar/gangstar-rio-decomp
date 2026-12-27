/* _ZNK10DataStream4TellEv
 * DataStream::Tell() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 457
 * Address: 0x00535320  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 457
 * Status: analysis listing
 */

00535320 <_ZNK10DataStream4TellEv>:
  535320:	e92d4010 	push	{r4, lr}
  535324:	e5903008 	ldr	r3, [r0, #8]
  535328:	e1a00003 	mov	r0, r3
  53532c:	e5933000 	ldr	r3, [r3]
  535330:	e1a0e00f 	mov	lr, pc
  535334:	e593f018 	ldr	pc, [r3, #24]
  535338:	e8bd8010 	pop	{r4, pc}
