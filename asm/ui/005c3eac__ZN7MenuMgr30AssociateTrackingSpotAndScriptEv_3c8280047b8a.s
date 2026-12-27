/* _ZN7MenuMgr30AssociateTrackingSpotAndScriptEv
 * MenuMgr::AssociateTrackingSpotAndScript()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16086
 * Address: 0x005c3eac  Size: 0x310
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16086
 * Status: analysis listing
 */

005c3eac <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv>:
  5c3eac:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c3eb0:	e3a04000 	mov	r4, #0	; 0x0
  5c3eb4:	e24dd034 	sub	sp, sp, #52	; 0x34
  5c3eb8:	e1a05000 	mov	r5, r0
  5c3ebc:	ebf73357 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5c3ec0:	e28d1020 	add	r1, sp, #32	; 0x20
  5c3ec4:	e1a02004 	mov	r2, r4
  5c3ec8:	e58d4020 	str	r4, [sp, #32]
  5c3ecc:	e58d4024 	str	r4, [sp, #36]
  5c3ed0:	e58d5018 	str	r5, [sp, #24]
  5c3ed4:	e58d4028 	str	r4, [sp, #40]
  5c3ed8:	ebfe4df9 	bl	5576c4 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb>
  5c3edc:	e59d2018 	ldr	r2, [sp, #24]
  5c3ee0:	e59f12c4 	ldr	r1, [pc, #708]	; 5c41ac <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x300>
  5c3ee4:	e58d401c 	str	r4, [sp, #28]
  5c3ee8:	e08f1001 	add	r1, pc, r1
  5c3eec:	e58d100c 	str	r1, [sp, #12]
  5c3ef0:	e5b290fc 	ldr	r9, [r2, #252]!
  5c3ef4:	e59f12b4 	ldr	r1, [pc, #692]	; 5c41b0 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x304>
  5c3ef8:	e59d3024 	ldr	r3, [sp, #36]
  5c3efc:	e58d2018 	str	r2, [sp, #24]
  5c3f00:	e58d1010 	str	r1, [sp, #16]
  5c3f04:	e28d102c 	add	r1, sp, #44	; 0x2c
  5c3f08:	e58d1014 	str	r1, [sp, #20]
  5c3f0c:	e1a02003 	mov	r2, r3
  5c3f10:	e59d1018 	ldr	r1, [sp, #24]
  5c3f14:	e1510009 	cmp	r1, r9
  5c3f18:	0a00000b 	beq	5c3f4c <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0xa0>
  5c3f1c:	e599100c 	ldr	r1, [r9, #12]
  5c3f20:	e3510024 	cmp	r1, #36	; 0x24
  5c3f24:	0a000010 	beq	5c3f6c <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0xc0>
  5c3f28:	e3510029 	cmp	r1, #41	; 0x29
  5c3f2c:	0a00000e 	beq	5c3f6c <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0xc0>
  5c3f30:	e3510023 	cmp	r1, #35	; 0x23
  5c3f34:	11a02003 	movne	r2, r3
  5c3f38:	0a00000b 	beq	5c3f6c <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0xc0>
  5c3f3c:	e5999000 	ldr	r9, [r9]
  5c3f40:	e59d1018 	ldr	r1, [sp, #24]
  5c3f44:	e1510009 	cmp	r1, r9
  5c3f48:	1afffff3 	bne	5c3f1c <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x70>
  5c3f4c:	e59d0020 	ldr	r0, [sp, #32]
  5c3f50:	e3500000 	cmp	r0, #0	; 0x0
  5c3f54:	0a000001 	beq	5c3f60 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0xb4>
  5c3f58:	e3a01000 	mov	r1, #0	; 0x0
  5c3f5c:	ebf72107 	bl	38c380 <_Z10CustomFreePvi>
  5c3f60:	e59d001c 	ldr	r0, [sp, #28]
  5c3f64:	e28dd034 	add	sp, sp, #52	; 0x34
  5c3f68:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c3f6c:	e59d5020 	ldr	r5, [sp, #32]
  5c3f70:	e1a0b009 	mov	fp, r9
  5c3f74:	ea00000e 	b	5c3fb4 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x108>
  5c3f78:	e5943000 	ldr	r3, [r4]
  5c3f7c:	e1a00004 	mov	r0, r4
  5c3f80:	e1a0e00f 	mov	lr, pc
  5c3f84:	e593f020 	ldr	pc, [r3, #32]
  5c3f88:	e35000cf 	cmp	r0, #207	; 0xcf
  5c3f8c:	0a00000d 	beq	5c3fc8 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x11c>
  5c3f90:	e1a00004 	mov	r0, r4
  5c3f94:	e5943000 	ldr	r3, [r4]
  5c3f98:	e1a0e00f 	mov	lr, pc
  5c3f9c:	e593f020 	ldr	pc, [r3, #32]
  5c3fa0:	e1500008 	cmp	r0, r8
  5c3fa4:	0a000007 	beq	5c3fc8 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x11c>
  5c3fa8:	e59d3024 	ldr	r3, [sp, #36]
  5c3fac:	e2855004 	add	r5, r5, #4	; 0x4
  5c3fb0:	e1a02003 	mov	r2, r3
  5c3fb4:	e1550002 	cmp	r5, r2
  5c3fb8:	e1a02005 	mov	r2, r5
  5c3fbc:	0a000068 	beq	5c4164 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x2b8>
  5c3fc0:	e3a06000 	mov	r6, #0	; 0x0
  5c3fc4:	e3008105 	movw	r8, #261	; 0x105
  5c3fc8:	e1a01006 	mov	r1, r6
  5c3fcc:	e5950000 	ldr	r0, [r5]
  5c3fd0:	ebfafd81 	bl	4835dc <_ZNK6Script11peekCommandEi>
  5c3fd4:	e2866001 	add	r6, r6, #1	; 0x1
  5c3fd8:	e5903000 	ldr	r3, [r0]
  5c3fdc:	e1a04000 	mov	r4, r0
  5c3fe0:	e1a0e00f 	mov	lr, pc
  5c3fe4:	e593f020 	ldr	pc, [r3, #32]
  5c3fe8:	e35000cf 	cmp	r0, #207	; 0xcf
  5c3fec:	1affffe1 	bne	5c3f78 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0xcc>
  5c3ff0:	e1a00004 	mov	r0, r4
  5c3ff4:	eb0131a6 	bl	610694 <_ZNK14ScriptCommands19StoryWaitCheckpoint17getCheckpointNameEv>
  5c3ff8:	e2501000 	subs	r1, r0, #0	; 0x0
  5c3ffc:	0a00005b 	beq	5c4170 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x2c4>
  5c4000:	e58d1004 	str	r1, [sp, #4]
  5c4004:	ebf6b156 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5c4008:	e59d1004 	ldr	r1, [sp, #4]
  5c400c:	e0810000 	add	r0, r1, r0
  5c4010:	e1510000 	cmp	r1, r0
  5c4014:	0a00004d 	beq	5c4150 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x2a4>
  5c4018:	e0617000 	rsb	r7, r1, r0
  5c401c:	e3770113 	cmn	r7, #-1073741820	; 0xc0000004
  5c4020:	8a00005e 	bhi	5c41a0 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x2f4>
  5c4024:	e287301d 	add	r3, r7, #29	; 0x1d
  5c4028:	e287000d 	add	r0, r7, #13	; 0xd
  5c402c:	e3570000 	cmp	r7, #0	; 0x0
  5c4030:	13530a01 	cmpne	r3, #4096	; 0x1000
  5c4034:	91a03007 	movls	r3, r7
  5c4038:	9a000007 	bls	5c405c <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x1b0>
  5c403c:	e1a03a03 	lsl	r3, r3, #20
  5c4040:	e2872a01 	add	r2, r7, #4096	; 0x1000
  5c4044:	e1a03a23 	lsr	r3, r3, #20
  5c4048:	e0633002 	rsb	r3, r3, r2
  5c404c:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  5c4050:	e1530002 	cmp	r3, r2
  5c4054:	21a03002 	movcs	r3, r2
  5c4058:	e283000d 	add	r0, r3, #13	; 0xd
  5c405c:	e98d000a 	stmib	sp, {r1, r3}
  5c4060:	ebf720c0 	bl	38c368 <_Z11CustomAllocj>
  5c4064:	e59d3008 	ldr	r3, [sp, #8]
  5c4068:	e3570001 	cmp	r7, #1	; 0x1
  5c406c:	e5803004 	str	r3, [r0, #4]
  5c4070:	e3a03000 	mov	r3, #0	; 0x0
  5c4074:	e5803008 	str	r3, [r0, #8]
  5c4078:	e1a0a000 	mov	sl, r0
  5c407c:	e280900c 	add	r9, r0, #12	; 0xc
  5c4080:	e59d1004 	ldr	r1, [sp, #4]
  5c4084:	0a00002e 	beq	5c4144 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x298>
  5c4088:	e1a00009 	mov	r0, r9
  5c408c:	e1a02007 	mov	r2, r7
  5c4090:	ebf6b3c7 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5c4094:	e3a01000 	mov	r1, #0	; 0x0
  5c4098:	e58a7000 	str	r7, [sl]
  5c409c:	e58a1008 	str	r1, [sl, #8]
  5c40a0:	e7c91007 	strb	r1, [r9, r7]
  5c40a4:	e59d0014 	ldr	r0, [sp, #20]
  5c40a8:	e58d902c 	str	r9, [sp, #44]
  5c40ac:	ebfe4947 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5c40b0:	e59d100c 	ldr	r1, [sp, #12]
  5c40b4:	e59d2010 	ldr	r2, [sp, #16]
  5c40b8:	e59d702c 	ldr	r7, [sp, #44]
  5c40bc:	e7913002 	ldr	r3, [r1, r2]
  5c40c0:	e247700c 	sub	r7, r7, #12	; 0xc
  5c40c4:	e1570003 	cmp	r7, r3
  5c40c8:	e1a0a000 	mov	sl, r0
  5c40cc:	1a00002a 	bne	5c417c <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x2d0>
  5c40d0:	e59b3008 	ldr	r3, [fp, #8]
  5c40d4:	e15a0003 	cmp	sl, r3
  5c40d8:	1affffa6 	bne	5c3f78 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0xcc>
  5c40dc:	e5953000 	ldr	r3, [r5]
  5c40e0:	e58b3014 	str	r3, [fp, #20]
  5c40e4:	ebfa736c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5c40e8:	e5907004 	ldr	r7, [r0, #4]
  5c40ec:	e5950000 	ldr	r0, [r5]
  5c40f0:	ebfafd68 	bl	483698 <_ZNK6Script12getMissionIDEv>
  5c40f4:	e1a01000 	mov	r1, r0
  5c40f8:	e1a00007 	mov	r0, r7
  5c40fc:	eb001ce1 	bl	5cb488 <_ZNK7Mission7missionEi>
  5c4100:	e590301c 	ldr	r3, [r0, #28]
  5c4104:	e3530000 	cmp	r3, #0	; 0x0
  5c4108:	03a02024 	moveq	r2, #36	; 0x24
  5c410c:	058b200c 	streq	r2, [fp, #12]
  5c4110:	0590301c 	ldreq	r3, [r0, #28]
  5c4114:	e3530001 	cmp	r3, #1	; 0x1
  5c4118:	03a03029 	moveq	r3, #41	; 0x29
  5c411c:	058b300c 	streq	r3, [fp, #12]
  5c4120:	0590301c 	ldreq	r3, [r0, #28]
  5c4124:	e3530002 	cmp	r3, #2	; 0x2
  5c4128:	13a01001 	movne	r1, #1	; 0x1
  5c412c:	03a02001 	moveq	r2, #1	; 0x1
  5c4130:	03a03023 	moveq	r3, #35	; 0x23
  5c4134:	058d201c 	streq	r2, [sp, #28]
  5c4138:	158d101c 	strne	r1, [sp, #28]
  5c413c:	058b300c 	streq	r3, [fp, #12]
  5c4140:	eaffff8c 	b	5c3f78 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0xcc>
  5c4144:	e5d13000 	ldrb	r3, [r1]
  5c4148:	e5c0300c 	strb	r3, [r0, #12]
  5c414c:	eaffffd0 	b	5c4094 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x1e8>
  5c4150:	e59d300c 	ldr	r3, [sp, #12]
  5c4154:	e59d2010 	ldr	r2, [sp, #16]
  5c4158:	e7939002 	ldr	r9, [r3, r2]
  5c415c:	e289900c 	add	r9, r9, #12	; 0xc
  5c4160:	eaffffcf 	b	5c40a4 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x1f8>
  5c4164:	e1a0900b 	mov	r9, fp
  5c4168:	e5999000 	ldr	r9, [r9]
  5c416c:	eaffff73 	b	5c3f40 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x94>
  5c4170:	e59f003c 	ldr	r0, [pc, #60]	; 5c41b4 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x308>
  5c4174:	e08f0000 	add	r0, pc, r0
  5c4178:	eb19d585 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  5c417c:	e2870008 	add	r0, r7, #8	; 0x8
  5c4180:	e3e01000 	mvn	r1, #0	; 0x0
  5c4184:	eb1aff55 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c4188:	e3500000 	cmp	r0, #0	; 0x0
  5c418c:	caffffcf 	bgt	5c40d0 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x224>
  5c4190:	e1a00007 	mov	r0, r7
  5c4194:	e3a01000 	mov	r1, #0	; 0x0
  5c4198:	ebf72078 	bl	38c380 <_Z10CustomFreePvi>
  5c419c:	eaffffcb 	b	5c40d0 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x224>
  5c41a0:	e59f0010 	ldr	r0, [pc, #16]	; 5c41b8 <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv+0x30c>
  5c41a4:	e08f0000 	add	r0, pc, r0
  5c41a8:	eb19d4e0 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5c41ac:	008c15bc 	.word	0x008c15bc
  5c41b0:	000041b8 	.word	0x000041b8
  5c41b4:	0076a18c 	.word	0x0076a18c
  5c41b8:	0076a138 	.word	0x0076a138
