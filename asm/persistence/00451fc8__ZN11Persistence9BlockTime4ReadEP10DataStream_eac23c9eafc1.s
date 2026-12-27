/* _ZN11Persistence9BlockTime4ReadEP10DataStream
 * Persistence::BlockTime::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3815
 * Address: 0x00451fc8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 3815
 * Status: analysis listing
 */

00451fc8 <_ZN11Persistence9BlockTime4ReadEP10DataStream>:
  451fc8:	e92d4070 	push	{r4, r5, r6, lr}
  451fcc:	e1a05001 	mov	r5, r1
  451fd0:	e1a04000 	mov	r4, r0
  451fd4:	ebffffa2 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  451fd8:	e1a00005 	mov	r0, r5
  451fdc:	eb038d01 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  451fe0:	e584000c 	str	r0, [r4, #12]
  451fe4:	e8bd8070 	pop	{r4, r5, r6, pc}
