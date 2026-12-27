/* _ZN3NPC6enableEv
 * NPC::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28709
 * Address: 0x004a95c8  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28709
 * Status: analysis listing
 */

004a95c8 <_ZN3NPC6enableEv>:
  4a95c8:	e92d4010 	push	{r4, lr}
  4a95cc:	e1a04000 	mov	r4, r0
  4a95d0:	eb031e32 	bl	570ea0 <_ZN9Character6enableEv>
  4a95d4:	e3a01000 	mov	r1, #0	; 0x0
  4a95d8:	e1a00004 	mov	r0, r4
  4a95dc:	e1a02001 	mov	r2, r1
  4a95e0:	eb0348e0 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  4a95e4:	e5941700 	ldr	r1, [r4, #1792]
  4a95e8:	e3a03000 	mov	r3, #0	; 0x0
  4a95ec:	e5942894 	ldr	r2, [r4, #2196]
  4a95f0:	e1510003 	cmp	r1, r3
  4a95f4:	e5843b0c 	str	r3, [r4, #2828]
  4a95f8:	e5843908 	str	r3, [r4, #2312]
  4a95fc:	e584289c 	str	r2, [r4, #2204]
  4a9600:	e3a02001 	mov	r2, #1	; 0x1
  4a9604:	e5c438de 	strb	r3, [r4, #2270]
  4a9608:	e5c4266c 	strb	r2, [r4, #1644]
  4a960c:	0a000016 	beq	4a966c <_ZN3NPC6enableEv+0xa4>
  4a9610:	ebfb9e03 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4a9614:	e5941700 	ldr	r1, [r4, #1792]
  4a9618:	e3a02001 	mov	r2, #1	; 0x1
  4a961c:	ebfe883e 	bl	44b71c <_ZN13WeaponManager13usingFullListER11WeaponInfosb>
  4a9620:	ebfb9dff 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4a9624:	e3a02001 	mov	r2, #1	; 0x1
  4a9628:	e5941700 	ldr	r1, [r4, #1792]
  4a962c:	ebfe883c 	bl	44b724 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  4a9630:	e1a00004 	mov	r0, r4
  4a9634:	e3a01001 	mov	r1, #1	; 0x1
  4a9638:	e5943000 	ldr	r3, [r4]
  4a963c:	e1a0e00f 	mov	lr, pc
  4a9640:	e593f120 	ldr	pc, [r3, #288]
  4a9644:	e5943000 	ldr	r3, [r4]
  4a9648:	e1a00004 	mov	r0, r4
  4a964c:	e1a0e00f 	mov	lr, pc
  4a9650:	e593f164 	ldr	pc, [r3, #356]
  4a9654:	e3a02000 	mov	r2, #0	; 0x0
  4a9658:	e3a03001 	mov	r3, #1	; 0x1
  4a965c:	e1a01000 	mov	r1, r0
  4a9660:	e1a00004 	mov	r0, r4
  4a9664:	e8bd4010 	pop	{r4, lr}
  4a9668:	ea033d4e 	b	578ba8 <_ZN9Character11equipWeaponEP6Weaponbb>
  4a966c:	ebfb9dec 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4a9670:	ebfe8d6a 	bl	44cc20 <_ZN13WeaponManager15grabWeaponInfosEv>
  4a9674:	e5840700 	str	r0, [r4, #1792]
  4a9678:	eaffffe4 	b	4a9610 <_ZN3NPC6enableEv+0x48>
