/* _ZNK8SaveGame9BlockAmmo5WriteEP10DataStream
 * SaveGame::BlockAmmo::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7191
 * Address: 0x0045cb44  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7191
 * Status: analysis listing
 */

0045cb44 <_ZNK8SaveGame9BlockAmmo5WriteEP10DataStream>:
  45cb44:	e92d4070 	push	{r4, r5, r6, lr}
  45cb48:	e1a04000 	mov	r4, r0
  45cb4c:	e1a05001 	mov	r5, r1
  45cb50:	ebffd4cd 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  45cb54:	e1a00005 	mov	r0, r5
  45cb58:	e594100c 	ldr	r1, [r4, #12]
  45cb5c:	eb036313 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45cb60:	e1a00005 	mov	r0, r5
  45cb64:	e5941010 	ldr	r1, [r4, #16]
  45cb68:	eb036310 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45cb6c:	e1a00005 	mov	r0, r5
  45cb70:	e5941014 	ldr	r1, [r4, #20]
  45cb74:	e8bd4070 	pop	{r4, r5, r6, lr}
  45cb78:	ea03630c 	b	5357b0 <_ZN10DataStream8WriteIntEi>
