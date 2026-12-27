/* _ZN8SaveGame11BlockWeapon4ReadEP10DataStream
 * SaveGame::BlockWeapon::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22707
 * Address: 0x0045c9dc  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22707
 * Status: analysis listing
 */

0045c9dc <_ZN8SaveGame11BlockWeapon4ReadEP10DataStream>:
  45c9dc:	e92d4070 	push	{r4, r5, r6, lr}
  45c9e0:	e1a05001 	mov	r5, r1
  45c9e4:	e1a04000 	mov	r4, r0
  45c9e8:	ebffd51d 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  45c9ec:	e1a00005 	mov	r0, r5
  45c9f0:	eb03627c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45c9f4:	e584000c 	str	r0, [r4, #12]
  45c9f8:	e1a00005 	mov	r0, r5
  45c9fc:	eb036279 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45ca00:	e5840014 	str	r0, [r4, #20]
  45ca04:	e1a00005 	mov	r0, r5
  45ca08:	eb036276 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45ca0c:	e5840018 	str	r0, [r4, #24]
  45ca10:	e1a00005 	mov	r0, r5
  45ca14:	eb036273 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45ca18:	e5840010 	str	r0, [r4, #16]
  45ca1c:	e1a00005 	mov	r0, r5
  45ca20:	eb036252 	bl	535370 <_ZN10DataStream8ReadByteEv>
  45ca24:	e5c4001c 	strb	r0, [r4, #28]
  45ca28:	e8bd8070 	pop	{r4, r5, r6, pc}
