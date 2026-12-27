/* _ZN8SaveGame8BlockV3D4ReadEP10DataStream
 * SaveGame::BlockV3D::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9912
 * Address: 0x0045cbf4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9912
 * Status: analysis listing
 */

0045cbf4 <_ZN8SaveGame8BlockV3D4ReadEP10DataStream>:
  45cbf4:	e92d4070 	push	{r4, r5, r6, lr}
  45cbf8:	e1a05001 	mov	r5, r1
  45cbfc:	e1a04000 	mov	r4, r0
  45cc00:	ebffd497 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  45cc04:	e1a00005 	mov	r0, r5
  45cc08:	eb03621a 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  45cc0c:	e584000c 	str	r0, [r4, #12]
  45cc10:	e1a00005 	mov	r0, r5
  45cc14:	eb036217 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  45cc18:	e5840010 	str	r0, [r4, #16]
  45cc1c:	e1a00005 	mov	r0, r5
  45cc20:	eb036214 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  45cc24:	e5840014 	str	r0, [r4, #20]
  45cc28:	e8bd8070 	pop	{r4, r5, r6, pc}
