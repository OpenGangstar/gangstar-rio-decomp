/* _ZN11Persistence9BlockBool4ReadEP10DataStream
 * Persistence::BlockBool::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28663
 * Address: 0x00452018  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 28663
 * Status: analysis listing
 */

00452018 <_ZN11Persistence9BlockBool4ReadEP10DataStream>:
  452018:	e92d4070 	push	{r4, r5, r6, lr}
  45201c:	e1a05001 	mov	r5, r1
  452020:	e1a04000 	mov	r4, r0
  452024:	ebffff8e 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  452028:	e1a00005 	mov	r0, r5
  45202c:	eb038cc8 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  452030:	e5c4000c 	strb	r0, [r4, #12]
  452034:	e8bd8070 	pop	{r4, r5, r6, pc}
