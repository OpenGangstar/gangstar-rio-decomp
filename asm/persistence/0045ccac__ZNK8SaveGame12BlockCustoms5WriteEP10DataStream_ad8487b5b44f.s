/* _ZNK8SaveGame12BlockCustoms5WriteEP10DataStream
 * SaveGame::BlockCustoms::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35793
 * Address: 0x0045ccac  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35793
 * Status: analysis listing
 */

0045ccac <_ZNK8SaveGame12BlockCustoms5WriteEP10DataStream>:
  45ccac:	e92d4070 	push	{r4, r5, r6, lr}
  45ccb0:	e1a04000 	mov	r4, r0
  45ccb4:	e1a05001 	mov	r5, r1
  45ccb8:	ebffd473 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  45ccbc:	e1a00005 	mov	r0, r5
  45ccc0:	e594100c 	ldr	r1, [r4, #12]
  45ccc4:	eb0362b9 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45ccc8:	e1a00005 	mov	r0, r5
  45cccc:	e5941010 	ldr	r1, [r4, #16]
  45ccd0:	eb0362b6 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45ccd4:	e1a00005 	mov	r0, r5
  45ccd8:	e5941014 	ldr	r1, [r4, #20]
  45ccdc:	e8bd4070 	pop	{r4, r5, r6, lr}
  45cce0:	ea0362b2 	b	5357b0 <_ZN10DataStream8WriteIntEi>
