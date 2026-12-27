/* _ZNK8SaveGame11BlockWeapon5WriteEP10DataStream
 * SaveGame::BlockWeapon::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3316
 * Address: 0x0045ca2c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3316
 * Status: analysis listing
 */

0045ca2c <_ZNK8SaveGame11BlockWeapon5WriteEP10DataStream>:
  45ca2c:	e92d4070 	push	{r4, r5, r6, lr}
  45ca30:	e1a04000 	mov	r4, r0
  45ca34:	e1a05001 	mov	r5, r1
  45ca38:	ebffd513 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  45ca3c:	e1a00005 	mov	r0, r5
  45ca40:	e594100c 	ldr	r1, [r4, #12]
  45ca44:	eb036359 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45ca48:	e1a00005 	mov	r0, r5
  45ca4c:	e5941014 	ldr	r1, [r4, #20]
  45ca50:	eb036356 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45ca54:	e1a00005 	mov	r0, r5
  45ca58:	e5941018 	ldr	r1, [r4, #24]
  45ca5c:	eb036353 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45ca60:	e1a00005 	mov	r0, r5
  45ca64:	e5941010 	ldr	r1, [r4, #16]
  45ca68:	eb036350 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45ca6c:	e1a00005 	mov	r0, r5
  45ca70:	e1d411dc 	ldrsb	r1, [r4, #28]
  45ca74:	e8bd4070 	pop	{r4, r5, r6, lr}
  45ca78:	ea036338 	b	535760 <_ZN10DataStream9WriteByteEi>
