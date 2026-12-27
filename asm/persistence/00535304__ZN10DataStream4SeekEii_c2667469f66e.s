/* _ZN10DataStream4SeekEii
 * DataStream::Seek(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20961
 * Address: 0x00535304  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20961
 * Status: analysis listing
 */

00535304 <_ZN10DataStream4SeekEii>:
  535304:	e92d4010 	push	{r4, lr}
  535308:	e5903008 	ldr	r3, [r0, #8]
  53530c:	e1a00003 	mov	r0, r3
  535310:	e5933000 	ldr	r3, [r3]
  535314:	e1a0e00f 	mov	lr, pc
  535318:	e593f014 	ldr	pc, [r3, #20]
  53531c:	e8bd8010 	pop	{r4, pc}
