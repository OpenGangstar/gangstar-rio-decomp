/* _ZNK11Persistence11BlockDouble5WriteEP10DataStream
 * Persistence::BlockDouble::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13797
 * Address: 0x00451f98  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 13797
 * Status: analysis listing
 */

00451f98 <_ZNK11Persistence11BlockDouble5WriteEP10DataStream>:
  451f98:	e92d4070 	push	{r4, r5, r6, lr}
  451f9c:	e1a04000 	mov	r4, r0
  451fa0:	e1a05001 	mov	r5, r1
  451fa4:	ebffffb8 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  451fa8:	e1a00005 	mov	r0, r5
  451fac:	e1c421d0 	ldrd	r2, [r4, #16]
  451fb0:	e8bd4070 	pop	{r4, r5, r6, lr}
  451fb4:	ea038e34 	b	53588c <_ZN10DataStream11WriteDoubleEd>
