/* _ZN11Persistence12BlockIntPair4ReadEP10DataStream
 * Persistence::BlockIntPair::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 669
 * Address: 0x00452108  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 669
 * Status: analysis listing
 */

00452108 <_ZN11Persistence12BlockIntPair4ReadEP10DataStream>:
  452108:	e92d4070 	push	{r4, r5, r6, lr}
  45210c:	e1a05001 	mov	r5, r1
  452110:	e1a04000 	mov	r4, r0
  452114:	ebffff52 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  452118:	e1a00005 	mov	r0, r5
  45211c:	eb038cb1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  452120:	e584000c 	str	r0, [r4, #12]
  452124:	e1a00005 	mov	r0, r5
  452128:	eb038cae 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45212c:	e5840010 	str	r0, [r4, #16]
  452130:	e8bd8070 	pop	{r4, r5, r6, pc}
