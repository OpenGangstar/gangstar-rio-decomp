/* _ZNK9Character6hasGunEv
 * Character::hasGun() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21989
 * Address: 0x00591d14  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 21989
 * Status: analysis listing
 */

00591d14 <_ZNK9Character6hasGunEv>:
  591d14:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  591d18:	e59f4080 	ldr	r4, [pc, #128]	; 591da0 <_ZNK9Character6hasGunEv+0x8c>
  591d1c:	e59f3080 	ldr	r3, [pc, #128]	; 591da4 <_ZNK9Character6hasGunEv+0x90>
  591d20:	e1a05000 	mov	r5, r0
  591d24:	e08f4004 	add	r4, pc, r4
  591d28:	e7947003 	ldr	r7, [r4, r3]
  591d2c:	e5973000 	ldr	r3, [r7]
  591d30:	e3130001 	tst	r3, #1	; 0x1
  591d34:	0a000008 	beq	591d5c <_ZNK9Character6hasGunEv+0x48>
  591d38:	e59f6068 	ldr	r6, [pc, #104]	; 591da8 <_ZNK9Character6hasGunEv+0x94>
  591d3c:	e5952700 	ldr	r2, [r5, #1792]
  591d40:	e5951a0c 	ldr	r1, [r5, #2572]
  591d44:	e7940006 	ldr	r0, [r4, r6]
  591d48:	ebfae8c6 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  591d4c:	ebfae063 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  591d50:	e2200001 	eor	r0, r0, #1	; 0x1
  591d54:	e6ef0070 	uxtb	r0, r0
  591d58:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  591d5c:	e1a00007 	mov	r0, r7
  591d60:	ebf77c54 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  591d64:	e3500000 	cmp	r0, #0	; 0x0
  591d68:	0afffff2 	beq	591d38 <_ZNK9Character6hasGunEv+0x24>
  591d6c:	e59f6034 	ldr	r6, [pc, #52]	; 591da8 <_ZNK9Character6hasGunEv+0x94>
  591d70:	e7948006 	ldr	r8, [r4, r6]
  591d74:	e1a00008 	mov	r0, r8
  591d78:	ebfae4a1 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  591d7c:	e1a00007 	mov	r0, r7
  591d80:	ebf77cfa 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  591d84:	e59f3020 	ldr	r3, [pc, #32]	; 591dac <_ZNK9Character6hasGunEv+0x98>
  591d88:	e1a00008 	mov	r0, r8
  591d8c:	e7941003 	ldr	r1, [r4, r3]
  591d90:	e59f3018 	ldr	r3, [pc, #24]	; 591db0 <_ZNK9Character6hasGunEv+0x9c>
  591d94:	e7942003 	ldr	r2, [r4, r3]
  591d98:	ebf77b20 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  591d9c:	eaffffe6 	b	591d3c <_ZNK9Character6hasGunEv+0x28>
  591da0:	008f3780 	.word	0x008f3780
  591da4:	000021d8 	.word	0x000021d8
  591da8:	000020f0 	.word	0x000020f0
  591dac:	00001e00 	.word	0x00001e00
  591db0:	00001838 	.word	0x00001838
