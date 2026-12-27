/* _ZNK11Persistence12BlockIntPair5WriteEP10DataStream
 * Persistence::BlockIntPair::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27445
 * Address: 0x00452134  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 27445
 * Status: analysis listing
 */

00452134 <_ZNK11Persistence12BlockIntPair5WriteEP10DataStream>:
  452134:	e92d4070 	push	{r4, r5, r6, lr}
  452138:	e1a04000 	mov	r4, r0
  45213c:	e1a05001 	mov	r5, r1
  452140:	ebffff51 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  452144:	e1a00005 	mov	r0, r5
  452148:	e594100c 	ldr	r1, [r4, #12]
  45214c:	eb038d97 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  452150:	e1a00005 	mov	r0, r5
  452154:	e5941010 	ldr	r1, [r4, #16]
  452158:	e8bd4070 	pop	{r4, r5, r6, lr}
  45215c:	ea038d93 	b	5357b0 <_ZN10DataStream8WriteIntEi>
