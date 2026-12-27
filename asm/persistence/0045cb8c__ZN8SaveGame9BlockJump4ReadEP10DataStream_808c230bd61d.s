/* _ZN8SaveGame9BlockJump4ReadEP10DataStream
 * SaveGame::BlockJump::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30860
 * Address: 0x0045cb8c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30860
 * Status: analysis listing
 */

0045cb8c <_ZN8SaveGame9BlockJump4ReadEP10DataStream>:
  45cb8c:	e92d4070 	push	{r4, r5, r6, lr}
  45cb90:	e1a05001 	mov	r5, r1
  45cb94:	e1a04000 	mov	r4, r0
  45cb98:	ebffd4b1 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  45cb9c:	e1a00005 	mov	r0, r5
  45cba0:	eb036210 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45cba4:	e584000c 	str	r0, [r4, #12]
  45cba8:	e1a00005 	mov	r0, r5
  45cbac:	eb0361ef 	bl	535370 <_ZN10DataStream8ReadByteEv>
  45cbb0:	e5c40010 	strb	r0, [r4, #16]
  45cbb4:	e8bd8070 	pop	{r4, r5, r6, pc}
