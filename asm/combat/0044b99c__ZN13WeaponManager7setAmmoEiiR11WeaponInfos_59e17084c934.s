/* _ZN13WeaponManager7setAmmoEiiR11WeaponInfos
 * WeaponManager::setAmmo(int, int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33242
 * Address: 0x0044b99c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 33242
 * Status: analysis listing
 */

0044b99c <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos>:
  44b99c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44b9a0:	e1a04003 	mov	r4, r3
  44b9a4:	e1a06001 	mov	r6, r1
  44b9a8:	e1a01003 	mov	r1, r3
  44b9ac:	e1a07002 	mov	r7, r2
  44b9b0:	e1a05000 	mov	r5, r0
  44b9b4:	ebffffba 	bl	44b8a4 <_ZN13WeaponManager6decodeER11WeaponInfos>
  44b9b8:	e5d4312a 	ldrb	r3, [r4, #298]
  44b9bc:	e3530000 	cmp	r3, #0	; 0x0
  44b9c0:	1a000020 	bne	44ba48 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0xac>
  44b9c4:	e3560000 	cmp	r6, #0	; 0x0
  44b9c8:	ba00001e 	blt	44ba48 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0xac>
  44b9cc:	e1a01006 	mov	r1, r6
  44b9d0:	e1a00005 	mov	r0, r5
  44b9d4:	eb0006b3 	bl	44d4a8 <_ZN13WeaponManager25getWeaponTypeFromAmmoTypeEi>
  44b9d8:	e1a02004 	mov	r2, r4
  44b9dc:	e1a01000 	mov	r1, r0
  44b9e0:	e1a00005 	mov	r0, r5
  44b9e4:	eb00019f 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b9e8:	e5d4312a 	ldrb	r3, [r4, #298]
  44b9ec:	e3530000 	cmp	r3, #0	; 0x0
  44b9f0:	1a000018 	bne	44ba58 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0xbc>
  44b9f4:	e356000f 	cmp	r6, #15	; 0xf
  44b9f8:	0a000012 	beq	44ba48 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0xac>
  44b9fc:	e1a00005 	mov	r0, r5
  44ba00:	e1a01006 	mov	r1, r6
  44ba04:	eb0006a7 	bl	44d4a8 <_ZN13WeaponManager25getWeaponTypeFromAmmoTypeEi>
  44ba08:	e3700001 	cmn	r0, #1	; 0x1
  44ba0c:	0a00000b 	beq	44ba40 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0xa4>
  44ba10:	e1a01000 	mov	r1, r0
  44ba14:	e1a02004 	mov	r2, r4
  44ba18:	e1a00005 	mov	r0, r5
  44ba1c:	eb000191 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44ba20:	e2508000 	subs	r8, r0, #0	; 0x0
  44ba24:	0a000005 	beq	44ba40 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0xa4>
  44ba28:	ebfff8c3 	bl	449d3c <_ZNK6Weapon10getMaxAmmoEv>
  44ba2c:	e5983090 	ldr	r3, [r8, #144]
  44ba30:	e0800003 	add	r0, r0, r3
  44ba34:	e3700001 	cmn	r0, #1	; 0x1
  44ba38:	11570000 	cmpne	r7, r0
  44ba3c:	c0807003 	addgt	r7, r0, r3
  44ba40:	e2866032 	add	r6, r6, #50	; 0x32
  44ba44:	e7847106 	str	r7, [r4, r6, lsl #2]
  44ba48:	e1a00005 	mov	r0, r5
  44ba4c:	e1a01004 	mov	r1, r4
  44ba50:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  44ba54:	eaffffa0 	b	44b8dc <_ZN13WeaponManager6encodeER11WeaponInfos>
  44ba58:	e2863032 	add	r3, r6, #50	; 0x32
  44ba5c:	e7943103 	ldr	r3, [r4, r3, lsl #2]
  44ba60:	e1530007 	cmp	r3, r7
  44ba64:	aafffff7 	bge	44ba48 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0xac>
  44ba68:	e356000f 	cmp	r6, #15	; 0xf
  44ba6c:	1affffe2 	bne	44b9fc <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0x60>
  44ba70:	eafffff4 	b	44ba48 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0xac>
