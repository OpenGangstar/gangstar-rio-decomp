/* _ZNK8SaveGame11BlockSkills5WriteEP10DataStream
 * SaveGame::BlockSkills::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3326
 * Address: 0x0045cd50  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3326
 * Status: analysis listing
 */

0045cd50 <_ZNK8SaveGame11BlockSkills5WriteEP10DataStream>:
  45cd50:	e92d4070 	push	{r4, r5, r6, lr}
  45cd54:	e1a04000 	mov	r4, r0
  45cd58:	e1a05001 	mov	r5, r1
  45cd5c:	ebffd44a 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  45cd60:	e1a00005 	mov	r0, r5
  45cd64:	e5941020 	ldr	r1, [r4, #32]
  45cd68:	eb036290 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45cd6c:	e1a00005 	mov	r0, r5
  45cd70:	e594101c 	ldr	r1, [r4, #28]
  45cd74:	eb03628d 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45cd78:	e1a00005 	mov	r0, r5
  45cd7c:	e594100c 	ldr	r1, [r4, #12]
  45cd80:	eb03628a 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45cd84:	e1a00005 	mov	r0, r5
  45cd88:	e5941010 	ldr	r1, [r4, #16]
  45cd8c:	eb036287 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45cd90:	e1a00005 	mov	r0, r5
  45cd94:	e5941014 	ldr	r1, [r4, #20]
  45cd98:	eb036284 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45cd9c:	e1a00005 	mov	r0, r5
  45cda0:	e5941018 	ldr	r1, [r4, #24]
  45cda4:	e8bd4070 	pop	{r4, r5, r6, lr}
  45cda8:	ea036280 	b	5357b0 <_ZN10DataStream8WriteIntEi>
