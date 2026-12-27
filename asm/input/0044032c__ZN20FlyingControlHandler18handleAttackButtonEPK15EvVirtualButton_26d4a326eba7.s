/* _ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton
 * FlyingControlHandler::handleAttackButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4723
 * Address: 0x0044032c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4723
 * Status: analysis listing
 */

0044032c <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton>:
  44032c:	e92d4070 	push	{r4, r5, r6, lr}
  440330:	e5913008 	ldr	r3, [r1, #8]
  440334:	e59f4064 	ldr	r4, [pc, #100]	; 4403a0 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x74>
  440338:	e3530001 	cmp	r3, #1	; 0x1
  44033c:	e08f4004 	add	r4, pc, r4
  440340:	0a000014 	beq	440398 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x6c>
  440344:	ba000001 	blt	440350 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x24>
  440348:	e3530003 	cmp	r3, #3	; 0x3
  44034c:	da00000c 	ble	440384 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x58>
  440350:	e59f504c 	ldr	r5, [pc, #76]	; 4403a4 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x78>
  440354:	e7946005 	ldr	r6, [r4, r5]
  440358:	e5963000 	ldr	r3, [r6]
  44035c:	e1a00003 	mov	r0, r3
  440360:	e5933000 	ldr	r3, [r3]
  440364:	e1a0e00f 	mov	lr, pc
  440368:	e593f164 	ldr	pc, [r3, #356]
  44036c:	e5961000 	ldr	r1, [r6]
  440370:	eb002923 	bl	44a804 <_ZN6Weapon10checkSoundEP9Character>
  440374:	e7943005 	ldr	r3, [r4, r5]
  440378:	e5930000 	ldr	r0, [r3]
  44037c:	e8bd4070 	pop	{r4, r5, r6, lr}
  440380:	ea04e533 	b	579854 <_ZN9Character9useWeaponEv>
  440384:	e59f3018 	ldr	r3, [pc, #24]	; 4403a4 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x78>
  440388:	e7943003 	ldr	r3, [r4, r3]
  44038c:	e5930000 	ldr	r0, [r3]
  440390:	e8bd4070 	pop	{r4, r5, r6, lr}
  440394:	ea04e4eb 	b	579748 <_ZN9Character12stopShootingEv>
  440398:	e59f5004 	ldr	r5, [pc, #4]	; 4403a4 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x78>
  44039c:	eafffff4 	b	440374 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x48>
  4403a0:	00a45168 	.word	0x00a45168
  4403a4:	00003748 	.word	0x00003748
