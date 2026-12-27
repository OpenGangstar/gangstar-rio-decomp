/* _ZN10DataStream5WriteEPKvi
 * DataStream::Write(void const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30494
 * Address: 0x005352e8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30494
 * Status: analysis listing
 */

005352e8 <_ZN10DataStream5WriteEPKvi>:
  5352e8:	e92d4010 	push	{r4, lr}
  5352ec:	e5903008 	ldr	r3, [r0, #8]
  5352f0:	e1a00003 	mov	r0, r3
  5352f4:	e5933000 	ldr	r3, [r3]
  5352f8:	e1a0e00f 	mov	lr, pc
  5352fc:	e593f010 	ldr	pc, [r3, #16]
  535300:	e8bd8010 	pop	{r4, pc}
