/* _ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii
 * WeaponManager::nextWeaponIndex(Character&, WeaponInfos&, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4653
 * Address: 0x0044bca8  Size: 0x2f4
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 4653
 * Status: analysis listing
 */

0044bca8 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii>:
  44bca8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  44bcac:	e1a04002 	mov	r4, r2
  44bcb0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  44bcb4:	e3a02000 	mov	r2, #0	; 0x0
  44bcb8:	e1a05000 	mov	r5, r0
  44bcbc:	e5842130 	str	r2, [r4, #304]
  44bcc0:	e1a00001 	mov	r0, r1
  44bcc4:	e1a0b001 	mov	fp, r1
  44bcc8:	e1a08003 	mov	r8, r3
  44bccc:	e59d6030 	ldr	r6, [sp, #48]
  44bcd0:	eb047c0b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  44bcd4:	e59f92b4 	ldr	r9, [pc, #692]	; 44bf90 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x2e8>
  44bcd8:	e08f9009 	add	r9, pc, r9
  44bcdc:	e3500000 	cmp	r0, #0	; 0x0
  44bce0:	1a00008b 	bne	44bf14 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x26c>
  44bce4:	e5d43128 	ldrb	r3, [r4, #296]
  44bce8:	e3530000 	cmp	r3, #0	; 0x0
  44bcec:	1a000067 	bne	44be90 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x1e8>
  44bcf0:	e3560000 	cmp	r6, #0	; 0x0
  44bcf4:	ba0000a2 	blt	44bf84 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x2dc>
  44bcf8:	e1a02004 	mov	r2, r4
  44bcfc:	e1a01006 	mov	r1, r6
  44bd00:	e1a00005 	mov	r0, r5
  44bd04:	eb0000d7 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bd08:	ebfff805 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44bd0c:	e5d43128 	ldrb	r3, [r4, #296]
  44bd10:	e1a02003 	mov	r2, r3
  44bd14:	e1a07000 	mov	r7, r0
  44bd18:	e59f1274 	ldr	r1, [pc, #628]	; 44bf94 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x2ec>
  44bd1c:	e3520000 	cmp	r2, #0	; 0x0
  44bd20:	e1a06007 	mov	r6, r7
  44bd24:	e0866008 	add	r6, r6, r8
  44bd28:	e58d1004 	str	r1, [sp, #4]
  44bd2c:	0a000012 	beq	44bd7c <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0xd4>
  44bd30:	e356002b 	cmp	r6, #43	; 0x2b
  44bd34:	c3a06001 	movgt	r6, #1	; 0x1
  44bd38:	ca000001 	bgt	44bd44 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x9c>
  44bd3c:	e3560000 	cmp	r6, #0	; 0x0
  44bd40:	d3a0602b 	movle	r6, #43	; 0x2b
  44bd44:	e1a01006 	mov	r1, r6
  44bd48:	e1a02004 	mov	r2, r4
  44bd4c:	e1a00005 	mov	r0, r5
  44bd50:	eb0000c4 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bd54:	ebfff817 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44bd58:	e3500000 	cmp	r0, #0	; 0x0
  44bd5c:	0a000020 	beq	44bde4 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x13c>
  44bd60:	e5d43128 	ldrb	r3, [r4, #296]
  44bd64:	e1570006 	cmp	r7, r6
  44bd68:	0a000029 	beq	44be14 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x16c>
  44bd6c:	e1a02003 	mov	r2, r3
  44bd70:	e0866008 	add	r6, r6, r8
  44bd74:	e3520000 	cmp	r2, #0	; 0x0
  44bd78:	1affffec 	bne	44bd30 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x88>
  44bd7c:	e3560005 	cmp	r6, #5	; 0x5
  44bd80:	c1a06002 	movgt	r6, r2
  44bd84:	ca000001 	bgt	44bd90 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0xe8>
  44bd88:	e3560000 	cmp	r6, #0	; 0x0
  44bd8c:	b3a06005 	movlt	r6, #5	; 0x5
  44bd90:	e286a02c 	add	sl, r6, #44	; 0x2c
  44bd94:	e794010a 	ldr	r0, [r4, sl, lsl #2]
  44bd98:	e3500000 	cmp	r0, #0	; 0x0
  44bd9c:	0afffff0 	beq	44bd64 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0xbc>
  44bda0:	ebfff804 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44bda4:	e3500000 	cmp	r0, #0	; 0x0
  44bda8:	1affffec 	bne	44bd60 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0xb8>
  44bdac:	e59d2004 	ldr	r2, [sp, #4]
  44bdb0:	e7993002 	ldr	r3, [r9, r2]
  44bdb4:	e5d33000 	ldrb	r3, [r3]
  44bdb8:	e3530000 	cmp	r3, #0	; 0x0
  44bdbc:	0a00004f 	beq	44bf00 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x258>
  44bdc0:	e1a00005 	mov	r0, r5
  44bdc4:	e1a0100b 	mov	r1, fp
  44bdc8:	e794210a 	ldr	r2, [r4, sl, lsl #2]
  44bdcc:	eb0002bf 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44bdd0:	e3500000 	cmp	r0, #0	; 0x0
  44bdd4:	0a000032 	beq	44bea4 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x1fc>
  44bdd8:	e3a03000 	mov	r3, #0	; 0x0
  44bddc:	e5843130 	str	r3, [r4, #304]
  44bde0:	ea000009 	b	44be0c <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x164>
  44bde4:	e1a01006 	mov	r1, r6
  44bde8:	e1a02004 	mov	r2, r4
  44bdec:	e1a00005 	mov	r0, r5
  44bdf0:	eb00009c 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bdf4:	e1a0100b 	mov	r1, fp
  44bdf8:	e1a02000 	mov	r2, r0
  44bdfc:	e1a00005 	mov	r0, r5
  44be00:	eb0002b2 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44be04:	e3500000 	cmp	r0, #0	; 0x0
  44be08:	0affffd4 	beq	44bd60 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0xb8>
  44be0c:	e5d43128 	ldrb	r3, [r4, #296]
  44be10:	e1a07006 	mov	r7, r6
  44be14:	e3530000 	cmp	r3, #0	; 0x0
  44be18:	1a00004a 	bne	44bf48 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x2a0>
  44be1c:	e5940130 	ldr	r0, [r4, #304]
  44be20:	e3500000 	cmp	r0, #0	; 0x0
  44be24:	03e06000 	mvneq	r6, #0	; 0x0
  44be28:	0a000001 	beq	44be34 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x18c>
  44be2c:	ebfff7ba 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44be30:	e1a06000 	mov	r6, r0
  44be34:	e287702c 	add	r7, r7, #44	; 0x2c
  44be38:	e7942107 	ldr	r2, [r4, r7, lsl #2]
  44be3c:	e3520000 	cmp	r2, #0	; 0x0
  44be40:	0a000007 	beq	44be64 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x1bc>
  44be44:	e1a00005 	mov	r0, r5
  44be48:	e1a0100b 	mov	r1, fp
  44be4c:	eb00029f 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44be50:	e3500000 	cmp	r0, #0	; 0x0
  44be54:	0a000002 	beq	44be64 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x1bc>
  44be58:	e7940107 	ldr	r0, [r4, r7, lsl #2]
  44be5c:	ebfff7ae 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44be60:	e1a06000 	mov	r6, r0
  44be64:	e3760001 	cmn	r6, #1	; 0x1
  44be68:	0a000041 	beq	44bf74 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x2cc>
  44be6c:	e5d43129 	ldrb	r3, [r4, #297]
  44be70:	e3530000 	cmp	r3, #0	; 0x0
  44be74:	1a000002 	bne	44be84 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x1dc>
  44be78:	e3560001 	cmp	r6, #1	; 0x1
  44be7c:	13a03001 	movne	r3, #1	; 0x1
  44be80:	15c43129 	strbne	r3, [r4, #297]
  44be84:	e1a00006 	mov	r0, r6
  44be88:	e28dd00c 	add	sp, sp, #12	; 0xc
  44be8c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  44be90:	e3560000 	cmp	r6, #0	; 0x0
  44be94:	e3a02001 	mov	r2, #1	; 0x1
  44be98:	a1a07006 	movge	r7, r6
  44be9c:	b5947124 	ldrlt	r7, [r4, #292]
  44bea0:	eaffff9c 	b	44bd18 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x70>
  44bea4:	e794010a 	ldr	r0, [r4, sl, lsl #2]
  44bea8:	ebfff7c9 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  44beac:	e3500000 	cmp	r0, #0	; 0x0
  44beb0:	0affffaa 	beq	44bd60 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0xb8>
  44beb4:	e794310a 	ldr	r3, [r4, sl, lsl #2]
  44beb8:	e1a02004 	mov	r2, r4
  44bebc:	e1a00005 	mov	r0, r5
  44bec0:	e593a150 	ldr	sl, [r3, #336]
  44bec4:	e1a0100a 	mov	r1, sl
  44bec8:	eb000066 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44becc:	e1a0100b 	mov	r1, fp
  44bed0:	e1a02000 	mov	r2, r0
  44bed4:	e1a00005 	mov	r0, r5
  44bed8:	eb00027c 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44bedc:	e3500000 	cmp	r0, #0	; 0x0
  44bee0:	0affff9e 	beq	44bd60 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0xb8>
  44bee4:	e1a0100a 	mov	r1, sl
  44bee8:	e1a00005 	mov	r0, r5
  44beec:	e1a02004 	mov	r2, r4
  44bef0:	eb00005c 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bef4:	e5d43128 	ldrb	r3, [r4, #296]
  44bef8:	e5840130 	str	r0, [r4, #304]
  44befc:	eaffff98 	b	44bd64 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0xbc>
  44bf00:	e794010a 	ldr	r0, [r4, sl, lsl #2]
  44bf04:	ebfff803 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  44bf08:	e3500000 	cmp	r0, #0	; 0x0
  44bf0c:	0affffab 	beq	44bdc0 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x118>
  44bf10:	eaffff92 	b	44bd60 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0xb8>
  44bf14:	e59f307c 	ldr	r3, [pc, #124]	; 44bf98 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x2f0>
  44bf18:	e7993003 	ldr	r3, [r9, r3]
  44bf1c:	e5933000 	ldr	r3, [r3]
  44bf20:	e1a00003 	mov	r0, r3
  44bf24:	e5933000 	ldr	r3, [r3]
  44bf28:	e1a0e00f 	mov	lr, pc
  44bf2c:	e593f140 	ldr	pc, [r3, #320]
  44bf30:	e3500000 	cmp	r0, #0	; 0x0
  44bf34:	0affff6a 	beq	44bce4 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x3c>
  44bf38:	e5903364 	ldr	r3, [r0, #868]
  44bf3c:	e3530000 	cmp	r3, #0	; 0x0
  44bf40:	1affffcf 	bne	44be84 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x1dc>
  44bf44:	eaffff66 	b	44bce4 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x3c>
  44bf48:	e1a01007 	mov	r1, r7
  44bf4c:	e1a02004 	mov	r2, r4
  44bf50:	e1a00005 	mov	r0, r5
  44bf54:	eb000043 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bf58:	e1a0100b 	mov	r1, fp
  44bf5c:	e1a02000 	mov	r2, r0
  44bf60:	e1a00005 	mov	r0, r5
  44bf64:	eb000259 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44bf68:	e3500000 	cmp	r0, #0	; 0x0
  44bf6c:	11a06007 	movne	r6, r7
  44bf70:	1affffbd 	bne	44be6c <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x1c4>
  44bf74:	e3a03000 	mov	r3, #0	; 0x0
  44bf78:	e3e06000 	mvn	r6, #0	; 0x0
  44bf7c:	e5c43129 	strb	r3, [r4, #297]
  44bf80:	eaffffbf 	b	44be84 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x1dc>
  44bf84:	e5947124 	ldr	r7, [r4, #292]
  44bf88:	e1a02003 	mov	r2, r3
  44bf8c:	eaffff61 	b	44bd18 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii+0x70>
  44bf90:	00a397cc 	.word	0x00a397cc
  44bf94:	000045fc 	.word	0x000045fc
  44bf98:	00003748 	.word	0x00003748
