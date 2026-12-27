/* _ZN13WeaponManager15hasUsableWeaponEP9Character
 * WeaponManager::hasUsableWeapon(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10132
 * Address: 0x0044d8bc  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 10132
 * Status: analysis listing
 */

0044d8bc <_ZN13WeaponManager15hasUsableWeaponEP9Character>:
  44d8bc:	e92d4070 	push	{r4, r5, r6, lr}
  44d8c0:	e5914700 	ldr	r4, [r1, #1792]
  44d8c4:	e1a05001 	mov	r5, r1
  44d8c8:	e1a06000 	mov	r6, r0
  44d8cc:	e59420b0 	ldr	r2, [r4, #176]
  44d8d0:	e3520000 	cmp	r2, #0	; 0x0
  44d8d4:	0a000004 	beq	44d8ec <_ZN13WeaponManager15hasUsableWeaponEP9Character+0x30>
  44d8d8:	ebfffbfc 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44d8dc:	e3500000 	cmp	r0, #0	; 0x0
  44d8e0:	0a000001 	beq	44d8ec <_ZN13WeaponManager15hasUsableWeaponEP9Character+0x30>
  44d8e4:	e3a00001 	mov	r0, #1	; 0x1
  44d8e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  44d8ec:	e59420b4 	ldr	r2, [r4, #180]
  44d8f0:	e3520000 	cmp	r2, #0	; 0x0
  44d8f4:	0a000004 	beq	44d90c <_ZN13WeaponManager15hasUsableWeaponEP9Character+0x50>
  44d8f8:	e1a00006 	mov	r0, r6
  44d8fc:	e1a01005 	mov	r1, r5
  44d900:	ebfffbf2 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44d904:	e3500000 	cmp	r0, #0	; 0x0
  44d908:	1afffff5 	bne	44d8e4 <_ZN13WeaponManager15hasUsableWeaponEP9Character+0x28>
  44d90c:	e59420b8 	ldr	r2, [r4, #184]
  44d910:	e3520000 	cmp	r2, #0	; 0x0
  44d914:	0a000004 	beq	44d92c <_ZN13WeaponManager15hasUsableWeaponEP9Character+0x70>
  44d918:	e1a00006 	mov	r0, r6
  44d91c:	e1a01005 	mov	r1, r5
  44d920:	ebfffbea 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44d924:	e3500000 	cmp	r0, #0	; 0x0
  44d928:	1affffed 	bne	44d8e4 <_ZN13WeaponManager15hasUsableWeaponEP9Character+0x28>
  44d92c:	e59420bc 	ldr	r2, [r4, #188]
  44d930:	e3520000 	cmp	r2, #0	; 0x0
  44d934:	0a000004 	beq	44d94c <_ZN13WeaponManager15hasUsableWeaponEP9Character+0x90>
  44d938:	e1a00006 	mov	r0, r6
  44d93c:	e1a01005 	mov	r1, r5
  44d940:	ebfffbe2 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44d944:	e3500000 	cmp	r0, #0	; 0x0
  44d948:	1affffe5 	bne	44d8e4 <_ZN13WeaponManager15hasUsableWeaponEP9Character+0x28>
  44d94c:	e59420c0 	ldr	r2, [r4, #192]
  44d950:	e3520000 	cmp	r2, #0	; 0x0
  44d954:	0a000004 	beq	44d96c <_ZN13WeaponManager15hasUsableWeaponEP9Character+0xb0>
  44d958:	e1a00006 	mov	r0, r6
  44d95c:	e1a01005 	mov	r1, r5
  44d960:	ebfffbda 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44d964:	e3500000 	cmp	r0, #0	; 0x0
  44d968:	1affffdd 	bne	44d8e4 <_ZN13WeaponManager15hasUsableWeaponEP9Character+0x28>
  44d96c:	e59420c4 	ldr	r2, [r4, #196]
  44d970:	e3520000 	cmp	r2, #0	; 0x0
  44d974:	0a000004 	beq	44d98c <_ZN13WeaponManager15hasUsableWeaponEP9Character+0xd0>
  44d978:	e1a00006 	mov	r0, r6
  44d97c:	e1a01005 	mov	r1, r5
  44d980:	ebfffbd2 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44d984:	e3500000 	cmp	r0, #0	; 0x0
  44d988:	1affffd5 	bne	44d8e4 <_ZN13WeaponManager15hasUsableWeaponEP9Character+0x28>
  44d98c:	e3a00000 	mov	r0, #0	; 0x0
  44d990:	e8bd8070 	pop	{r4, r5, r6, pc}
