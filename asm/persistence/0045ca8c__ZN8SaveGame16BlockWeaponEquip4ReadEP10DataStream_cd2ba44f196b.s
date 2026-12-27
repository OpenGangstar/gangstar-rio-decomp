/* _ZN8SaveGame16BlockWeaponEquip4ReadEP10DataStream
 * SaveGame::BlockWeaponEquip::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17579
 * Address: 0x0045ca8c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17579
 * Status: analysis listing
 */

0045ca8c <_ZN8SaveGame16BlockWeaponEquip4ReadEP10DataStream>:
  45ca8c:	e92d4070 	push	{r4, r5, r6, lr}
  45ca90:	e1a05001 	mov	r5, r1
  45ca94:	e1a04000 	mov	r4, r0
  45ca98:	ebffd4f1 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  45ca9c:	e1a00005 	mov	r0, r5
  45caa0:	eb036250 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45caa4:	e584000c 	str	r0, [r4, #12]
  45caa8:	e1a00005 	mov	r0, r5
  45caac:	eb03622f 	bl	535370 <_ZN10DataStream8ReadByteEv>
  45cab0:	e5c40010 	strb	r0, [r4, #16]
  45cab4:	e1a00005 	mov	r0, r5
  45cab8:	eb03622c 	bl	535370 <_ZN10DataStream8ReadByteEv>
  45cabc:	e5c40011 	strb	r0, [r4, #17]
  45cac0:	e8bd8070 	pop	{r4, r5, r6, pc}
