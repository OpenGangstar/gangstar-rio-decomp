/* _ZN11Persistence8BlockInt4ReadEP10DataStream
 * Persistence::BlockInt::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4507
 * Address: 0x00451ed8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 4507
 * Status: analysis listing
 */

00451ed8 <_ZN11Persistence8BlockInt4ReadEP10DataStream>:
  451ed8:	e92d4070 	push	{r4, r5, r6, lr}
  451edc:	e1a05001 	mov	r5, r1
  451ee0:	e1a04000 	mov	r4, r0
  451ee4:	ebffffde 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  451ee8:	e1a00005 	mov	r0, r5
  451eec:	eb038d3d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  451ef0:	e584000c 	str	r0, [r4, #12]
  451ef4:	e8bd8070 	pop	{r4, r5, r6, pc}
