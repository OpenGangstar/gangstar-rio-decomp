/* _ZN16WeaponShopLayoutD2Ev
 * WeaponShopLayout::~WeaponShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26927
 * Address: 0x005c3ca8  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26927
 * Status: analysis listing
 */

005c3ca8 <_ZN16WeaponShopLayoutD2Ev>:
  5c3ca8:	e92d4070 	push	{r4, r5, r6, lr}
  5c3cac:	e59f40ac 	ldr	r4, [pc, #172]	; 5c3d60 <_ZN16WeaponShopLayoutD2Ev+0xb8>
  5c3cb0:	e59f20ac 	ldr	r2, [pc, #172]	; 5c3d64 <_ZN16WeaponShopLayoutD2Ev+0xbc>
  5c3cb4:	e1a05000 	mov	r5, r0
  5c3cb8:	e08f4004 	add	r4, pc, r4
  5c3cbc:	e59f30a4 	ldr	r3, [pc, #164]	; 5c3d68 <_ZN16WeaponShopLayoutD2Ev+0xc0>
  5c3cc0:	e7942002 	ldr	r2, [r4, r2]
  5c3cc4:	e7943003 	ldr	r3, [r4, r3]
  5c3cc8:	e2833008 	add	r3, r3, #8	; 0x8
  5c3ccc:	e5803000 	str	r3, [r0]
  5c3cd0:	e5d26000 	ldrb	r6, [r2]
  5c3cd4:	e3560000 	cmp	r6, #0	; 0x0
  5c3cd8:	1a000013 	bne	5c3d2c <_ZN16WeaponShopLayoutD2Ev+0x84>
  5c3cdc:	e590300c 	ldr	r3, [r0, #12]
  5c3ce0:	e3a01001 	mov	r1, #1	; 0x1
  5c3ce4:	e1a00003 	mov	r0, r3
  5c3ce8:	e5933000 	ldr	r3, [r3]
  5c3cec:	e1a0e00f 	mov	lr, pc
  5c3cf0:	e593f120 	ldr	pc, [r3, #288]
  5c3cf4:	ebf7344a 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5c3cf8:	e595300c 	ldr	r3, [r5, #12]
  5c3cfc:	e5931700 	ldr	r1, [r3, #1792]
  5c3d00:	ebfa244e 	bl	44ce40 <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos>
  5c3d04:	e595300c 	ldr	r3, [r5, #12]
  5c3d08:	e5836700 	str	r6, [r3, #1792]
  5c3d0c:	e595300c 	ldr	r3, [r5, #12]
  5c3d10:	e5933024 	ldr	r3, [r3, #36]
  5c3d14:	e1a00003 	mov	r0, r3
  5c3d18:	e5933000 	ldr	r3, [r3]
  5c3d1c:	e1a0e00f 	mov	lr, pc
  5c3d20:	e593f07c 	ldr	pc, [r3, #124]
  5c3d24:	e1a00006 	mov	r0, r6
  5c3d28:	eb0edc12 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c3d2c:	e3a00000 	mov	r0, #0	; 0x0
  5c3d30:	eb0edcee 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c3d34:	e59f3030 	ldr	r3, [pc, #48]	; 5c3d6c <_ZN16WeaponShopLayoutD2Ev+0xc4>
  5c3d38:	e5d52008 	ldrb	r2, [r5, #8]
  5c3d3c:	e7943003 	ldr	r3, [r4, r3]
  5c3d40:	e3520000 	cmp	r2, #0	; 0x0
  5c3d44:	e2833008 	add	r3, r3, #8	; 0x8
  5c3d48:	e5853000 	str	r3, [r5]
  5c3d4c:	0a000001 	beq	5c3d58 <_ZN16WeaponShopLayoutD2Ev+0xb0>
  5c3d50:	e1a00005 	mov	r0, r5
  5c3d54:	ebffd012 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c3d58:	e1a00005 	mov	r0, r5
  5c3d5c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c3d60:	008c17ec 	.word	0x008c17ec
  5c3d64:	00003d30 	.word	0x00003d30
  5c3d68:	00000fe0 	.word	0x00000fe0
  5c3d6c:	000038d4 	.word	0x000038d4
