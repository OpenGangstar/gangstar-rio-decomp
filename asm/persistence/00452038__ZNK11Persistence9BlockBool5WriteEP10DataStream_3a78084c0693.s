/* _ZNK11Persistence9BlockBool5WriteEP10DataStream
 * Persistence::BlockBool::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22399
 * Address: 0x00452038  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 22399
 * Status: analysis listing
 */

00452038 <_ZNK11Persistence9BlockBool5WriteEP10DataStream>:
  452038:	e92d4070 	push	{r4, r5, r6, lr}
  45203c:	e1a04000 	mov	r4, r0
  452040:	e1a05001 	mov	r5, r1
  452044:	ebffff90 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  452048:	e1a00005 	mov	r0, r5
  45204c:	e5d4100c 	ldrb	r1, [r4, #12]
  452050:	e8bd4070 	pop	{r4, r5, r6, lr}
  452054:	ea038dbe 	b	535754 <_ZN10DataStream12WriteBooleanEb>
