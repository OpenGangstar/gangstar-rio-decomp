/* _ZN11Persistence10BlockBool14ReadEP10DataStream
 * Persistence::BlockBool1::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 593
 * Address: 0x00452068  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 593
 * Status: analysis listing
 */

00452068 <_ZN11Persistence10BlockBool14ReadEP10DataStream>:
  452068:	e92d4070 	push	{r4, r5, r6, lr}
  45206c:	e1a05001 	mov	r5, r1
  452070:	e1a04000 	mov	r4, r0
  452074:	ebffff7a 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  452078:	e1a00005 	mov	r0, r5
  45207c:	eb038cb4 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  452080:	e5c4000c 	strb	r0, [r4, #12]
  452084:	e8bd8070 	pop	{r4, r5, r6, pc}
