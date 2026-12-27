/* _ZN16WeaponShopLayoutD1Ev
 * WeaponShopLayout::~WeaponShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33421
 * Address: 0x005c3d70  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33421
 * Status: analysis listing
 */

005c3d70 <_ZN16WeaponShopLayoutD1Ev>:
  5c3d70:	e92d4070 	push	{r4, r5, r6, lr}
  5c3d74:	e59f40ac 	ldr	r4, [pc, #172]	; 5c3e28 <_ZN16WeaponShopLayoutD1Ev+0xb8>
  5c3d78:	e59f20ac 	ldr	r2, [pc, #172]	; 5c3e2c <_ZN16WeaponShopLayoutD1Ev+0xbc>
  5c3d7c:	e1a05000 	mov	r5, r0
  5c3d80:	e08f4004 	add	r4, pc, r4
  5c3d84:	e59f30a4 	ldr	r3, [pc, #164]	; 5c3e30 <_ZN16WeaponShopLayoutD1Ev+0xc0>
  5c3d88:	e7942002 	ldr	r2, [r4, r2]
  5c3d8c:	e7943003 	ldr	r3, [r4, r3]
  5c3d90:	e2833008 	add	r3, r3, #8	; 0x8
  5c3d94:	e5803000 	str	r3, [r0]
  5c3d98:	e5d26000 	ldrb	r6, [r2]
  5c3d9c:	e3560000 	cmp	r6, #0	; 0x0
  5c3da0:	1a000013 	bne	5c3df4 <_ZN16WeaponShopLayoutD1Ev+0x84>
  5c3da4:	e590300c 	ldr	r3, [r0, #12]
  5c3da8:	e3a01001 	mov	r1, #1	; 0x1
  5c3dac:	e1a00003 	mov	r0, r3
  5c3db0:	e5933000 	ldr	r3, [r3]
  5c3db4:	e1a0e00f 	mov	lr, pc
  5c3db8:	e593f120 	ldr	pc, [r3, #288]
  5c3dbc:	ebf73418 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5c3dc0:	e595300c 	ldr	r3, [r5, #12]
  5c3dc4:	e5931700 	ldr	r1, [r3, #1792]
  5c3dc8:	ebfa241c 	bl	44ce40 <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos>
  5c3dcc:	e595300c 	ldr	r3, [r5, #12]
  5c3dd0:	e5836700 	str	r6, [r3, #1792]
  5c3dd4:	e595300c 	ldr	r3, [r5, #12]
  5c3dd8:	e5933024 	ldr	r3, [r3, #36]
  5c3ddc:	e1a00003 	mov	r0, r3
  5c3de0:	e5933000 	ldr	r3, [r3]
  5c3de4:	e1a0e00f 	mov	lr, pc
  5c3de8:	e593f07c 	ldr	pc, [r3, #124]
  5c3dec:	e1a00006 	mov	r0, r6
  5c3df0:	eb0edbe0 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c3df4:	e3a00000 	mov	r0, #0	; 0x0
  5c3df8:	eb0edcbc 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c3dfc:	e59f3030 	ldr	r3, [pc, #48]	; 5c3e34 <_ZN16WeaponShopLayoutD1Ev+0xc4>
  5c3e00:	e5d52008 	ldrb	r2, [r5, #8]
  5c3e04:	e7943003 	ldr	r3, [r4, r3]
  5c3e08:	e3520000 	cmp	r2, #0	; 0x0
  5c3e0c:	e2833008 	add	r3, r3, #8	; 0x8
  5c3e10:	e5853000 	str	r3, [r5]
  5c3e14:	0a000001 	beq	5c3e20 <_ZN16WeaponShopLayoutD1Ev+0xb0>
  5c3e18:	e1a00005 	mov	r0, r5
  5c3e1c:	ebffcfe0 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c3e20:	e1a00005 	mov	r0, r5
  5c3e24:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c3e28:	008c1724 	.word	0x008c1724
  5c3e2c:	00003d30 	.word	0x00003d30
  5c3e30:	00000fe0 	.word	0x00000fe0
  5c3e34:	000038d4 	.word	0x000038d4
