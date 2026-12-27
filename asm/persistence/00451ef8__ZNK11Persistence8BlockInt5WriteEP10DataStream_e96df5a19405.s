/* _ZNK11Persistence8BlockInt5WriteEP10DataStream
 * Persistence::BlockInt::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31669
 * Address: 0x00451ef8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 31669
 * Status: analysis listing
 */

00451ef8 <_ZNK11Persistence8BlockInt5WriteEP10DataStream>:
  451ef8:	e92d4070 	push	{r4, r5, r6, lr}
  451efc:	e1a04000 	mov	r4, r0
  451f00:	e1a05001 	mov	r5, r1
  451f04:	ebffffe0 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  451f08:	e1a00005 	mov	r0, r5
  451f0c:	e594100c 	ldr	r1, [r4, #12]
  451f10:	e8bd4070 	pop	{r4, r5, r6, lr}
  451f14:	ea038e25 	b	5357b0 <_ZN10DataStream8WriteIntEi>
