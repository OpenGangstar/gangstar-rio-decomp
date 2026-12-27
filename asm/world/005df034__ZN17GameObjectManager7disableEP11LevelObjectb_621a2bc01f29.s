/* _ZN17GameObjectManager7disableEP11LevelObjectb
 * GameObjectManager::disable(LevelObject*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30214
 * Address: 0x005df034  Size: 0x1c0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 30214
 * Status: analysis listing
 */

005df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>:
  5df034:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5df038:	e2514000 	subs	r4, r1, #0	; 0x0
  5df03c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5df040:	e1a05000 	mov	r5, r0
  5df044:	e1a0a002 	mov	sl, r2
  5df048:	0a00004d 	beq	5df184 <_ZN17GameObjectManager7disableEP11LevelObjectb+0x150>
  5df04c:	e59f3194 	ldr	r3, [pc, #404]	; 5df1e8 <_ZN17GameObjectManager7disableEP11LevelObjectb+0x1b4>
  5df050:	e79f3003 	ldr	r3, [pc, r3]
  5df054:	e5933000 	ldr	r3, [r3]
  5df058:	e1530004 	cmp	r3, r4
  5df05c:	0a000048 	beq	5df184 <_ZN17GameObjectManager7disableEP11LevelObjectb+0x150>
  5df060:	e590c044 	ldr	ip, [r0, #68]
  5df064:	e2848004 	add	r8, r4, #4	; 0x4
  5df068:	e5900040 	ldr	r0, [r0, #64]
  5df06c:	e3a07000 	mov	r7, #0	; 0x0
  5df070:	e5946014 	ldr	r6, [r4, #20]
  5df074:	e060c00c 	rsb	ip, r0, ip
  5df078:	e1a0214c 	asr	r2, ip, #2
  5df07c:	e0873087 	add	r3, r7, r7, lsl #1
  5df080:	e0821102 	add	r1, r2, r2, lsl #2
  5df084:	e0803103 	add	r3, r0, r3, lsl #2
  5df088:	e0811201 	add	r1, r1, r1, lsl #4
  5df08c:	e0811401 	add	r1, r1, r1, lsl #8
  5df090:	e0811801 	add	r1, r1, r1, lsl #16
  5df094:	e0822081 	add	r2, r2, r1, lsl #1
  5df098:	e1570002 	cmp	r7, r2
  5df09c:	2a00001e 	bcs	5df11c <_ZN17GameObjectManager7disableEP11LevelObjectb+0xe8>
  5df0a0:	e5932004 	ldr	r2, [r3, #4]
  5df0a4:	e1520004 	cmp	r2, r4
  5df0a8:	0a00000a 	beq	5df0d8 <_ZN17GameObjectManager7disableEP11LevelObjectb+0xa4>
  5df0ac:	e5933000 	ldr	r3, [r3]
  5df0b0:	e1530008 	cmp	r3, r8
  5df0b4:	12877001 	addne	r7, r7, #1	; 0x1
  5df0b8:	1affffee 	bne	5df078 <_ZN17GameObjectManager7disableEP11LevelObjectb+0x44>
  5df0bc:	e1a00005 	mov	r0, r5
  5df0c0:	e1a01007 	mov	r1, r7
  5df0c4:	eb000115 	bl	5df520 <_ZN17GameObjectManager17removeListenerIdxEi>
  5df0c8:	e595c044 	ldr	ip, [r5, #68]
  5df0cc:	e5950040 	ldr	r0, [r5, #64]
  5df0d0:	e060c00c 	rsb	ip, r0, ip
  5df0d4:	eaffffe7 	b	5df078 <_ZN17GameObjectManager7disableEP11LevelObjectb+0x44>
  5df0d8:	e593e008 	ldr	lr, [r3, #8]
  5df0dc:	e1a02004 	mov	r2, r4
  5df0e0:	e3a01001 	mov	r1, #1	; 0x1
  5df0e4:	e31e0001 	tst	lr, #1	; 0x1
  5df0e8:	0affffef 	beq	5df0ac <_ZN17GameObjectManager7disableEP11LevelObjectb+0x78>
  5df0ec:	e5933000 	ldr	r3, [r3]
  5df0f0:	e1a00003 	mov	r0, r3
  5df0f4:	e5933000 	ldr	r3, [r3]
  5df0f8:	e1a0e00f 	mov	lr, pc
  5df0fc:	e593f000 	ldr	pc, [r3]
  5df100:	e1a00005 	mov	r0, r5
  5df104:	e1a01007 	mov	r1, r7
  5df108:	eb000104 	bl	5df520 <_ZN17GameObjectManager17removeListenerIdxEi>
  5df10c:	e595c044 	ldr	ip, [r5, #68]
  5df110:	e5950040 	ldr	r0, [r5, #64]
  5df114:	e060c00c 	rsb	ip, r0, ip
  5df118:	eaffffd6 	b	5df078 <_ZN17GameObjectManager7disableEP11LevelObjectb+0x44>
  5df11c:	eeff7a00 	fconsts	s15, #240
  5df120:	e3e0c000 	mvn	ip, #0	; 0x0
  5df124:	e1a0300c 	mov	r3, ip
  5df128:	e1a0200c 	mov	r2, ip
  5df12c:	e1a00005 	mov	r0, r5
  5df130:	e1a01004 	mov	r1, r4
  5df134:	e58dc000 	str	ip, [sp]
  5df138:	e58dc004 	str	ip, [sp, #4]
  5df13c:	edcd7a02 	fsts	s15, [sp, #8]
  5df140:	ebfffec6 	bl	5dec60 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif>
  5df144:	e59f30a0 	ldr	r3, [pc, #160]	; 5df1ec <_ZN17GameObjectManager7disableEP11LevelObjectb+0x1b8>
  5df148:	e79f3003 	ldr	r3, [pc, r3]
  5df14c:	e5d33000 	ldrb	r3, [r3]
  5df150:	e3530000 	cmp	r3, #0	; 0x0
  5df154:	1a00000c 	bne	5df18c <_ZN17GameObjectManager7disableEP11LevelObjectb+0x158>
  5df158:	e35a0000 	cmp	sl, #0	; 0x0
  5df15c:	1a000002 	bne	5df16c <_ZN17GameObjectManager7disableEP11LevelObjectb+0x138>
  5df160:	e5d530f0 	ldrb	r3, [r5, #240]
  5df164:	e3530000 	cmp	r3, #0	; 0x0
  5df168:	0a00001a 	beq	5df1d8 <_ZN17GameObjectManager7disableEP11LevelObjectb+0x1a4>
  5df16c:	e1a00005 	mov	r0, r5
  5df170:	e1a01004 	mov	r1, r4
  5df174:	eb0000a2 	bl	5df404 <_ZN17GameObjectManager14removeFromGameEP11LevelObject>
  5df178:	e1a00006 	mov	r0, r6
  5df17c:	e28dd014 	add	sp, sp, #20	; 0x14
  5df180:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5df184:	e3a06000 	mov	r6, #0	; 0x0
  5df188:	eafffffa 	b	5df178 <_ZN17GameObjectManager7disableEP11LevelObjectb+0x144>
  5df18c:	e5943050 	ldr	r3, [r4, #80]
  5df190:	e1a01004 	mov	r1, r4
  5df194:	e5952010 	ldr	r2, [r5, #16]
  5df198:	e1a00005 	mov	r0, r5
  5df19c:	e5948030 	ldr	r8, [r4, #48]
  5df1a0:	e1a0c303 	lsl	ip, r3, #6
  5df1a4:	e04c3183 	sub	r3, ip, r3, lsl #3
  5df1a8:	e7927003 	ldr	r7, [r2, r3]
  5df1ac:	ebfffe84 	bl	5debc4 <_ZNK17GameObjectManager8GetAliasEPK11LevelObject>
  5df1b0:	e1a03008 	mov	r3, r8
  5df1b4:	e3a01000 	mov	r1, #0	; 0x0
  5df1b8:	e1a02007 	mov	r2, r7
  5df1bc:	e58d0000 	str	r0, [sp]
  5df1c0:	e59f0028 	ldr	r0, [pc, #40]	; 5df1f0 <_ZN17GameObjectManager7disableEP11LevelObjectb+0x1bc>
  5df1c4:	e08f0000 	add	r0, pc, r0
  5df1c8:	eb0c974e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5df1cc:	e35a0000 	cmp	sl, #0	; 0x0
  5df1d0:	0affffe2 	beq	5df160 <_ZN17GameObjectManager7disableEP11LevelObjectb+0x12c>
  5df1d4:	eaffffe4 	b	5df16c <_ZN17GameObjectManager7disableEP11LevelObjectb+0x138>
  5df1d8:	e1a00005 	mov	r0, r5
  5df1dc:	e1a01004 	mov	r1, r4
  5df1e0:	eb000003 	bl	5df1f4 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject>
  5df1e4:	eaffffe3 	b	5df178 <_ZN17GameObjectManager7disableEP11LevelObjectb+0x144>
  5df1e8:	008a9b9c 	.word	0x008a9b9c
  5df1ec:	008a949c 	.word	0x008a949c
  5df1f0:	00773bb4 	.word	0x00773bb4
