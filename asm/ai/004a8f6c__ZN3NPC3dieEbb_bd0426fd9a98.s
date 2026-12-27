/* _ZN3NPC3dieEbb
 * NPC::die(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22154
 * Address: 0x004a8f6c  Size: 0x2bc
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22154
 * Status: analysis listing
 */

004a8f6c <_ZN3NPC3dieEbb>:
  4a8f6c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4a8f70:	e1a04000 	mov	r4, r0
  4a8f74:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4a8f78:	e1a06002 	mov	r6, r2
  4a8f7c:	eb03182e 	bl	56f03c <_ZN9Character3dieEbb>
  4a8f80:	e5943b0c 	ldr	r3, [r4, #2828]
  4a8f84:	e59f5290 	ldr	r5, [pc, #656]	; 4a921c <_ZN3NPC3dieEbb+0x2b0>
  4a8f88:	e3130602 	tst	r3, #2097152	; 0x200000
  4a8f8c:	e08f5005 	add	r5, pc, r5
  4a8f90:	1a000008 	bne	4a8fb8 <_ZN3NPC3dieEbb+0x4c>
  4a8f94:	e5943008 	ldr	r3, [r4, #8]
  4a8f98:	e3130020 	tst	r3, #32	; 0x20
  4a8f9c:	1a00000e 	bne	4a8fdc <_ZN3NPC3dieEbb+0x70>
  4a8fa0:	e1a00004 	mov	r0, r4
  4a8fa4:	eb0341e7 	bl	579748 <_ZN9Character12stopShootingEv>
  4a8fa8:	e3560000 	cmp	r6, #0	; 0x0
  4a8fac:	1a000021 	bne	4a9038 <_ZN3NPC3dieEbb+0xcc>
  4a8fb0:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4a8fb4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4a8fb8:	e3a01000 	mov	r1, #0	; 0x0
  4a8fbc:	e3a02001 	mov	r2, #1	; 0x1
  4a8fc0:	e1a00004 	mov	r0, r4
  4a8fc4:	eb0001ac 	bl	4a967c <_ZN3NPC10tagForKillEbb>
  4a8fc8:	ebfb9f14 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4a8fcc:	eb02b026 	bl	55506c <_ZN13ScriptManager12taggedKilledEv>
  4a8fd0:	e5943008 	ldr	r3, [r4, #8]
  4a8fd4:	e3130020 	tst	r3, #32	; 0x20
  4a8fd8:	0afffff0 	beq	4a8fa0 <_ZN3NPC3dieEbb+0x34>
  4a8fdc:	e1a00004 	mov	r0, r4
  4a8fe0:	e3a01000 	mov	r1, #0	; 0x0
  4a8fe4:	e3a02001 	mov	r2, #1	; 0x1
  4a8fe8:	ebfddd46 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  4a8fec:	ebfb9e86 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4a8ff0:	e1a08000 	mov	r8, r0
  4a8ff4:	e5b8a0fc 	ldr	sl, [r8, #252]!
  4a8ff8:	e15a0008 	cmp	sl, r8
  4a8ffc:	1a000003 	bne	4a9010 <_ZN3NPC3dieEbb+0xa4>
  4a9000:	eaffffe6 	b	4a8fa0 <_ZN3NPC3dieEbb+0x34>
  4a9004:	e1580007 	cmp	r8, r7
  4a9008:	e1a0a007 	mov	sl, r7
  4a900c:	0affffe3 	beq	4a8fa0 <_ZN3NPC3dieEbb+0x34>
  4a9010:	e59a3008 	ldr	r3, [sl, #8]
  4a9014:	e59a7000 	ldr	r7, [sl]
  4a9018:	e1540003 	cmp	r4, r3
  4a901c:	1afffff8 	bne	4a9004 <_ZN3NPC3dieEbb+0x98>
  4a9020:	e1a0000a 	mov	r0, sl
  4a9024:	eb1e4903 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  4a9028:	e1a0000a 	mov	r0, sl
  4a902c:	e3a01000 	mov	r1, #0	; 0x0
  4a9030:	ebfb8cd2 	bl	38c380 <_Z10CustomFreePvi>
  4a9034:	eafffff2 	b	4a9004 <_ZN3NPC3dieEbb+0x98>
  4a9038:	ebfedf97 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4a903c:	e1a01004 	mov	r1, r4
  4a9040:	ebfee4d7 	bl	4623a4 <_ZN12StoryManager11isProtectedEP11LevelObject>
  4a9044:	e2506000 	subs	r6, r0, #0	; 0x0
  4a9048:	1affffd8 	bne	4a8fb0 <_ZN3NPC3dieEbb+0x44>
  4a904c:	e1a00004 	mov	r0, r4
  4a9050:	e5941a0c 	ldr	r1, [r4, #2572]
  4a9054:	e5943000 	ldr	r3, [r4]
  4a9058:	e1a0e00f 	mov	lr, pc
  4a905c:	e593f120 	ldr	pc, [r3, #288]
  4a9060:	e5943000 	ldr	r3, [r4]
  4a9064:	e1a00004 	mov	r0, r4
  4a9068:	e1a0e00f 	mov	lr, pc
  4a906c:	e593f164 	ldr	pc, [r3, #356]
  4a9070:	e5903008 	ldr	r3, [r0, #8]
  4a9074:	e3130008 	tst	r3, #8	; 0x8
  4a9078:	0a00001d 	beq	4a90f4 <_ZN3NPC3dieEbb+0x188>
  4a907c:	e5943000 	ldr	r3, [r4]
  4a9080:	e1a00004 	mov	r0, r4
  4a9084:	e1a0e00f 	mov	lr, pc
  4a9088:	e593f164 	ldr	pc, [r3, #356]
  4a908c:	e28d701c 	add	r7, sp, #28	; 0x1c
  4a9090:	e5943000 	ldr	r3, [r4]
  4a9094:	e1a01004 	mov	r1, r4
  4a9098:	e5908050 	ldr	r8, [r0, #80]
  4a909c:	e1a00007 	mov	r0, r7
  4a90a0:	e1a0e00f 	mov	lr, pc
  4a90a4:	e593f06c 	ldr	pc, [r3, #108]
  4a90a8:	e3e02000 	mvn	r2, #0	; 0x0
  4a90ac:	e1a01007 	mov	r1, r7
  4a90b0:	e3a03001 	mov	r3, #1	; 0x1
  4a90b4:	e1a00008 	mov	r0, r8
  4a90b8:	ebff85ae 	bl	48a778 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  4a90bc:	e3a01001 	mov	r1, #1	; 0x1
  4a90c0:	e1a00004 	mov	r0, r4
  4a90c4:	e5943000 	ldr	r3, [r4]
  4a90c8:	e1a0e00f 	mov	lr, pc
  4a90cc:	e593f120 	ldr	pc, [r3, #288]
  4a90d0:	e5943000 	ldr	r3, [r4]
  4a90d4:	e1a00004 	mov	r0, r4
  4a90d8:	e1a0e00f 	mov	lr, pc
  4a90dc:	e593f164 	ldr	pc, [r3, #356]
  4a90e0:	e1a02006 	mov	r2, r6
  4a90e4:	e3a03001 	mov	r3, #1	; 0x1
  4a90e8:	e1a01000 	mov	r1, r0
  4a90ec:	e1a00004 	mov	r0, r4
  4a90f0:	eb033eac 	bl	578ba8 <_ZN9Character11equipWeaponEP6Weaponbb>
  4a90f4:	e5943b10 	ldr	r3, [r4, #2832]
  4a90f8:	e3530000 	cmp	r3, #0	; 0x0
  4a90fc:	daffffab 	ble	4a8fb0 <_ZN3NPC3dieEbb+0x44>
  4a9100:	e1a00004 	mov	r0, r4
  4a9104:	eb0354e5 	bl	57e4a0 <_ZNK9Character14isUnderVehicleEv>
  4a9108:	e3500000 	cmp	r0, #0	; 0x0
  4a910c:	1a000021 	bne	4a9198 <_ZN3NPC3dieEbb+0x22c>
  4a9110:	e59f3108 	ldr	r3, [pc, #264]	; 4a9220 <_ZN3NPC3dieEbb+0x2b4>
  4a9114:	e28d6004 	add	r6, sp, #4	; 0x4
  4a9118:	e7953003 	ldr	r3, [r5, r3]
  4a911c:	e5930000 	ldr	r0, [r3]
  4a9120:	eb003845 	bl	4b723c <_ZNK6Player10getCustomsEv>
  4a9124:	e59f30f8 	ldr	r3, [pc, #248]	; 4a9224 <_ZN3NPC3dieEbb+0x2b8>
  4a9128:	e594eb10 	ldr	lr, [r4, #2832]
  4a912c:	e1a01004 	mov	r1, r4
  4a9130:	e307caec 	movw	ip, #31468	; 0x7aec
  4a9134:	e308251f 	movw	r2, #34079	; 0x851f
  4a9138:	e7955003 	ldr	r5, [r5, r3]
  4a913c:	e340c001 	movt	ip, #1	; 0x1
  4a9140:	e5943000 	ldr	r3, [r4]
  4a9144:	e34521eb 	movt	r2, #20971	; 0x51eb
  4a9148:	e5954000 	ldr	r4, [r5]
  4a914c:	e794c00c 	ldr	ip, [r4, ip]
  4a9150:	e59cc078 	ldr	ip, [ip, #120]
  4a9154:	e00c0e9c 	mul	ip, ip, lr
  4a9158:	e5904004 	ldr	r4, [r0, #4]
  4a915c:	e1a00006 	mov	r0, r6
  4a9160:	e5944004 	ldr	r4, [r4, #4]
  4a9164:	e00c0c94 	mul	ip, r4, ip
  4a9168:	e0c45c92 	smull	r5, r4, r2, ip
  4a916c:	e1a0cfcc 	asr	ip, ip, #31
  4a9170:	e06c42c4 	rsb	r4, ip, r4, asr #5
  4a9174:	e084400e 	add	r4, r4, lr
  4a9178:	e1a0e00f 	mov	lr, pc
  4a917c:	e593f06c 	ldr	pc, [r3, #108]
  4a9180:	e1a01006 	mov	r1, r6
  4a9184:	e1a02004 	mov	r2, r4
  4a9188:	e3a03001 	mov	r3, #1	; 0x1
  4a918c:	e3a0004e 	mov	r0, #78	; 0x4e
  4a9190:	ebff8578 	bl	48a778 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  4a9194:	eaffff85 	b	4a8fb0 <_ZN3NPC3dieEbb+0x44>
  4a9198:	e28d6010 	add	r6, sp, #16	; 0x10
  4a919c:	e1a01004 	mov	r1, r4
  4a91a0:	e1a00006 	mov	r0, r6
  4a91a4:	e5943000 	ldr	r3, [r4]
  4a91a8:	e1a0e00f 	mov	lr, pc
  4a91ac:	e593f06c 	ldr	pc, [r3, #108]
  4a91b0:	e59f3068 	ldr	r3, [pc, #104]	; 4a9220 <_ZN3NPC3dieEbb+0x2b4>
  4a91b4:	e7953003 	ldr	r3, [r5, r3]
  4a91b8:	e5930000 	ldr	r0, [r3]
  4a91bc:	eb00381e 	bl	4b723c <_ZNK6Player10getCustomsEv>
  4a91c0:	e59f305c 	ldr	r3, [pc, #92]	; 4a9224 <_ZN3NPC3dieEbb+0x2b8>
  4a91c4:	e5942b10 	ldr	r2, [r4, #2832]
  4a91c8:	e307eaec 	movw	lr, #31468	; 0x7aec
  4a91cc:	e340e001 	movt	lr, #1	; 0x1
  4a91d0:	e308c51f 	movw	ip, #34079	; 0x851f
  4a91d4:	e7954003 	ldr	r4, [r5, r3]
  4a91d8:	e345c1eb 	movt	ip, #20971	; 0x51eb
  4a91dc:	e1a01006 	mov	r1, r6
  4a91e0:	e3a03001 	mov	r3, #1	; 0x1
  4a91e4:	e5944000 	ldr	r4, [r4]
  4a91e8:	e794e00e 	ldr	lr, [r4, lr]
  4a91ec:	e59ee078 	ldr	lr, [lr, #120]
  4a91f0:	e00e029e 	mul	lr, lr, r2
  4a91f4:	e5904004 	ldr	r4, [r0, #4]
  4a91f8:	e3a0004f 	mov	r0, #79	; 0x4f
  4a91fc:	e5944004 	ldr	r4, [r4, #4]
  4a9200:	e00e0e94 	mul	lr, r4, lr
  4a9204:	e0cc4e9c 	smull	r4, ip, ip, lr
  4a9208:	e1a0efce 	asr	lr, lr, #31
  4a920c:	e06ec2cc 	rsb	ip, lr, ip, asr #5
  4a9210:	e08c2002 	add	r2, ip, r2
  4a9214:	ebff8557 	bl	48a778 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  4a9218:	eaffff64 	b	4a8fb0 <_ZN3NPC3dieEbb+0x44>
  4a921c:	009dc518 	.word	0x009dc518
  4a9220:	00003748 	.word	0x00003748
  4a9224:	000047e0 	.word	0x000047e0
