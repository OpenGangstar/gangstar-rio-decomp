/* _ZN4Item9addWeaponEiib
 * Item::addWeapon(int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32218
 * Address: 0x0048be3c  Size: 0x194
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32218
 * Status: analysis listing
 */

0048be3c <_ZN4Item9addWeaponEiib>:
  48be3c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  48be40:	e24dd00c 	sub	sp, sp, #12	; 0xc
  48be44:	e1a05001 	mov	r5, r1
  48be48:	e1a04002 	mov	r4, r2
  48be4c:	e1a07003 	mov	r7, r3
  48be50:	ebfc13f3 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  48be54:	e59f3170 	ldr	r3, [pc, #368]	; 48bfcc <_ZN4Item9addWeaponEiib+0x190>
  48be58:	e1a02004 	mov	r2, r4
  48be5c:	e1a01005 	mov	r1, r5
  48be60:	e79f3003 	ldr	r3, [pc, r3]
  48be64:	e5934000 	ldr	r4, [r3]
  48be68:	e1a03004 	mov	r3, r4
  48be6c:	e1a06000 	mov	r6, r0
  48be70:	ebff0706 	bl	44da90 <_ZN13WeaponManager12pickupWeaponEiiP9Character>
  48be74:	e1a01005 	mov	r1, r5
  48be78:	e5942700 	ldr	r2, [r4, #1792]
  48be7c:	e1a00006 	mov	r0, r6
  48be80:	ebff0078 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  48be84:	e1a08000 	mov	r8, r0
  48be88:	ebfef822 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  48be8c:	e3500000 	cmp	r0, #0	; 0x0
  48be90:	0a000003 	beq	48bea4 <_ZN4Item9addWeaponEiib+0x68>
  48be94:	e3a03000 	mov	r3, #0	; 0x0
  48be98:	e5843b94 	str	r3, [r4, #2964]
  48be9c:	e28dd00c 	add	sp, sp, #12	; 0xc
  48bea0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  48bea4:	e5943000 	ldr	r3, [r4]
  48bea8:	e1a00004 	mov	r0, r4
  48beac:	e1a0e00f 	mov	lr, pc
  48beb0:	e593f164 	ldr	pc, [r3, #356]
  48beb4:	e5943000 	ldr	r3, [r4]
  48beb8:	e1a0a000 	mov	sl, r0
  48bebc:	e1a00004 	mov	r0, r4
  48bec0:	e1a0e00f 	mov	lr, pc
  48bec4:	e593f164 	ldr	pc, [r3, #356]
  48bec8:	ebfef793 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  48becc:	e1a01005 	mov	r1, r5
  48bed0:	e1a02000 	mov	r2, r0
  48bed4:	e1a00006 	mov	r0, r6
  48bed8:	ebff0278 	bl	44c8c0 <_ZN13WeaponManager12isBetterThanEii>
  48bedc:	e1a02008 	mov	r2, r8
  48bee0:	e1a01004 	mov	r1, r4
  48bee4:	e1a09000 	mov	r9, r0
  48bee8:	e1a00006 	mov	r0, r6
  48beec:	ebff0277 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  48bef0:	e1a06000 	mov	r6, r0
  48bef4:	e1a00008 	mov	r0, r8
  48bef8:	ebfef789 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  48befc:	e58d0004 	str	r0, [sp, #4]
  48bf00:	e1a0000a 	mov	r0, sl
  48bf04:	ebfef786 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  48bf08:	e5943884 	ldr	r3, [r4, #2180]
  48bf0c:	e3530000 	cmp	r3, #0	; 0x0
  48bf10:	e1a08000 	mov	r8, r0
  48bf14:	0a000007 	beq	48bf38 <_ZN4Item9addWeaponEiib+0xfc>
  48bf18:	e30038b8 	movw	r3, #2232	; 0x8b8
  48bf1c:	e3a0ac01 	mov	sl, #256	; 0x100
  48bf20:	e3a0b000 	mov	fp, #0	; 0x0
  48bf24:	e18400d3 	ldrd	r0, [r4, r3]
  48bf28:	e000200a 	and	r2, r0, sl
  48bf2c:	e001300b 	and	r3, r1, fp
  48bf30:	e3520c01 	cmp	r2, #256	; 0x100
  48bf34:	0a000019 	beq	48bfa0 <_ZN4Item9addWeaponEiib+0x164>
  48bf38:	e3a03000 	mov	r3, #0	; 0x0
  48bf3c:	e3560000 	cmp	r6, #0	; 0x0
  48bf40:	0affffd3 	beq	48be94 <_ZN4Item9addWeaponEiib+0x58>
  48bf44:	e3590000 	cmp	r9, #0	; 0x0
  48bf48:	1a000004 	bne	48bf60 <_ZN4Item9addWeaponEiib+0x124>
  48bf4c:	e59db004 	ldr	fp, [sp, #4]
  48bf50:	e15b0008 	cmp	fp, r8
  48bf54:	0a000001 	beq	48bf60 <_ZN4Item9addWeaponEiib+0x124>
  48bf58:	e3570000 	cmp	r7, #0	; 0x0
  48bf5c:	0affffcc 	beq	48be94 <_ZN4Item9addWeaponEiib+0x58>
  48bf60:	e3530000 	cmp	r3, #0	; 0x0
  48bf64:	1affffca 	bne	48be94 <_ZN4Item9addWeaponEiib+0x58>
  48bf68:	e1a01005 	mov	r1, r5
  48bf6c:	e1a00004 	mov	r0, r4
  48bf70:	e5943000 	ldr	r3, [r4]
  48bf74:	e1a0e00f 	mov	lr, pc
  48bf78:	e593f120 	ldr	pc, [r3, #288]
  48bf7c:	e5943000 	ldr	r3, [r4]
  48bf80:	e1a00004 	mov	r0, r4
  48bf84:	e1a0e00f 	mov	lr, pc
  48bf88:	e593f164 	ldr	pc, [r3, #356]
  48bf8c:	e5941700 	ldr	r1, [r4, #1792]
  48bf90:	ebfef671 	bl	44995c <_ZN6Weapon6reloadEP11WeaponInfos>
  48bf94:	ebfbfad7 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  48bf98:	ebfe625c 	bl	424910 <_ZN11CHudManager18pokeWeaponSelectorEv>
  48bf9c:	eaffffbc 	b	48be94 <_ZN4Item9addWeaponEiib+0x58>
  48bfa0:	e3530000 	cmp	r3, #0	; 0x0
  48bfa4:	1affffe3 	bne	48bf38 <_ZN4Item9addWeaponEiib+0xfc>
  48bfa8:	e5943000 	ldr	r3, [r4]
  48bfac:	e1a00004 	mov	r0, r4
  48bfb0:	e1a0e00f 	mov	lr, pc
  48bfb4:	e593f140 	ldr	pc, [r3, #320]
  48bfb8:	e5903364 	ldr	r3, [r0, #868]
  48bfbc:	e3530000 	cmp	r3, #0	; 0x0
  48bfc0:	13a03001 	movne	r3, #1	; 0x1
  48bfc4:	1affffdc 	bne	48bf3c <_ZN4Item9addWeaponEiib+0x100>
  48bfc8:	eaffffda 	b	48bf38 <_ZN4Item9addWeaponEiib+0xfc>
  48bfcc:	009fcd8c 	.word	0x009fcd8c
