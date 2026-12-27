/* _ZN11Persistence10BlockFloat4ReadEP10DataStream
 * Persistence::BlockFloat::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10748
 * Address: 0x004520b8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 10748
 * Status: analysis listing
 */

004520b8 <_ZN11Persistence10BlockFloat4ReadEP10DataStream>:
  4520b8:	e92d4070 	push	{r4, r5, r6, lr}
  4520bc:	e1a05001 	mov	r5, r1
  4520c0:	e1a04000 	mov	r4, r0
  4520c4:	ebffff66 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  4520c8:	e1a00005 	mov	r0, r5
  4520cc:	eb038ce9 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4520d0:	e584000c 	str	r0, [r4, #12]
  4520d4:	e8bd8070 	pop	{r4, r5, r6, pc}
