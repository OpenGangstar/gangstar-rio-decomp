/* _ZNK8SaveGame9BlockJump5WriteEP10DataStream
 * SaveGame::BlockJump::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29493
 * Address: 0x0045cbb8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29493
 * Status: analysis listing
 */

0045cbb8 <_ZNK8SaveGame9BlockJump5WriteEP10DataStream>:
  45cbb8:	e92d4070 	push	{r4, r5, r6, lr}
  45cbbc:	e1a04000 	mov	r4, r0
  45cbc0:	e1a05001 	mov	r5, r1
  45cbc4:	ebffd4b0 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  45cbc8:	e1a00005 	mov	r0, r5
  45cbcc:	e594100c 	ldr	r1, [r4, #12]
  45cbd0:	eb0362f6 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45cbd4:	e1a00005 	mov	r0, r5
  45cbd8:	e5d41010 	ldrb	r1, [r4, #16]
  45cbdc:	e8bd4070 	pop	{r4, r5, r6, lr}
  45cbe0:	ea0362de 	b	535760 <_ZN10DataStream9WriteByteEi>
