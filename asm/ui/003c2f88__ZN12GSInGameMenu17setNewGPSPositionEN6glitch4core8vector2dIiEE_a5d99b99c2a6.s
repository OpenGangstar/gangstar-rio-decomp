/* _ZN12GSInGameMenu17setNewGPSPositionEN6glitch4core8vector2dIiEE
 * GSInGameMenu::setNewGPSPosition(glitch::core::vector2d<int>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5459
 * Address: 0x003c2f88  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5459
 * Status: analysis listing
 */

003c2f88 <_ZN12GSInGameMenu17setNewGPSPositionEN6glitch4core8vector2dIiEE>:
  3c2f88:	e92d4010 	push	{r4, lr}
  3c2f8c:	e3a03001 	mov	r3, #1	; 0x1
  3c2f90:	e5c0307b 	strb	r3, [r0, #123]
  3c2f94:	e1a04000 	mov	r4, r0
  3c2f98:	e5913000 	ldr	r3, [r1]
  3c2f9c:	e5803070 	str	r3, [r0, #112]
  3c2fa0:	e5913004 	ldr	r3, [r1, #4]
  3c2fa4:	e5803074 	str	r3, [r0, #116]
  3c2fa8:	eb01b8c5 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  3c2fac:	e2841070 	add	r1, r4, #112	; 0x70
  3c2fb0:	e8bd4010 	pop	{r4, lr}
  3c2fb4:	ea01b8e1 	b	431340 <_ZN10GPSManager20setManualDestinationERKN6glitch4core8vector2dIiEE>
