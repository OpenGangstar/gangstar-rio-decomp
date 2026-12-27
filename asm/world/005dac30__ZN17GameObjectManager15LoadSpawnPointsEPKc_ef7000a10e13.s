/* _ZN17GameObjectManager15LoadSpawnPointsEPKc
 * GameObjectManager::LoadSpawnPoints(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25639
 * Address: 0x005dac30  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 25639
 * Status: analysis listing
 */

005dac30 <_ZN17GameObjectManager15LoadSpawnPointsEPKc>:
  5dac30:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5dac34:	e59f6114 	ldr	r6, [pc, #276]	; 5dad50 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x120>
  5dac38:	e59fa114 	ldr	sl, [pc, #276]	; 5dad54 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x124>
  5dac3c:	e24dde43 	sub	sp, sp, #1072	; 0x430
  5dac40:	e08f6006 	add	r6, pc, r6
  5dac44:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5dac48:	e28d8018 	add	r8, sp, #24	; 0x18
  5dac4c:	e1a09000 	mov	r9, r0
  5dac50:	e796300a 	ldr	r3, [r6, sl]
  5dac54:	e2488004 	sub	r8, r8, #4	; 0x4
  5dac58:	e3a02001 	mov	r2, #1	; 0x1
  5dac5c:	e1a00008 	mov	r0, r8
  5dac60:	e5933000 	ldr	r3, [r3]
  5dac64:	e58d3434 	str	r3, [sp, #1076]
  5dac68:	ebfd6d72 	bl	536238 <_ZN9ResStreamC1EPKci>
  5dac6c:	e5dd3018 	ldrb	r3, [sp, #24]
  5dac70:	e3530000 	cmp	r3, #0	; 0x0
  5dac74:	1a000009 	bne	5daca0 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x70>
  5dac78:	e1a00008 	mov	r0, r8
  5dac7c:	ebfd6da0 	bl	536304 <_ZN9ResStreamD1Ev>
  5dac80:	e796300a 	ldr	r3, [r6, sl]
  5dac84:	e59d2434 	ldr	r2, [sp, #1076]
  5dac88:	e5933000 	ldr	r3, [r3]
  5dac8c:	e1520003 	cmp	r2, r3
  5dac90:	1a00002d 	bne	5dad4c <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x11c>
  5dac94:	e28dd03c 	add	sp, sp, #60	; 0x3c
  5dac98:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5dac9c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5daca0:	e28d4008 	add	r4, sp, #8	; 0x8
  5daca4:	e1a01008 	mov	r1, r8
  5daca8:	e2444004 	sub	r4, r4, #4	; 0x4
  5dacac:	e3a02000 	mov	r2, #0	; 0x0
  5dacb0:	e1a00004 	mov	r0, r4
  5dacb4:	ebfd696c 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5dacb8:	e1a00004 	mov	r0, r4
  5dacbc:	ebfd69c9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dacc0:	e2507000 	subs	r7, r0, #0	; 0x0
  5dacc4:	da00001b 	ble	5dad38 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x108>
  5dacc8:	e3a05000 	mov	r5, #0	; 0x0
  5daccc:	ea00000a 	b	5dacfc <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xcc>
  5dacd0:	e1a00004 	mov	r0, r4
  5dacd4:	ebfd6991 	bl	535320 <_ZNK10DataStream4TellEv>
  5dacd8:	e15b0000 	cmp	fp, r0
  5dacdc:	0a000003 	beq	5dacf0 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xc0>
  5dace0:	e1a0100b 	mov	r1, fp
  5dace4:	e1a00004 	mov	r0, r4
  5dace8:	e3a02000 	mov	r2, #0	; 0x0
  5dacec:	ebfd6984 	bl	535304 <_ZN10DataStream4SeekEii>
  5dacf0:	e2855001 	add	r5, r5, #1	; 0x1
  5dacf4:	e1550007 	cmp	r5, r7
  5dacf8:	0a00000e 	beq	5dad38 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x108>
  5dacfc:	e1a00004 	mov	r0, r4
  5dad00:	ebfd69b8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dad04:	e1a0b000 	mov	fp, r0
  5dad08:	e1a00004 	mov	r0, r4
  5dad0c:	ebfd6983 	bl	535320 <_ZNK10DataStream4TellEv>
  5dad10:	e080b00b 	add	fp, r0, fp
  5dad14:	e1a00004 	mov	r0, r4
  5dad18:	ebfd6b15 	bl	535974 <_ZN10DataStream5Peek4Ev>
  5dad1c:	e240000e 	sub	r0, r0, #14	; 0xe
  5dad20:	e3500001 	cmp	r0, #1	; 0x1
  5dad24:	8affffe9 	bhi	5dacd0 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xa0>
  5dad28:	e1a00009 	mov	r0, r9
  5dad2c:	e1a01004 	mov	r1, r4
  5dad30:	eb000430 	bl	5dbdf8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream>
  5dad34:	eaffffe5 	b	5dacd0 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xa0>
  5dad38:	e59f3018 	ldr	r3, [pc, #24]	; 5dad58 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x128>
  5dad3c:	e7963003 	ldr	r3, [r6, r3]
  5dad40:	e2833008 	add	r3, r3, #8	; 0x8
  5dad44:	e58d3004 	str	r3, [sp, #4]
  5dad48:	eaffffca 	b	5dac78 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x48>
  5dad4c:	ebf65736 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5dad50:	008aa864 	.word	0x008aa864
  5dad54:	00004038 	.word	0x00004038
  5dad58:	00003058 	.word	0x00003058
