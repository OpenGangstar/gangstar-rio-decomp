/* _ZN6Weapon15loadWeaponFlashEPN6glitch5scene10ISceneNodeERPNS1_19ITimelineControllerEN5boost13intrusive_ptrIS2_EE
 * Weapon::loadWeaponFlash(glitch::scene::ISceneNode*, glitch::scene::ITimelineController*&, boost::intrusive_ptr<glitch::scene::ISceneNode>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6545
 * Address: 0x00446b34  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6545
 * Status: analysis listing
 */

00446b34 <_ZN6Weapon15loadWeaponFlashEPN6glitch5scene10ISceneNodeERPNS1_19ITimelineControllerEN5boost13intrusive_ptrIS2_EE>:
  446b34:	e92d4070 	push	{r4, r5, r6, lr}
  446b38:	e5930000 	ldr	r0, [r3]
  446b3c:	e1a04003 	mov	r4, r3
  446b40:	e1a05002 	mov	r5, r2
  446b44:	e3500000 	cmp	r0, #0	; 0x0
  446b48:	0a00000d 	beq	446b84 <_ZN6Weapon15loadWeaponFlashEPN6glitch5scene10ISceneNodeERPNS1_19ITimelineControllerEN5boost13intrusive_ptrIS2_EE+0x50>
  446b4c:	eb0946ce 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  446b50:	e5903000 	ldr	r3, [r0]
  446b54:	e1530000 	cmp	r3, r0
  446b58:	03a03000 	moveq	r3, #0	; 0x0
  446b5c:	05853000 	streq	r3, [r5]
  446b60:	08bd8070 	popeq	{r4, r5, r6, pc}
  446b64:	e5933008 	ldr	r3, [r3, #8]
  446b68:	e1a00003 	mov	r0, r3
  446b6c:	e5933000 	ldr	r3, [r3]
  446b70:	e1a0e00f 	mov	lr, pc
  446b74:	e593f044 	ldr	pc, [r3, #68]
  446b78:	e5903000 	ldr	r3, [r0]
  446b7c:	e5853000 	str	r3, [r5]
  446b80:	e8bd8070 	pop	{r4, r5, r6, pc}
  446b84:	e59f0038 	ldr	r0, [pc, #56]	; 446bc4 <_ZN6Weapon15loadWeaponFlashEPN6glitch5scene10ISceneNodeERPNS1_19ITimelineControllerEN5boost13intrusive_ptrIS2_EE+0x90>
  446b88:	e3a010a6 	mov	r1, #166	; 0xa6
  446b8c:	e59f2034 	ldr	r2, [pc, #52]	; 446bc8 <_ZN6Weapon15loadWeaponFlashEPN6glitch5scene10ISceneNodeERPNS1_19ITimelineControllerEN5boost13intrusive_ptrIS2_EE+0x94>
  446b90:	e59f3034 	ldr	r3, [pc, #52]	; 446bcc <_ZN6Weapon15loadWeaponFlashEPN6glitch5scene10ISceneNodeERPNS1_19ITimelineControllerEN5boost13intrusive_ptrIS2_EE+0x98>
  446b94:	e08f0000 	add	r0, pc, r0
  446b98:	e08f2002 	add	r2, pc, r2
  446b9c:	e08f3003 	add	r3, pc, r3
  446ba0:	ebfca9f6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  446ba4:	e5940000 	ldr	r0, [r4]
  446ba8:	eb0946b7 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  446bac:	e5903000 	ldr	r3, [r0]
  446bb0:	e1530000 	cmp	r3, r0
  446bb4:	03a03000 	moveq	r3, #0	; 0x0
  446bb8:	05853000 	streq	r3, [r5]
  446bbc:	1affffe8 	bne	446b64 <_ZN6Weapon15loadWeaponFlashEPN6glitch5scene10ISceneNodeERPNS1_19ITimelineControllerEN5boost13intrusive_ptrIS2_EE+0x30>
  446bc0:	e8bd8070 	pop	{r4, r5, r6, pc}
  446bc4:	008e3200 	.word	0x008e3200
  446bc8:	008f03d8 	.word	0x008f03d8
  446bcc:	008e3234 	.word	0x008e3234
