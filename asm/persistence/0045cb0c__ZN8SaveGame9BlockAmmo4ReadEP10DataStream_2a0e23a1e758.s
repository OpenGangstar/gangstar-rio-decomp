/* _ZN8SaveGame9BlockAmmo4ReadEP10DataStream
 * SaveGame::BlockAmmo::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19469
 * Address: 0x0045cb0c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19469
 * Status: analysis listing
 */

0045cb0c <_ZN8SaveGame9BlockAmmo4ReadEP10DataStream>:
  45cb0c:	e92d4070 	push	{r4, r5, r6, lr}
  45cb10:	e1a05001 	mov	r5, r1
  45cb14:	e1a04000 	mov	r4, r0
  45cb18:	ebffd4d1 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  45cb1c:	e1a00005 	mov	r0, r5
  45cb20:	eb036230 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cb24:	e584000c 	str	r0, [r4, #12]
  45cb28:	e1a00005 	mov	r0, r5
  45cb2c:	eb03622d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cb30:	e5840010 	str	r0, [r4, #16]
  45cb34:	e1a00005 	mov	r0, r5
  45cb38:	eb03622a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cb3c:	e5840014 	str	r0, [r4, #20]
  45cb40:	e8bd8070 	pop	{r4, r5, r6, pc}
