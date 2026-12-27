/* _ZN10DataStream11ReadBooleanEv
 * DataStream::ReadBoolean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29604
 * Address: 0x00535354  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29604
 * Status: analysis listing
 */

00535354 <_ZN10DataStream11ReadBooleanEv>:
  535354:	e92d4010 	push	{r4, lr}
  535358:	e5900008 	ldr	r0, [r0, #8]
  53535c:	eb00041b 	bl	5363d0 <_ZN6Stream4ReadEv>
  535360:	e31000ff 	tst	r0, #255	; 0xff
  535364:	03a00000 	moveq	r0, #0	; 0x0
  535368:	13a00001 	movne	r0, #1	; 0x1
  53536c:	e8bd8010 	pop	{r4, pc}
