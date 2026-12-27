/* _ZNK8SaveGame16BlockWeaponEquip5WriteEP10DataStream
 * SaveGame::BlockWeaponEquip::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6589
 * Address: 0x0045cac4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6589
 * Status: analysis listing
 */

0045cac4 <_ZNK8SaveGame16BlockWeaponEquip5WriteEP10DataStream>:
  45cac4:	e92d4070 	push	{r4, r5, r6, lr}
  45cac8:	e1a04000 	mov	r4, r0
  45cacc:	e1a05001 	mov	r5, r1
  45cad0:	ebffd4ed 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  45cad4:	e1a00005 	mov	r0, r5
  45cad8:	e594100c 	ldr	r1, [r4, #12]
  45cadc:	eb036333 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45cae0:	e1a00005 	mov	r0, r5
  45cae4:	e1d411d0 	ldrsb	r1, [r4, #16]
  45cae8:	eb03631c 	bl	535760 <_ZN10DataStream9WriteByteEi>
  45caec:	e1a00005 	mov	r0, r5
  45caf0:	e1d411d1 	ldrsb	r1, [r4, #17]
  45caf4:	e8bd4070 	pop	{r4, r5, r6, lr}
  45caf8:	ea036318 	b	535760 <_ZN10DataStream9WriteByteEi>
