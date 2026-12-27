/* _ZN13WeaponManager12pickupWeaponEiiP9Character
 * WeaponManager::pickupWeapon(int, int, Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17582
 * Address: 0x0044da90  Size: 0x1b0
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 17582
 * Status: analysis listing
 */

0044da90 <_ZN13WeaponManager12pickupWeaponEiiP9Character>:
  44da90:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  44da94:	e5934700 	ldr	r4, [r3, #1792]
  44da98:	e24dd010 	sub	sp, sp, #16	; 0x10
  44da9c:	e1a06002 	mov	r6, r2
  44daa0:	e1a02004 	mov	r2, r4
  44daa4:	e1a0a001 	mov	sl, r1
  44daa8:	e1a09003 	mov	r9, r3
  44daac:	e1a05000 	mov	r5, r0
  44dab0:	ebfff96c 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44dab4:	e1a08000 	mov	r8, r0
  44dab8:	ebfff09b 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44dabc:	e59f3174 	ldr	r3, [pc, #372]	; 44dc38 <_ZN13WeaponManager12pickupWeaponEiiP9Character+0x1a8>
  44dac0:	e79f3003 	ldr	r3, [pc, r3]
  44dac4:	e1a07000 	mov	r7, r0
  44dac8:	e5930000 	ldr	r0, [r3]
  44dacc:	eb01a5da 	bl	4b723c <_ZNK6Player10getCustomsEv>
  44dad0:	e59f3164 	ldr	r3, [pc, #356]	; 44dc3c <_ZN13WeaponManager12pickupWeaponEiiP9Character+0x1ac>
  44dad4:	e307caec 	movw	ip, #31468	; 0x7aec
  44dad8:	e308251f 	movw	r2, #34079	; 0x851f
  44dadc:	e79f3003 	ldr	r3, [pc, r3]
  44dae0:	e340c001 	movt	ip, #1	; 0x1
  44dae4:	e34521eb 	movt	r2, #20971	; 0x51eb
  44dae8:	e1a01007 	mov	r1, r7
  44daec:	e593e000 	ldr	lr, [r3]
  44daf0:	e1a03004 	mov	r3, r4
  44daf4:	e79ec00c 	ldr	ip, [lr, ip]
  44daf8:	e59ce078 	ldr	lr, [ip, #120]
  44dafc:	e590c004 	ldr	ip, [r0, #4]
  44db00:	e1a00005 	mov	r0, r5
  44db04:	e59cc004 	ldr	ip, [ip, #4]
  44db08:	e00c0c9e 	mul	ip, lr, ip
  44db0c:	e00c0c96 	mul	ip, r6, ip
  44db10:	e0c2ec92 	smull	lr, r2, r2, ip
  44db14:	e1a0cfcc 	asr	ip, ip, #31
  44db18:	e06c22c2 	rsb	r2, ip, r2, asr #5
  44db1c:	e0822006 	add	r2, r2, r6
  44db20:	eb000046 	bl	44dc40 <_ZN13WeaponManager7addAmmoEiiR11WeaponInfos>
  44db24:	e1a00008 	mov	r0, r8
  44db28:	ebfff07d 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44db2c:	e1a0100a 	mov	r1, sl
  44db30:	e1a02004 	mov	r2, r4
  44db34:	e280a02c 	add	sl, r0, #44	; 0x2c
  44db38:	e1a00005 	mov	r0, r5
  44db3c:	e794810a 	ldr	r8, [r4, sl, lsl #2]
  44db40:	ebfff696 	bl	44b5a0 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos>
  44db44:	e3580000 	cmp	r8, #0	; 0x0
  44db48:	e1a06000 	mov	r6, r0
  44db4c:	0a00001c 	beq	44dbc4 <_ZN13WeaponManager12pickupWeaponEiiP9Character+0x134>
  44db50:	e1a00008 	mov	r0, r8
  44db54:	ebfff0e1 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  44db58:	e3500000 	cmp	r0, #0	; 0x0
  44db5c:	0a00001f 	beq	44dbe0 <_ZN13WeaponManager12pickupWeaponEiiP9Character+0x150>
  44db60:	e794010a 	ldr	r0, [r4, sl, lsl #2]
  44db64:	ebfff06c 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44db68:	e1a02004 	mov	r2, r4
  44db6c:	e1a01000 	mov	r1, r0
  44db70:	e1a00005 	mov	r0, r5
  44db74:	ebffffac 	bl	44da2c <_ZN13WeaponManager12removeWeaponEiR11WeaponInfos>
  44db78:	e2507000 	subs	r7, r0, #0	; 0x0
  44db7c:	0a000015 	beq	44dbd8 <_ZN13WeaponManager12pickupWeaponEiiP9Character+0x148>
  44db80:	e3a03000 	mov	r3, #0	; 0x0
  44db84:	e587309c 	str	r3, [r7, #156]
  44db88:	ebfff0d4 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  44db8c:	e3500000 	cmp	r0, #0	; 0x0
  44db90:	0a00001f 	beq	44dc14 <_ZN13WeaponManager12pickupWeaponEiiP9Character+0x184>
  44db94:	e28d8004 	add	r8, sp, #4	; 0x4
  44db98:	e597a050 	ldr	sl, [r7, #80]
  44db9c:	e1a01009 	mov	r1, r9
  44dba0:	e1a00008 	mov	r0, r8
  44dba4:	e5993000 	ldr	r3, [r9]
  44dba8:	e1a0e00f 	mov	lr, pc
  44dbac:	e593f06c 	ldr	pc, [r3, #108]
  44dbb0:	e1a0000a 	mov	r0, sl
  44dbb4:	e1a01008 	mov	r1, r8
  44dbb8:	e597209c 	ldr	r2, [r7, #156]
  44dbbc:	e3a03001 	mov	r3, #1	; 0x1
  44dbc0:	eb00f2ec 	bl	48a778 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  44dbc4:	e1a00005 	mov	r0, r5
  44dbc8:	e1a01004 	mov	r1, r4
  44dbcc:	e1a02006 	mov	r2, r6
  44dbd0:	e3a03000 	mov	r3, #0	; 0x0
  44dbd4:	ebffff6e 	bl	44d994 <_ZN13WeaponManager9addWeaponER11WeaponInfosib>
  44dbd8:	e28dd010 	add	sp, sp, #16	; 0x10
  44dbdc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  44dbe0:	e1a00008 	mov	r0, r8
  44dbe4:	ebfff050 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44dbe8:	e1570000 	cmp	r7, r0
  44dbec:	1affffdb 	bne	44db60 <_ZN13WeaponManager12pickupWeaponEiiP9Character+0xd0>
  44dbf0:	e1a00008 	mov	r0, r8
  44dbf4:	ebfff048 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44dbf8:	e1a01006 	mov	r1, r6
  44dbfc:	e1a02000 	mov	r2, r0
  44dc00:	e1a00005 	mov	r0, r5
  44dc04:	ebfffb2d 	bl	44c8c0 <_ZN13WeaponManager12isBetterThanEii>
  44dc08:	e3500000 	cmp	r0, #0	; 0x0
  44dc0c:	1affffec 	bne	44dbc4 <_ZN13WeaponManager12pickupWeaponEiiP9Character+0x134>
  44dc10:	eafffff0 	b	44dbd8 <_ZN13WeaponManager12pickupWeaponEiiP9Character+0x148>
  44dc14:	e597309c 	ldr	r3, [r7, #156]
  44dc18:	e3530000 	cmp	r3, #0	; 0x0
  44dc1c:	1affffdc 	bne	44db94 <_ZN13WeaponManager12pickupWeaponEiiP9Character+0x104>
  44dc20:	e1a00007 	mov	r0, r7
  44dc24:	e1a01004 	mov	r1, r4
  44dc28:	ebffeeda 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  44dc2c:	e3500000 	cmp	r0, #0	; 0x0
  44dc30:	0affffe3 	beq	44dbc4 <_ZN13WeaponManager12pickupWeaponEiiP9Character+0x134>
  44dc34:	eaffffd6 	b	44db94 <_ZN13WeaponManager12pickupWeaponEiiP9Character+0x104>
  44dc38:	00a3b12c 	.word	0x00a3b12c
  44dc3c:	00a3c1a8 	.word	0x00a3c1a8
