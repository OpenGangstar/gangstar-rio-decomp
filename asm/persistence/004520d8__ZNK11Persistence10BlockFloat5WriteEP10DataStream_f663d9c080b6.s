/* _ZNK11Persistence10BlockFloat5WriteEP10DataStream
 * Persistence::BlockFloat::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4919
 * Address: 0x004520d8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 4919
 * Status: analysis listing
 */

004520d8 <_ZNK11Persistence10BlockFloat5WriteEP10DataStream>:
  4520d8:	e92d4070 	push	{r4, r5, r6, lr}
  4520dc:	e1a04000 	mov	r4, r0
  4520e0:	e1a05001 	mov	r5, r1
  4520e4:	ebffff68 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  4520e8:	e1a00005 	mov	r0, r5
  4520ec:	e594100c 	ldr	r1, [r4, #12]
  4520f0:	e8bd4070 	pop	{r4, r5, r6, lr}
  4520f4:	ea038dc2 	b	535804 <_ZN10DataStream10WriteFloatEf>
