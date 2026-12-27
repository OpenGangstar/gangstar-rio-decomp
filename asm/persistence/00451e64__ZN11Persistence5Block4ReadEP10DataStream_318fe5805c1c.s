/* _ZN11Persistence5Block4ReadEP10DataStream
 * Persistence::Block::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14118
 * Address: 0x00451e64  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 14118
 * Status: analysis listing
 */

00451e64 <_ZN11Persistence5Block4ReadEP10DataStream>:
  451e64:	e92d4070 	push	{r4, r5, r6, lr}
  451e68:	e1a04000 	mov	r4, r0
  451e6c:	e1a00001 	mov	r0, r1
  451e70:	e1a05001 	mov	r5, r1
  451e74:	eb038d5b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  451e78:	e5840004 	str	r0, [r4, #4]
  451e7c:	e1a00005 	mov	r0, r5
  451e80:	eb038d58 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  451e84:	e5840008 	str	r0, [r4, #8]
  451e88:	e8bd8070 	pop	{r4, r5, r6, pc}
