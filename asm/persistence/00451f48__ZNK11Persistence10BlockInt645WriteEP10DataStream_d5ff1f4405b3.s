/* _ZNK11Persistence10BlockInt645WriteEP10DataStream
 * Persistence::BlockInt64::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23289
 * Address: 0x00451f48  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 23289
 * Status: analysis listing
 */

00451f48 <_ZNK11Persistence10BlockInt645WriteEP10DataStream>:
  451f48:	e92d4070 	push	{r4, r5, r6, lr}
  451f4c:	e1a04000 	mov	r4, r0
  451f50:	e1a05001 	mov	r5, r1
  451f54:	ebffffcc 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  451f58:	e1a00005 	mov	r0, r5
  451f5c:	e1c421d0 	ldrd	r2, [r4, #16]
  451f60:	e8bd4070 	pop	{r4, r5, r6, lr}
  451f64:	ea038e3d 	b	535860 <_ZN10DataStream10WriteInt64Ex>
