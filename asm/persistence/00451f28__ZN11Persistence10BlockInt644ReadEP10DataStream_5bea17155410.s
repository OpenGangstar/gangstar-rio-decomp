/* _ZN11Persistence10BlockInt644ReadEP10DataStream
 * Persistence::BlockInt64::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4180
 * Address: 0x00451f28  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 4180
 * Status: analysis listing
 */

00451f28 <_ZN11Persistence10BlockInt644ReadEP10DataStream>:
  451f28:	e92d4070 	push	{r4, r5, r6, lr}
  451f2c:	e1a05001 	mov	r5, r1
  451f30:	e1a04000 	mov	r4, r0
  451f34:	ebffffca 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  451f38:	e1a00005 	mov	r0, r5
  451f3c:	eb038d3f 	bl	535440 <_ZN10DataStream9ReadInt64Ev>
  451f40:	e1c401f0 	strd	r0, [r4, #16]
  451f44:	e8bd8070 	pop	{r4, r5, r6, pc}
