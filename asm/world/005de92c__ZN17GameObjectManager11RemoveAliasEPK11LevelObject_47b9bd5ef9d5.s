/* _ZN17GameObjectManager11RemoveAliasEPK11LevelObject
 * GameObjectManager::RemoveAlias(LevelObject const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6991
 * Address: 0x005de92c  Size: 0x1e8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 6991
 * Status: analysis listing
 */

005de92c <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject>:
  5de92c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5de930:	e1a07000 	mov	r7, r0
  5de934:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  5de938:	e1a02007 	mov	r2, r7
  5de93c:	e1a06001 	mov	r6, r1
  5de940:	e59f11bc 	ldr	r1, [pc, #444]	; 5deb04 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x1d8>
  5de944:	e58d000c 	str	r0, [sp, #12]
  5de948:	e3a04000 	mov	r4, #0	; 0x0
  5de94c:	e5b2309c 	ldr	r3, [r2, #156]!
  5de950:	e59000a0 	ldr	r0, [r0, #160]
  5de954:	e59f81ac 	ldr	r8, [pc, #428]	; 5deb08 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x1dc>
  5de958:	e58d200c 	str	r2, [sp, #12]
  5de95c:	e0630000 	rsb	r0, r3, r0
  5de960:	e59f21a4 	ldr	r2, [pc, #420]	; 5deb0c <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x1e0>
  5de964:	e08f8008 	add	r8, pc, r8
  5de968:	e58d1010 	str	r1, [sp, #16]
  5de96c:	e28d1030 	add	r1, sp, #48	; 0x30
  5de970:	e08f2002 	add	r2, pc, r2
  5de974:	e58d2020 	str	r2, [sp, #32]
  5de978:	e59f2190 	ldr	r2, [pc, #400]	; 5deb10 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x1e4>
  5de97c:	e58d1018 	str	r1, [sp, #24]
  5de980:	e28d1034 	add	r1, sp, #52	; 0x34
  5de984:	e58d1024 	str	r1, [sp, #36]
  5de988:	e58d2014 	str	r2, [sp, #20]
  5de98c:	e28d2028 	add	r2, sp, #40	; 0x28
  5de990:	e58d201c 	str	r2, [sp, #28]
  5de994:	e1a021c0 	asr	r2, r0, #3
  5de998:	e1540002 	cmp	r4, r2
  5de99c:	2a000033 	bcs	5dea70 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x144>
  5de9a0:	e1a05184 	lsl	r5, r4, #3
  5de9a4:	e083a005 	add	sl, r3, r5
  5de9a8:	e59a1004 	ldr	r1, [sl, #4]
  5de9ac:	e1510006 	cmp	r1, r6
  5de9b0:	12844001 	addne	r4, r4, #1	; 0x1
  5de9b4:	1afffff6 	bne	5de994 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x68>
  5de9b8:	e59d0010 	ldr	r0, [sp, #16]
  5de9bc:	e7981000 	ldr	r1, [r8, r0]
  5de9c0:	e5d11000 	ldrb	r1, [r1]
  5de9c4:	e3510000 	cmp	r1, #0	; 0x0
  5de9c8:	1a000030 	bne	5dea90 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x164>
  5de9cc:	e2425001 	sub	r5, r2, #1	; 0x1
  5de9d0:	e1a0000a 	mov	r0, sl
  5de9d4:	e0835185 	add	r5, r3, r5, lsl #3
  5de9d8:	e1a01005 	mov	r1, r5
  5de9dc:	eb1a4326 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  5de9e0:	e5953004 	ldr	r3, [r5, #4]
  5de9e4:	e59d1014 	ldr	r1, [sp, #20]
  5de9e8:	e3a00000 	mov	r0, #0	; 0x0
  5de9ec:	e58a3004 	str	r3, [sl, #4]
  5de9f0:	e798b001 	ldr	fp, [r8, r1]
  5de9f4:	e59750a0 	ldr	r5, [r7, #160]
  5de9f8:	e597309c 	ldr	r3, [r7, #156]
  5de9fc:	e28b200c 	add	r2, fp, #12	; 0xc
  5dea00:	e58d2028 	str	r2, [sp, #40]
  5dea04:	e0632005 	rsb	r2, r3, r5
  5dea08:	e58d002c 	str	r0, [sp, #44]
  5dea0c:	e1a021c2 	asr	r2, r2, #3
  5dea10:	e2521001 	subs	r1, r2, #1	; 0x1
  5dea14:	3a000017 	bcc	5dea78 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x14c>
  5dea18:	e0833181 	add	r3, r3, r1, lsl #3
  5dea1c:	e1530005 	cmp	r3, r5
  5dea20:	0a000007 	beq	5dea44 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x118>
  5dea24:	e1a0a003 	mov	sl, r3
  5dea28:	e59a9000 	ldr	r9, [sl]
  5dea2c:	e28aa008 	add	sl, sl, #8	; 0x8
  5dea30:	e249900c 	sub	r9, r9, #12	; 0xc
  5dea34:	e159000b 	cmp	r9, fp
  5dea38:	1a000025 	bne	5dead4 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x1a8>
  5dea3c:	e15a0005 	cmp	sl, r5
  5dea40:	1afffff8 	bne	5dea28 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0xfc>
  5dea44:	e58730a0 	str	r3, [r7, #160]
  5dea48:	e59d0028 	ldr	r0, [sp, #40]
  5dea4c:	e59d1018 	ldr	r1, [sp, #24]
  5dea50:	e240000c 	sub	r0, r0, #12	; 0xc
  5dea54:	eb1a3d47 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5dea58:	e59700a0 	ldr	r0, [r7, #160]
  5dea5c:	e597309c 	ldr	r3, [r7, #156]
  5dea60:	e0630000 	rsb	r0, r3, r0
  5dea64:	e1a021c0 	asr	r2, r0, #3
  5dea68:	e1540002 	cmp	r4, r2
  5dea6c:	3affffcb 	bcc	5de9a0 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x74>
  5dea70:	e28dd03c 	add	sp, sp, #60	; 0x3c
  5dea74:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5dea78:	e0622001 	rsb	r2, r2, r1
  5dea7c:	e59d000c 	ldr	r0, [sp, #12]
  5dea80:	e1a01005 	mov	r1, r5
  5dea84:	e59d301c 	ldr	r3, [sp, #28]
  5dea88:	eb000a4d 	bl	5e13c4 <_ZNSt6vectorIN17GameObjectManager5AliasE13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  5dea8c:	eaffffed 	b	5dea48 <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x11c>
  5dea90:	e5963050 	ldr	r3, [r6, #80]
  5dea94:	e3a02000 	mov	r2, #0	; 0x0
  5dea98:	e5979010 	ldr	r9, [r7, #16]
  5dea9c:	e596c030 	ldr	ip, [r6, #48]
  5deaa0:	e1a0e303 	lsl	lr, r3, #6
  5deaa4:	e59a1000 	ldr	r1, [sl]
  5deaa8:	e59d0020 	ldr	r0, [sp, #32]
  5deaac:	e04e3183 	sub	r3, lr, r3, lsl #3
  5deab0:	e7993003 	ldr	r3, [r9, r3]
  5deab4:	e58dc000 	str	ip, [sp]
  5deab8:	eb0c9912 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5deabc:	e597309c 	ldr	r3, [r7, #156]
  5deac0:	e59720a0 	ldr	r2, [r7, #160]
  5deac4:	e083a005 	add	sl, r3, r5
  5deac8:	e0632002 	rsb	r2, r3, r2
  5deacc:	e1a021c2 	asr	r2, r2, #3
  5dead0:	eaffffbd 	b	5de9cc <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0xa0>
  5dead4:	e3e01000 	mvn	r1, #0	; 0x0
  5dead8:	e2890008 	add	r0, r9, #8	; 0x8
  5deadc:	e58d3008 	str	r3, [sp, #8]
  5deae0:	eb1a94fe 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5deae4:	e59d3008 	ldr	r3, [sp, #8]
  5deae8:	e3500000 	cmp	r0, #0	; 0x0
  5deaec:	caffffd2 	bgt	5dea3c <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x110>
  5deaf0:	e1a00009 	mov	r0, r9
  5deaf4:	e59d1024 	ldr	r1, [sp, #36]
  5deaf8:	eb1a3d1d 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5deafc:	e59d3008 	ldr	r3, [sp, #8]
  5deb00:	eaffffcd 	b	5dea3c <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject+0x110>
  5deb04:	00003adc 	.word	0x00003adc
  5deb08:	008a6b40 	.word	0x008a6b40
  5deb0c:	00774350 	.word	0x00774350
  5deb10:	00004b4c 	.word	0x00004b4c
