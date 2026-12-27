/* _ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif
 * GameObjectManager::SetInteraction(LevelObject*, int, int, int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10964
 * Address: 0x005dec60  Size: 0x31c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 10964
 * Status: analysis listing
 */

005dec60 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif>:
  5dec60:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5dec64:	e1a06000 	mov	r6, r0
  5dec68:	e1a05001 	mov	r5, r1
  5dec6c:	e59000ac 	ldr	r0, [r0, #172]
  5dec70:	e59610a8 	ldr	r1, [r6, #168]
  5dec74:	e1a09003 	mov	r9, r3
  5dec78:	e1a08002 	mov	r8, r2
  5dec7c:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5dec80:	e0613000 	rsb	r3, r1, r0
  5dec84:	e1a031c3 	asr	r3, r3, #3
  5dec88:	e0832103 	add	r2, r3, r3, lsl #2
  5dec8c:	e0822202 	add	r2, r2, r2, lsl #4
  5dec90:	e0822402 	add	r2, r2, r2, lsl #8
  5dec94:	e0822802 	add	r2, r2, r2, lsl #16
  5dec98:	e0932082 	adds	r2, r3, r2, lsl #1
  5dec9c:	0a000018 	beq	5ded04 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0xa4>
  5deca0:	e3a0c000 	mov	ip, #0	; 0x0
  5deca4:	e286b0a8 	add	fp, r6, #168	; 0xa8
  5deca8:	e1a03001 	mov	r3, r1
  5decac:	e1a0400c 	mov	r4, ip
  5decb0:	e28da030 	add	sl, sp, #48	; 0x30
  5decb4:	e28d7038 	add	r7, sp, #56	; 0x38
  5decb8:	e58d7014 	str	r7, [sp, #20]
  5decbc:	e08cc08c 	add	ip, ip, ip, lsl #1
  5decc0:	e793718c 	ldr	r7, [r3, ip, lsl #3]
  5decc4:	e083c18c 	add	ip, r3, ip, lsl #3
  5decc8:	e1570005 	cmp	r7, r5
  5deccc:	11a03001 	movne	r3, r1
  5decd0:	0a000028 	beq	5ded78 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x118>
  5decd4:	e0632000 	rsb	r2, r3, r0
  5decd8:	e2844001 	add	r4, r4, #1	; 0x1
  5decdc:	e1a01003 	mov	r1, r3
  5dece0:	e1a0c004 	mov	ip, r4
  5dece4:	e1a021c2 	asr	r2, r2, #3
  5dece8:	e0827102 	add	r7, r2, r2, lsl #2
  5decec:	e0877207 	add	r7, r7, r7, lsl #4
  5decf0:	e0877407 	add	r7, r7, r7, lsl #8
  5decf4:	e0877807 	add	r7, r7, r7, lsl #16
  5decf8:	e0822087 	add	r2, r2, r7, lsl #1
  5decfc:	e1540002 	cmp	r4, r2
  5ded00:	3affffed 	bcc	5decbc <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x5c>
  5ded04:	e3580000 	cmp	r8, #0	; 0x0
  5ded08:	ba000018 	blt	5ded70 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x110>
  5ded0c:	e59dc070 	ldr	ip, [sp, #112]
  5ded10:	e28d4018 	add	r4, sp, #24	; 0x18
  5ded14:	e1a01005 	mov	r1, r5
  5ded18:	e1a02008 	mov	r2, r8
  5ded1c:	e1a03009 	mov	r3, r9
  5ded20:	e1a00004 	mov	r0, r4
  5ded24:	e58dc000 	str	ip, [sp]
  5ded28:	eddd7a1e 	flds	s15, [sp, #120]
  5ded2c:	e59dc074 	ldr	ip, [sp, #116]
  5ded30:	edcd7a02 	fsts	s15, [sp, #8]
  5ded34:	e58dc004 	str	ip, [sp, #4]
  5ded38:	ebffe9bd 	bl	5d9434 <_ZN11InteractionC1EP11LevelObjectiiiif>
  5ded3c:	e59650ac 	ldr	r5, [r6, #172]
  5ded40:	e59670b0 	ldr	r7, [r6, #176]
  5ded44:	e1550007 	cmp	r5, r7
  5ded48:	0a000029 	beq	5dedf4 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x194>
  5ded4c:	e3550000 	cmp	r5, #0	; 0x0
  5ded50:	0a000004 	beq	5ded68 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x108>
  5ded54:	e8b4000f 	ldm	r4!, {r0, r1, r2, r3}
  5ded58:	e8a5000f 	stmia	r5!, {r0, r1, r2, r3}
  5ded5c:	e8940003 	ldm	r4, {r0, r1}
  5ded60:	e8850003 	stm	r5, {r0, r1}
  5ded64:	e59650ac 	ldr	r5, [r6, #172]
  5ded68:	e2855018 	add	r5, r5, #24	; 0x18
  5ded6c:	e58650ac 	str	r5, [r6, #172]
  5ded70:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5ded74:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5ded78:	e2422001 	sub	r2, r2, #1	; 0x1
  5ded7c:	e2444001 	sub	r4, r4, #1	; 0x1
  5ded80:	e0822082 	add	r2, r2, r2, lsl #1
  5ded84:	e083e182 	add	lr, r3, r2, lsl #3
  5ded88:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  5ded8c:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  5ded90:	e89e0003 	ldm	lr, {r0, r1}
  5ded94:	e88c0003 	stm	ip, {r0, r1}
  5ded98:	e1a0000a 	mov	r0, sl
  5ded9c:	e59620ac 	ldr	r2, [r6, #172]
  5deda0:	e59630a8 	ldr	r3, [r6, #168]
  5deda4:	e0633002 	rsb	r3, r3, r2
  5deda8:	e1a031c3 	asr	r3, r3, #3
  5dedac:	e0837103 	add	r7, r3, r3, lsl #2
  5dedb0:	e0877207 	add	r7, r7, r7, lsl #4
  5dedb4:	e0877407 	add	r7, r7, r7, lsl #8
  5dedb8:	e0877807 	add	r7, r7, r7, lsl #16
  5dedbc:	e0837087 	add	r7, r3, r7, lsl #1
  5dedc0:	ebffe989 	bl	5d93ec <_ZN11InteractionC1Ev>
  5dedc4:	e59dc014 	ldr	ip, [sp, #20]
  5dedc8:	e2477001 	sub	r7, r7, #1	; 0x1
  5dedcc:	e89c000f 	ldm	ip, {r0, r1, r2, r3}
  5dedd0:	e1a0c00d 	mov	ip, sp
  5dedd4:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  5dedd8:	e1a0000b 	mov	r0, fp
  5deddc:	e89a000c 	ldm	sl, {r2, r3}
  5dede0:	e1a01007 	mov	r1, r7
  5dede4:	eb000578 	bl	5e03cc <_ZNSt6vectorI11Interaction13GameAllocatorIS0_EE6resizeEjS0_>
  5dede8:	e59630a8 	ldr	r3, [r6, #168]
  5dedec:	e59600ac 	ldr	r0, [r6, #172]
  5dedf0:	eaffffb7 	b	5decd4 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x74>
  5dedf4:	e59f217c 	ldr	r2, [pc, #380]	; 5def78 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x318>
  5dedf8:	e28600a8 	add	r0, r6, #168	; 0xa8
  5dedfc:	e3a01001 	mov	r1, #1	; 0x1
  5dee00:	e08f2002 	add	r2, pc, r2
  5dee04:	eb000a86 	bl	5e1824 <_ZNKSt6vectorI11Interaction13GameAllocatorIS0_EE12_M_check_lenEjPKc>
  5dee08:	e59620a8 	ldr	r2, [r6, #168]
  5dee0c:	e30a3aab 	movw	r3, #43691	; 0xaaab
  5dee10:	e0622005 	rsb	r2, r2, r5
  5dee14:	e34a3aaa 	movt	r3, #43690	; 0xaaaa
  5dee18:	e1a021c2 	asr	r2, r2, #3
  5dee1c:	e0090293 	mul	r9, r3, r2
  5dee20:	e250a000 	subs	sl, r0, #0	; 0x0
  5dee24:	01a0800a 	moveq	r8, sl
  5dee28:	1a00004d 	bne	5def64 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x304>
  5dee2c:	e3a03018 	mov	r3, #24	; 0x18
  5dee30:	e03c8993 	mlas	ip, r3, r9, r8
  5dee34:	18b4000f 	ldmne	r4!, {r0, r1, r2, r3}
  5dee38:	18ac000f 	stmiane	ip!, {r0, r1, r2, r3}
  5dee3c:	18940003 	ldmne	r4, {r0, r1}
  5dee40:	11a0300c 	movne	r3, ip
  5dee44:	18830003 	stmne	r3, {r0, r1}
  5dee48:	e59690a8 	ldr	r9, [r6, #168]
  5dee4c:	e1550009 	cmp	r5, r9
  5dee50:	01a0c008 	moveq	ip, r8
  5dee54:	0a000017 	beq	5deeb8 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x258>
  5dee58:	e2892018 	add	r2, r9, #24	; 0x18
  5dee5c:	e30a3aab 	movw	r3, #43691	; 0xaaab
  5dee60:	e0622007 	rsb	r2, r2, r7
  5dee64:	e3403aaa 	movt	r3, #2730	; 0xaaa
  5dee68:	e3a0b018 	mov	fp, #24	; 0x18
  5dee6c:	e3a0c000 	mov	ip, #0	; 0x0
  5dee70:	e1a021a2 	lsr	r2, r2, #3
  5dee74:	e1a07005 	mov	r7, r5
  5dee78:	e0030293 	mul	r3, r3, r2
  5dee7c:	e3c3320e 	bic	r3, r3, #-536870912	; 0xe0000000
  5dee80:	e2833001 	add	r3, r3, #1	; 0x1
  5dee84:	e00b039b 	mul	fp, fp, r3
  5dee88:	e098500c 	adds	r5, r8, ip
  5dee8c:	e089400c 	add	r4, r9, ip
  5dee90:	e28cc018 	add	ip, ip, #24	; 0x18
  5dee94:	18b4000f 	ldmne	r4!, {r0, r1, r2, r3}
  5dee98:	18a5000f 	stmiane	r5!, {r0, r1, r2, r3}
  5dee9c:	18940003 	ldmne	r4, {r0, r1}
  5deea0:	11a03005 	movne	r3, r5
  5deea4:	18830003 	stmne	r3, {r0, r1}
  5deea8:	e15c000b 	cmp	ip, fp
  5deeac:	1afffff5 	bne	5dee88 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x228>
  5deeb0:	e1a05007 	mov	r5, r7
  5deeb4:	e088c00c 	add	ip, r8, ip
  5deeb8:	e59690ac 	ldr	r9, [r6, #172]
  5deebc:	e28cb018 	add	fp, ip, #24	; 0x18
  5deec0:	e1550009 	cmp	r5, r9
  5deec4:	0a00001b 	beq	5def38 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x2d8>
  5deec8:	e1a04005 	mov	r4, r5
  5deecc:	e1a0c00b 	mov	ip, fp
  5deed0:	e1a07005 	mov	r7, r5
  5deed4:	e58d6014 	str	r6, [sp, #20]
  5deed8:	e35c0000 	cmp	ip, #0	; 0x0
  5deedc:	0a000005 	beq	5deef8 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x298>
  5deee0:	e1a05004 	mov	r5, r4
  5deee4:	e1a0600c 	mov	r6, ip
  5deee8:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  5deeec:	e8a6000f 	stmia	r6!, {r0, r1, r2, r3}
  5deef0:	e8950003 	ldm	r5, {r0, r1}
  5deef4:	e8860003 	stm	r6, {r0, r1}
  5deef8:	e2844018 	add	r4, r4, #24	; 0x18
  5deefc:	e28cc018 	add	ip, ip, #24	; 0x18
  5def00:	e1590004 	cmp	r9, r4
  5def04:	1afffff3 	bne	5deed8 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x278>
  5def08:	e2872018 	add	r2, r7, #24	; 0x18
  5def0c:	e30a3aab 	movw	r3, #43691	; 0xaaab
  5def10:	e0622009 	rsb	r2, r2, r9
  5def14:	e3403aaa 	movt	r3, #2730	; 0xaaa
  5def18:	e59d6014 	ldr	r6, [sp, #20]
  5def1c:	e1a05007 	mov	r5, r7
  5def20:	e1a021a2 	lsr	r2, r2, #3
  5def24:	e0030293 	mul	r3, r3, r2
  5def28:	e3a02018 	mov	r2, #24	; 0x18
  5def2c:	e3c3320e 	bic	r3, r3, #-536870912	; 0xe0000000
  5def30:	e2833001 	add	r3, r3, #1	; 0x1
  5def34:	e02bb392 	mla	fp, r2, r3, fp
  5def38:	e59600a8 	ldr	r0, [r6, #168]
  5def3c:	e3500000 	cmp	r0, #0	; 0x0
  5def40:	0a000001 	beq	5def4c <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x2ec>
  5def44:	e3a01000 	mov	r1, #0	; 0x0
  5def48:	ebf6b50c 	bl	38c380 <_Z10CustomFreePvi>
  5def4c:	e3a03018 	mov	r3, #24	; 0x18
  5def50:	e58680a8 	str	r8, [r6, #168]
  5def54:	e586b0ac 	str	fp, [r6, #172]
  5def58:	e0288a93 	mla	r8, r3, sl, r8
  5def5c:	e58680b0 	str	r8, [r6, #176]
  5def60:	eaffff82 	b	5ded70 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x110>
  5def64:	e3a00018 	mov	r0, #24	; 0x18
  5def68:	e0000a90 	mul	r0, r0, sl
  5def6c:	ebf6b4fd 	bl	38c368 <_Z11CustomAllocj>
  5def70:	e1a08000 	mov	r8, r0
  5def74:	eaffffac 	b	5dee2c <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif+0x1cc>
  5def78:	0074b09c 	.word	0x0074b09c
