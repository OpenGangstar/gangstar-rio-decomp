/* _ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos
 * WeaponManager::getWeaponIndexFromID(int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30625
 * Address: 0x0044dd54  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 30625
 * Status: analysis listing
 */

0044dd54 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos>:
  44dd54:	e59f30e8 	ldr	r3, [pc, #232]	; 44de44 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0xf0>
  44dd58:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  44dd5c:	e24dd014 	sub	sp, sp, #20	; 0x14
  44dd60:	e59f50e0 	ldr	r5, [pc, #224]	; 44de48 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0xf4>
  44dd64:	e1a08000 	mov	r8, r0
  44dd68:	e58d3008 	str	r3, [sp, #8]
  44dd6c:	e1a09001 	mov	r9, r1
  44dd70:	e59f30d4 	ldr	r3, [pc, #212]	; 44de4c <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0xf8>
  44dd74:	e1a0b002 	mov	fp, r2
  44dd78:	e59fa0d0 	ldr	sl, [pc, #208]	; 44de50 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0xfc>
  44dd7c:	e3a04001 	mov	r4, #1	; 0x1
  44dd80:	e59f70cc 	ldr	r7, [pc, #204]	; 44de54 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0x100>
  44dd84:	e08f5005 	add	r5, pc, r5
  44dd88:	e58d300c 	str	r3, [sp, #12]
  44dd8c:	ea000007 	b	44ddb0 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0x5c>
  44dd90:	e1a01006 	mov	r1, r6
  44dd94:	e7950007 	ldr	r0, [r5, r7]
  44dd98:	ebffffdd 	bl	44dd14 <_ZNK13WeaponManager11getWeaponIDERK6Weapon>
  44dd9c:	e1500009 	cmp	r0, r9
  44dda0:	0a000022 	beq	44de30 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0xdc>
  44dda4:	e2844001 	add	r4, r4, #1	; 0x1
  44dda8:	e354002c 	cmp	r4, #44	; 0x2c
  44ddac:	0a000022 	beq	44de3c <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0xe8>
  44ddb0:	e1a0200b 	mov	r2, fp
  44ddb4:	e1a01004 	mov	r1, r4
  44ddb8:	e1a00008 	mov	r0, r8
  44ddbc:	ebfff8a9 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44ddc0:	e795300a 	ldr	r3, [r5, sl]
  44ddc4:	e5932000 	ldr	r2, [r3]
  44ddc8:	e3120001 	tst	r2, #1	; 0x1
  44ddcc:	e1a06000 	mov	r6, r0
  44ddd0:	1affffee 	bne	44dd90 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0x3c>
  44ddd4:	e1a00003 	mov	r0, r3
  44ddd8:	e58d3000 	str	r3, [sp]
  44dddc:	ebfc8c35 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  44dde0:	e3500000 	cmp	r0, #0	; 0x0
  44dde4:	0affffe9 	beq	44dd90 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0x3c>
  44dde8:	e7952007 	ldr	r2, [r5, r7]
  44ddec:	e1a00002 	mov	r0, r2
  44ddf0:	e58d2004 	str	r2, [sp, #4]
  44ddf4:	ebfff482 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  44ddf8:	e59d3000 	ldr	r3, [sp]
  44ddfc:	e1a00003 	mov	r0, r3
  44de00:	ebfc8cda 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  44de04:	e99d000c 	ldmib	sp, {r2, r3}
  44de08:	e7951003 	ldr	r1, [r5, r3]
  44de0c:	e1a00002 	mov	r0, r2
  44de10:	e59d300c 	ldr	r3, [sp, #12]
  44de14:	e7952003 	ldr	r2, [r5, r3]
  44de18:	ebfc8b00 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  44de1c:	e1a01006 	mov	r1, r6
  44de20:	e7950007 	ldr	r0, [r5, r7]
  44de24:	ebffffba 	bl	44dd14 <_ZNK13WeaponManager11getWeaponIDERK6Weapon>
  44de28:	e1500009 	cmp	r0, r9
  44de2c:	1affffdc 	bne	44dda4 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0x50>
  44de30:	e1a00004 	mov	r0, r4
  44de34:	e28dd014 	add	sp, sp, #20	; 0x14
  44de38:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  44de3c:	e3e04000 	mvn	r4, #0	; 0x0
  44de40:	eafffffa 	b	44de30 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos+0xdc>
  44de44:	00001e00 	.word	0x00001e00
  44de48:	00a37720 	.word	0x00a37720
  44de4c:	00001838 	.word	0x00001838
  44de50:	000021d8 	.word	0x000021d8
  44de54:	000020f0 	.word	0x000020f0
