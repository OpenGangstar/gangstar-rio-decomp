/* _ZNK11Persistence9BlockTime5WriteEP10DataStream
 * Persistence::BlockTime::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14831
 * Address: 0x00451fe8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 14831
 * Status: analysis listing
 */

00451fe8 <_ZNK11Persistence9BlockTime5WriteEP10DataStream>:
  451fe8:	e92d4070 	push	{r4, r5, r6, lr}
  451fec:	e1a04000 	mov	r4, r0
  451ff0:	e1a05001 	mov	r5, r1
  451ff4:	ebffffa4 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  451ff8:	e1a00005 	mov	r0, r5
  451ffc:	e594100c 	ldr	r1, [r4, #12]
  452000:	e8bd4070 	pop	{r4, r5, r6, lr}
  452004:	ea038de9 	b	5357b0 <_ZN10DataStream8WriteIntEi>
