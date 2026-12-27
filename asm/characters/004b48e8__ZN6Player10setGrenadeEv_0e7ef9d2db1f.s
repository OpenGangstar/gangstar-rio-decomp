/* _ZN6Player10setGrenadeEv
 * Player::setGrenade()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15696
 * Address: 0x004b48e8  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 15696
 * Status: analysis listing
 */

004b48e8 <_ZN6Player10setGrenadeEv>:
  4b48e8:	e92d4070 	push	{r4, r5, r6, lr}
  4b48ec:	e24dd010 	sub	sp, sp, #16	; 0x10
  4b48f0:	e5903000 	ldr	r3, [r0]
  4b48f4:	e1a04000 	mov	r4, r0
  4b48f8:	e1a0e00f 	mov	lr, pc
  4b48fc:	e593f164 	ldr	pc, [r3, #356]
  4b4900:	e3500000 	cmp	r0, #0	; 0x0
  4b4904:	0a00000e 	beq	4b4944 <_ZN6Player10setGrenadeEv+0x5c>
  4b4908:	e5943000 	ldr	r3, [r4]
  4b490c:	e1a00004 	mov	r0, r4
  4b4910:	e1a0e00f 	mov	lr, pc
  4b4914:	e593f164 	ldr	pc, [r3, #356]
  4b4918:	e28d5004 	add	r5, sp, #4	; 0x4
  4b491c:	e1a01004 	mov	r1, r4
  4b4920:	e5943000 	ldr	r3, [r4]
  4b4924:	e1a06000 	mov	r6, r0
  4b4928:	e1a00005 	mov	r0, r5
  4b492c:	e1a0e00f 	mov	lr, pc
  4b4930:	e593f06c 	ldr	pc, [r3, #108]
  4b4934:	e1a00006 	mov	r0, r6
  4b4938:	e1a01005 	mov	r1, r5
  4b493c:	e1a02004 	mov	r2, r4
  4b4940:	ebfe48f3 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  4b4944:	ebfb7136 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b4948:	e59f304c 	ldr	r3, [pc, #76]	; 4b499c <_ZN6Player10setGrenadeEv+0xb4>
  4b494c:	e3a02004 	mov	r2, #4	; 0x4
  4b4950:	e79f3003 	ldr	r3, [pc, r3]
  4b4954:	e5931000 	ldr	r1, [r3]
  4b4958:	ebfe636d 	bl	44d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>
  4b495c:	e2505000 	subs	r5, r0, #0	; 0x0
  4b4960:	0a00000b 	beq	4b4994 <_ZN6Player10setGrenadeEv+0xac>
  4b4964:	e3a03000 	mov	r3, #0	; 0x0
  4b4968:	e1a01005 	mov	r1, r5
  4b496c:	e3a02001 	mov	r2, #1	; 0x1
  4b4970:	e1a00004 	mov	r0, r4
  4b4974:	eb03108b 	bl	578ba8 <_ZN9Character11equipWeaponEP6Weaponbb>
  4b4978:	e1a00005 	mov	r0, r5
  4b497c:	ebfe54f8 	bl	449d64 <_ZN6Weapon24initializeGlobalConeVarsEv>
  4b4980:	e1a00005 	mov	r0, r5
  4b4984:	e5941700 	ldr	r1, [r4, #1792]
  4b4988:	ebfe5439 	bl	449a74 <_ZN6Weapon16reloadProjectileEP11WeaponInfos>
  4b498c:	e3a03000 	mov	r3, #0	; 0x0
  4b4990:	e5c436ea 	strb	r3, [r4, #1770]
  4b4994:	e28dd010 	add	sp, sp, #16	; 0x10
  4b4998:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b499c:	009d429c 	.word	0x009d429c
