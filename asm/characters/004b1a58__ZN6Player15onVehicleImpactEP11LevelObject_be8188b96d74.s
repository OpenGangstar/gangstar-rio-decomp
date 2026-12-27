/* _ZN6Player15onVehicleImpactEP11LevelObject
 * Player::onVehicleImpact(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35485
 * Address: 0x004b1a58  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 35485
 * Status: analysis listing
 */

004b1a58 <_ZN6Player15onVehicleImpactEP11LevelObject>:
  4b1a58:	e59f3138 	ldr	r3, [pc, #312]	; 4b1b98 <_ZN6Player15onVehicleImpactEP11LevelObject+0x140>
  4b1a5c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b1a60:	e79f6003 	ldr	r6, [pc, r3]
  4b1a64:	e1a05000 	mov	r5, r0
  4b1a68:	e1a04001 	mov	r4, r1
  4b1a6c:	e5967000 	ldr	r7, [r6]
  4b1a70:	e3570000 	cmp	r7, #0	; 0x0
  4b1a74:	0a000034 	beq	4b1b4c <_ZN6Player15onVehicleImpactEP11LevelObject+0xf4>
  4b1a78:	e1a00007 	mov	r0, r7
  4b1a7c:	e1a01004 	mov	r1, r4
  4b1a80:	ebfe8055 	bl	451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>
  4b1a84:	e3500000 	cmp	r0, #0	; 0x0
  4b1a88:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b1a8c:	e594304c 	ldr	r3, [r4, #76]
  4b1a90:	e3a00002 	mov	r0, #2	; 0x2
  4b1a94:	e3a01000 	mov	r1, #0	; 0x0
  4b1a98:	e1c381d8 	ldrd	r8, [r3, #24]
  4b1a9c:	e0086000 	and	r6, r8, r0
  4b1aa0:	e0097001 	and	r7, r9, r1
  4b1aa4:	e1966007 	orrs	r6, r6, r7
  4b1aa8:	1a000015 	bne	4b1b04 <_ZN6Player15onVehicleImpactEP11LevelObject+0xac>
  4b1aac:	e5d33020 	ldrb	r3, [r3, #32]
  4b1ab0:	e3530000 	cmp	r3, #0	; 0x0
  4b1ab4:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b1ab8:	e59437d0 	ldr	r3, [r4, #2000]
  4b1abc:	e3530000 	cmp	r3, #0	; 0x0
  4b1ac0:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b1ac4:	e1a01006 	mov	r1, r6
  4b1ac8:	e1a00004 	mov	r0, r4
  4b1acc:	eb05b8c5 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  4b1ad0:	e1a01006 	mov	r1, r6
  4b1ad4:	e2866001 	add	r6, r6, #1	; 0x1
  4b1ad8:	e3500000 	cmp	r0, #0	; 0x0
  4b1adc:	e1a00004 	mov	r0, r4
  4b1ae0:	0a000003 	beq	4b1af4 <_ZN6Player15onVehicleImpactEP11LevelObject+0x9c>
  4b1ae4:	eb05b8bf 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  4b1ae8:	e1a01000 	mov	r1, r0
  4b1aec:	e1a00005 	mov	r0, r5
  4b1af0:	ebffffd8 	bl	4b1a58 <_ZN6Player15onVehicleImpactEP11LevelObject>
  4b1af4:	e59437d0 	ldr	r3, [r4, #2000]
  4b1af8:	e1560003 	cmp	r6, r3
  4b1afc:	bafffff0 	blt	4b1ac4 <_ZN6Player15onVehicleImpactEP11LevelObject+0x6c>
  4b1b00:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b1b04:	e5942050 	ldr	r2, [r4, #80]
  4b1b08:	e59f308c 	ldr	r3, [pc, #140]	; 4b1b9c <_ZN6Player15onVehicleImpactEP11LevelObject+0x144>
  4b1b0c:	e79f3003 	ldr	r3, [pc, r3]
  4b1b10:	e1a01302 	lsl	r1, r2, #6
  4b1b14:	e5933010 	ldr	r3, [r3, #16]
  4b1b18:	e0412182 	sub	r2, r1, r2, lsl #3
  4b1b1c:	e0833002 	add	r3, r3, r2
  4b1b20:	e5932028 	ldr	r2, [r3, #40]
  4b1b24:	e5933024 	ldr	r3, [r3, #36]
  4b1b28:	e1530002 	cmp	r3, r2
  4b1b2c:	0a000015 	beq	4b1b88 <_ZN6Player15onVehicleImpactEP11LevelObject+0x130>
  4b1b30:	e5933000 	ldr	r3, [r3]
  4b1b34:	e3530000 	cmp	r3, #0	; 0x0
  4b1b38:	ba000012 	blt	4b1b88 <_ZN6Player15onVehicleImpactEP11LevelObject+0x130>
  4b1b3c:	ebfb7d08 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b1b40:	e3a01008 	mov	r1, #8	; 0x8
  4b1b44:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b1b48:	eafe7f08 	b	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b1b4c:	e59f104c 	ldr	r1, [pc, #76]	; 4b1ba0 <_ZN6Player15onVehicleImpactEP11LevelObject+0x148>
  4b1b50:	e3a02085 	mov	r2, #133	; 0x85
  4b1b54:	e3a03001 	mov	r3, #1	; 0x1
  4b1b58:	e3a00080 	mov	r0, #128	; 0x80
  4b1b5c:	e08f1001 	add	r1, pc, r1
  4b1b60:	ebfb69d1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b1b64:	e1a07000 	mov	r7, r0
  4b1b68:	ebfe7cc8 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  4b1b6c:	e5867000 	str	r7, [r6]
  4b1b70:	e1a00007 	mov	r0, r7
  4b1b74:	e1a01004 	mov	r1, r4
  4b1b78:	ebfe8017 	bl	451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>
  4b1b7c:	e3500000 	cmp	r0, #0	; 0x0
  4b1b80:	1affffc1 	bne	4b1a8c <_ZN6Player15onVehicleImpactEP11LevelObject+0x34>
  4b1b84:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b1b88:	ebfb7cf5 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b1b8c:	e3a01006 	mov	r1, #6	; 0x6
  4b1b90:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b1b94:	eafe7ef5 	b	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b1b98:	009d6698 	.word	0x009d6698
  4b1b9c:	009d6f98 	.word	0x009d6f98
  4b1ba0:	00878408 	.word	0x00878408
