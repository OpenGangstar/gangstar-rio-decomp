/* _ZN9Character11setAttackedEP11LevelObjectb
 * Character::setAttacked(LevelObject*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18456
 * Address: 0x0057b968  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 18456
 * Status: analysis listing
 */

0057b968 <_ZN9Character11setAttackedEP11LevelObjectb>:
  57b968:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  57b96c:	e2515000 	subs	r5, r1, #0	; 0x0
  57b970:	e24dd00c 	sub	sp, sp, #12	; 0xc
  57b974:	e1a04000 	mov	r4, r0
  57b978:	0a000013 	beq	57b9cc <_ZN9Character11setAttackedEP11LevelObjectb+0x64>
  57b97c:	e595304c 	ldr	r3, [r5, #76]
  57b980:	e3a06002 	mov	r6, #2	; 0x2
  57b984:	e3a07000 	mov	r7, #0	; 0x0
  57b988:	e1c381d8 	ldrd	r8, [r3, #24]
  57b98c:	e0080006 	and	r0, r8, r6
  57b990:	e0091007 	and	r1, r9, r7
  57b994:	e190c001 	orrs	ip, r0, r1
  57b998:	0a00000f 	beq	57b9dc <_ZN9Character11setAttackedEP11LevelObjectb+0x74>
  57b99c:	e3550000 	cmp	r5, #0	; 0x0
  57b9a0:	0a000009 	beq	57b9cc <_ZN9Character11setAttackedEP11LevelObjectb+0x64>
  57b9a4:	e3520000 	cmp	r2, #0	; 0x0
  57b9a8:	1a000014 	bne	57ba00 <_ZN9Character11setAttackedEP11LevelObjectb+0x98>
  57b9ac:	e3a03001 	mov	r3, #1	; 0x1
  57b9b0:	ea000006 	b	57b9d0 <_ZN9Character11setAttackedEP11LevelObjectb+0x68>
  57b9b4:	e3a0a008 	mov	sl, #8	; 0x8
  57b9b8:	e3a0b000 	mov	fp, #0	; 0x0
  57b9bc:	e008000a 	and	r0, r8, sl
  57b9c0:	e009100b 	and	r1, r9, fp
  57b9c4:	e1903001 	orrs	r3, r0, r1
  57b9c8:	1a000018 	bne	57ba30 <_ZN9Character11setAttackedEP11LevelObjectb+0xc8>
  57b9cc:	e3a03000 	mov	r3, #0	; 0x0
  57b9d0:	e5c4361d 	strb	r3, [r4, #1565]
  57b9d4:	e28dd00c 	add	sp, sp, #12	; 0xc
  57b9d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  57b9dc:	e5d33020 	ldrb	r3, [r3, #32]
  57b9e0:	e3530000 	cmp	r3, #0	; 0x0
  57b9e4:	0afffff2 	beq	57b9b4 <_ZN9Character11setAttackedEP11LevelObjectb+0x4c>
  57b9e8:	e59537d0 	ldr	r3, [r5, #2000]
  57b9ec:	e3530000 	cmp	r3, #0	; 0x0
  57b9f0:	dafffff5 	ble	57b9cc <_ZN9Character11setAttackedEP11LevelObjectb+0x64>
  57b9f4:	e59537dc 	ldr	r3, [r5, #2012]
  57b9f8:	e5935000 	ldr	r5, [r3]
  57b9fc:	eaffffe6 	b	57b99c <_ZN9Character11setAttackedEP11LevelObjectb+0x34>
  57ba00:	e59f3094 	ldr	r3, [pc, #148]	; 57ba9c <_ZN9Character11setAttackedEP11LevelObjectb+0x134>
  57ba04:	e79f6003 	ldr	r6, [pc, r3]
  57ba08:	e5960000 	ldr	r0, [r6]
  57ba0c:	e3500000 	cmp	r0, #0	; 0x0
  57ba10:	0a000014 	beq	57ba68 <_ZN9Character11setAttackedEP11LevelObjectb+0x100>
  57ba14:	e59528d0 	ldr	r2, [r5, #2256]
  57ba18:	e59418d0 	ldr	r1, [r4, #2256]
  57ba1c:	ebfc39bf 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  57ba20:	e3500000 	cmp	r0, #0	; 0x0
  57ba24:	1affffe8 	bne	57b9cc <_ZN9Character11setAttackedEP11LevelObjectb+0x64>
  57ba28:	e3a03001 	mov	r3, #1	; 0x1
  57ba2c:	eaffffe7 	b	57b9d0 <_ZN9Character11setAttackedEP11LevelObjectb+0x68>
  57ba30:	e5953000 	ldr	r3, [r5]
  57ba34:	e1a00005 	mov	r0, r5
  57ba38:	e58d2004 	str	r2, [sp, #4]
  57ba3c:	e1a0e00f 	mov	lr, pc
  57ba40:	e593f124 	ldr	pc, [r3, #292]
  57ba44:	e595304c 	ldr	r3, [r5, #76]
  57ba48:	e59d2004 	ldr	r2, [sp, #4]
  57ba4c:	e1c3a1d8 	ldrd	sl, [r3, #24]
  57ba50:	e00a8006 	and	r8, sl, r6
  57ba54:	e00b9007 	and	r9, fp, r7
  57ba58:	e198c009 	orrs	ip, r8, r9
  57ba5c:	0affffda 	beq	57b9cc <_ZN9Character11setAttackedEP11LevelObjectb+0x64>
  57ba60:	e1a05000 	mov	r5, r0
  57ba64:	eaffffcc 	b	57b99c <_ZN9Character11setAttackedEP11LevelObjectb+0x34>
  57ba68:	e59f1030 	ldr	r1, [pc, #48]	; 57baa0 <_ZN9Character11setAttackedEP11LevelObjectb+0x138>
  57ba6c:	e3a00001 	mov	r0, #1	; 0x1
  57ba70:	e3a02036 	mov	r2, #54	; 0x36
  57ba74:	e1a03000 	mov	r3, r0
  57ba78:	e08f1001 	add	r1, pc, r1
  57ba7c:	ebf8420a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57ba80:	e1a07000 	mov	r7, r0
  57ba84:	ebfc38a7 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  57ba88:	e1a00007 	mov	r0, r7
  57ba8c:	e5867000 	str	r7, [r6]
  57ba90:	ebfc38a7 	bl	489d34 <_ZN15FactionsManager4initEv>
  57ba94:	e5960000 	ldr	r0, [r6]
  57ba98:	eaffffdd 	b	57ba14 <_ZN9Character11setAttackedEP11LevelObjectb+0xac>
  57ba9c:	0090c984 	.word	0x0090c984
  57baa0:	007ae490 	.word	0x007ae490
