/* _ZN8SaveGame12BlockCustoms4ReadEP10DataStream
 * SaveGame::BlockCustoms::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1082
 * Address: 0x0045cc74  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1082
 * Status: analysis listing
 */

0045cc74 <_ZN8SaveGame12BlockCustoms4ReadEP10DataStream>:
  45cc74:	e92d4070 	push	{r4, r5, r6, lr}
  45cc78:	e1a05001 	mov	r5, r1
  45cc7c:	e1a04000 	mov	r4, r0
  45cc80:	ebffd477 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  45cc84:	e1a00005 	mov	r0, r5
  45cc88:	eb0361d6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cc8c:	e584000c 	str	r0, [r4, #12]
  45cc90:	e1a00005 	mov	r0, r5
  45cc94:	eb0361d3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cc98:	e5840010 	str	r0, [r4, #16]
  45cc9c:	e1a00005 	mov	r0, r5
  45cca0:	eb0361d0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cca4:	e5840014 	str	r0, [r4, #20]
  45cca8:	e8bd8070 	pop	{r4, r5, r6, pc}
