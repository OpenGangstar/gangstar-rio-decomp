/* _ZN10DataStream4ReadEPvi
 * DataStream::Read(void*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31052
 * Address: 0x005352cc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31052
 * Status: analysis listing
 */

005352cc <_ZN10DataStream4ReadEPvi>:
  5352cc:	e92d4010 	push	{r4, lr}
  5352d0:	e5903008 	ldr	r3, [r0, #8]
  5352d4:	e1a00003 	mov	r0, r3
  5352d8:	e5933000 	ldr	r3, [r3]
  5352dc:	e1a0e00f 	mov	lr, pc
  5352e0:	e593f00c 	ldr	pc, [r3, #12]
  5352e4:	e8bd8010 	pop	{r4, pc}
