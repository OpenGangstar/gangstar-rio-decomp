/* _ZN11Persistence11BlockDouble4ReadEP10DataStream
 * Persistence::BlockDouble::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35789
 * Address: 0x00451f78  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 35789
 * Status: analysis listing
 */

00451f78 <_ZN11Persistence11BlockDouble4ReadEP10DataStream>:
  451f78:	e92d4070 	push	{r4, r5, r6, lr}
  451f7c:	e1a05001 	mov	r5, r1
  451f80:	e1a04000 	mov	r4, r0
  451f84:	ebffffb6 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  451f88:	e1a00005 	mov	r0, r5
  451f8c:	eb038d4d 	bl	5354c8 <_ZN10DataStream10ReadDoubleEv>
  451f90:	e1c401f0 	strd	r0, [r4, #16]
  451f94:	e8bd8070 	pop	{r4, r5, r6, pc}
