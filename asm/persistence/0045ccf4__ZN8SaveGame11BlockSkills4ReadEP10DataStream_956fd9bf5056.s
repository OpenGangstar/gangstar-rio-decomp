/* _ZN8SaveGame11BlockSkills4ReadEP10DataStream
 * SaveGame::BlockSkills::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24028
 * Address: 0x0045ccf4  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24028
 * Status: analysis listing
 */

0045ccf4 <_ZN8SaveGame11BlockSkills4ReadEP10DataStream>:
  45ccf4:	e92d4070 	push	{r4, r5, r6, lr}
  45ccf8:	e1a05001 	mov	r5, r1
  45ccfc:	e1a04000 	mov	r4, r0
  45cd00:	ebffd457 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  45cd04:	e1a00005 	mov	r0, r5
  45cd08:	eb0361b6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cd0c:	e5840020 	str	r0, [r4, #32]
  45cd10:	e1a00005 	mov	r0, r5
  45cd14:	eb0361b3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cd18:	e584001c 	str	r0, [r4, #28]
  45cd1c:	e1a00005 	mov	r0, r5
  45cd20:	eb0361b0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cd24:	e584000c 	str	r0, [r4, #12]
  45cd28:	e1a00005 	mov	r0, r5
  45cd2c:	eb0361ad 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cd30:	e5840010 	str	r0, [r4, #16]
  45cd34:	e1a00005 	mov	r0, r5
  45cd38:	eb0361aa 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cd3c:	e5840014 	str	r0, [r4, #20]
  45cd40:	e1a00005 	mov	r0, r5
  45cd44:	eb0361a7 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cd48:	e5840018 	str	r0, [r4, #24]
  45cd4c:	e8bd8070 	pop	{r4, r5, r6, pc}
