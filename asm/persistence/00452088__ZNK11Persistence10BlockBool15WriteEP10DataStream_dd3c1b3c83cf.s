/* _ZNK11Persistence10BlockBool15WriteEP10DataStream
 * Persistence::BlockBool1::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21683
 * Address: 0x00452088  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 21683
 * Status: analysis listing
 */

00452088 <_ZNK11Persistence10BlockBool15WriteEP10DataStream>:
  452088:	e92d4070 	push	{r4, r5, r6, lr}
  45208c:	e1a04000 	mov	r4, r0
  452090:	e1a05001 	mov	r5, r1
  452094:	ebffff7c 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  452098:	e1a00005 	mov	r0, r5
  45209c:	e5d4100c 	ldrb	r1, [r4, #12]
  4520a0:	e8bd4070 	pop	{r4, r5, r6, lr}
  4520a4:	ea038daa 	b	535754 <_ZN10DataStream12WriteBooleanEb>
