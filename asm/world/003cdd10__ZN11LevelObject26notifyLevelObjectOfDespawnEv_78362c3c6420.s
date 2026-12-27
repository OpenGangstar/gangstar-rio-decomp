/* _ZN11LevelObject26notifyLevelObjectOfDespawnEv
 * LevelObject::notifyLevelObjectOfDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32908
 * Address: 0x003cdd10  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 32908
 * Status: analysis listing
 */

003cdd10 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv>:
  3cdd10:	e92d4070 	push	{r4, r5, r6, lr}
  3cdd14:	e3a01000 	mov	r1, #0	; 0x0
  3cdd18:	e1a04000 	mov	r4, r0
  3cdd1c:	e590000c 	ldr	r0, [r0, #12]
  3cdd20:	eb083fee 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3cdd24:	e2505000 	subs	r5, r0, #0	; 0x0
  3cdd28:	0a000007 	beq	3cdd4c <_ZN11LevelObject26notifyLevelObjectOfDespawnEv+0x3c>
  3cdd2c:	e5953000 	ldr	r3, [r5]
  3cdd30:	e1a00005 	mov	r0, r5
  3cdd34:	e1a01004 	mov	r1, r4
  3cdd38:	e1a0e00f 	mov	lr, pc
  3cdd3c:	e593f0e4 	ldr	pc, [r3, #228]
  3cdd40:	e5955014 	ldr	r5, [r5, #20]
  3cdd44:	e3550000 	cmp	r5, #0	; 0x0
  3cdd48:	1afffff7 	bne	3cdd2c <_ZN11LevelObject26notifyLevelObjectOfDespawnEv+0x1c>
  3cdd4c:	e594000c 	ldr	r0, [r4, #12]
  3cdd50:	e3a01002 	mov	r1, #2	; 0x2
  3cdd54:	eb083fe1 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3cdd58:	e2505000 	subs	r5, r0, #0	; 0x0
  3cdd5c:	0a000007 	beq	3cdd80 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv+0x70>
  3cdd60:	e5953000 	ldr	r3, [r5]
  3cdd64:	e1a00005 	mov	r0, r5
  3cdd68:	e1a01004 	mov	r1, r4
  3cdd6c:	e1a0e00f 	mov	lr, pc
  3cdd70:	e593f0e4 	ldr	pc, [r3, #228]
  3cdd74:	e5955014 	ldr	r5, [r5, #20]
  3cdd78:	e3550000 	cmp	r5, #0	; 0x0
  3cdd7c:	1afffff7 	bne	3cdd60 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv+0x50>
  3cdd80:	e594000c 	ldr	r0, [r4, #12]
  3cdd84:	e3a01004 	mov	r1, #4	; 0x4
  3cdd88:	eb083fd4 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3cdd8c:	e2505000 	subs	r5, r0, #0	; 0x0
  3cdd90:	0a000007 	beq	3cddb4 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv+0xa4>
  3cdd94:	e5953000 	ldr	r3, [r5]
  3cdd98:	e1a00005 	mov	r0, r5
  3cdd9c:	e1a01004 	mov	r1, r4
  3cdda0:	e1a0e00f 	mov	lr, pc
  3cdda4:	e593f0e4 	ldr	pc, [r3, #228]
  3cdda8:	e5955014 	ldr	r5, [r5, #20]
  3cddac:	e3550000 	cmp	r5, #0	; 0x0
  3cddb0:	1afffff7 	bne	3cdd94 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv+0x84>
  3cddb4:	e594000c 	ldr	r0, [r4, #12]
  3cddb8:	e3a01001 	mov	r1, #1	; 0x1
  3cddbc:	eb083fc7 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3cddc0:	e2505000 	subs	r5, r0, #0	; 0x0
  3cddc4:	0a000007 	beq	3cdde8 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv+0xd8>
  3cddc8:	e5953000 	ldr	r3, [r5]
  3cddcc:	e1a00005 	mov	r0, r5
  3cddd0:	e1a01004 	mov	r1, r4
  3cddd4:	e1a0e00f 	mov	lr, pc
  3cddd8:	e593f0e4 	ldr	pc, [r3, #228]
  3cdddc:	e5955014 	ldr	r5, [r5, #20]
  3cdde0:	e3550000 	cmp	r5, #0	; 0x0
  3cdde4:	1afffff7 	bne	3cddc8 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv+0xb8>
  3cdde8:	e594000c 	ldr	r0, [r4, #12]
  3cddec:	e3a01003 	mov	r1, #3	; 0x3
  3cddf0:	eb083fba 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3cddf4:	e2505000 	subs	r5, r0, #0	; 0x0
  3cddf8:	0a000007 	beq	3cde1c <_ZN11LevelObject26notifyLevelObjectOfDespawnEv+0x10c>
  3cddfc:	e5953000 	ldr	r3, [r5]
  3cde00:	e1a00005 	mov	r0, r5
  3cde04:	e1a01004 	mov	r1, r4
  3cde08:	e1a0e00f 	mov	lr, pc
  3cde0c:	e593f0e4 	ldr	pc, [r3, #228]
  3cde10:	e5955014 	ldr	r5, [r5, #20]
  3cde14:	e3550000 	cmp	r5, #0	; 0x0
  3cde18:	1afffff7 	bne	3cddfc <_ZN11LevelObject26notifyLevelObjectOfDespawnEv+0xec>
  3cde1c:	e59f3024 	ldr	r3, [pc, #36]	; 3cde48 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv+0x138>
  3cde20:	e1a01004 	mov	r1, r4
  3cde24:	e79f3003 	ldr	r3, [pc, r3]
  3cde28:	e5933000 	ldr	r3, [r3]
  3cde2c:	e1a00003 	mov	r0, r3
  3cde30:	e5933000 	ldr	r3, [r3]
  3cde34:	e1a0e00f 	mov	lr, pc
  3cde38:	e593f0e4 	ldr	pc, [r3, #228]
  3cde3c:	e1a00004 	mov	r0, r4
  3cde40:	e8bd4070 	pop	{r4, r5, r6, lr}
  3cde44:	ea02bceb 	b	47d1f8 <_ZN18SideMissionManager15notifyDespawnedEP11LevelObject>
  3cde48:	00abadc8 	.word	0x00abadc8
