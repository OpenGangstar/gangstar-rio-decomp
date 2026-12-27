/* _ZNK8SaveGame8BlockV3D5WriteEP10DataStream
 * SaveGame::BlockV3D::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5986
 * Address: 0x0045cc2c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5986
 * Status: analysis listing
 */

0045cc2c <_ZNK8SaveGame8BlockV3D5WriteEP10DataStream>:
  45cc2c:	e92d4070 	push	{r4, r5, r6, lr}
  45cc30:	e1a04000 	mov	r4, r0
  45cc34:	e1a05001 	mov	r5, r1
  45cc38:	ebffd493 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  45cc3c:	e1a00005 	mov	r0, r5
  45cc40:	e594100c 	ldr	r1, [r4, #12]
  45cc44:	eb0362ee 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  45cc48:	e1a00005 	mov	r0, r5
  45cc4c:	e5941010 	ldr	r1, [r4, #16]
  45cc50:	eb0362eb 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  45cc54:	e1a00005 	mov	r0, r5
  45cc58:	e5941014 	ldr	r1, [r4, #20]
  45cc5c:	e8bd4070 	pop	{r4, r5, r6, lr}
  45cc60:	ea0362e7 	b	535804 <_ZN10DataStream10WriteFloatEf>
