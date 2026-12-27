/* _ZN4Race5resetEv
 * Race::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32455
 * Address: 0x00480008  Size: 0x284
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32455
 * Status: analysis listing
 */

00480008 <_ZN4Race5resetEv>:
  480008:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  48000c:	e59fa268 	ldr	sl, [pc, #616]	; 48027c <_ZN4Race5resetEv+0x274>
  480010:	e59f3268 	ldr	r3, [pc, #616]	; 480280 <_ZN4Race5resetEv+0x278>
  480014:	e3a07000 	mov	r7, #0	; 0x0
  480018:	e08fa00a 	add	sl, pc, sl
  48001c:	e1a06000 	mov	r6, r0
  480020:	e5807014 	str	r7, [r0, #20]
  480024:	e24dd00c 	sub	sp, sp, #12	; 0xc
  480028:	e79a4003 	ldr	r4, [sl, r3]
  48002c:	e5940000 	ldr	r0, [r4]
  480030:	eb03a6cb 	bl	569b64 <_ZN9Character15clearFollowPathEv>
  480034:	e5942000 	ldr	r2, [r4]
  480038:	e3e03000 	mvn	r3, #0	; 0x0
  48003c:	e58278d4 	str	r7, [r2, #2260]
  480040:	e5942000 	ldr	r2, [r4]
  480044:	e58238d8 	str	r3, [r2, #2264]
  480048:	e596200c 	ldr	r2, [r6, #12]
  48004c:	e5867010 	str	r7, [r6, #16]
  480050:	e1520007 	cmp	r2, r7
  480054:	da00002f 	ble	480118 <_ZN4Race5resetEv+0x110>
  480058:	e1a04006 	mov	r4, r6
  48005c:	e1a08007 	mov	r8, r7
  480060:	e5943018 	ldr	r3, [r4, #24]
  480064:	e1a00003 	mov	r0, r3
  480068:	e5933000 	ldr	r3, [r3]
  48006c:	e1a0e00f 	mov	lr, pc
  480070:	e593f140 	ldr	pc, [r3, #320]
  480074:	e2505000 	subs	r5, r0, #0	; 0x0
  480078:	0a000011 	beq	4800c4 <_ZN4Race5resetEv+0xbc>
  48007c:	e3a01000 	mov	r1, #0	; 0x0
  480080:	e3a02001 	mov	r2, #1	; 0x1
  480084:	ebfe811f 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  480088:	ebfc425f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48008c:	e1a0b000 	mov	fp, r0
  480090:	e5bb30fc 	ldr	r3, [fp, #252]!
  480094:	e153000b 	cmp	r3, fp
  480098:	0a000006 	beq	4800b8 <_ZN4Race5resetEv+0xb0>
  48009c:	e5932008 	ldr	r2, [r3, #8]
  4800a0:	e5939000 	ldr	r9, [r3]
  4800a4:	e1550002 	cmp	r5, r2
  4800a8:	0a00005d 	beq	480224 <_ZN4Race5resetEv+0x21c>
  4800ac:	e15b0009 	cmp	fp, r9
  4800b0:	e1a03009 	mov	r3, r9
  4800b4:	1afffff8 	bne	48009c <_ZN4Race5resetEv+0x94>
  4800b8:	e1a00005 	mov	r0, r5
  4800bc:	e3e01000 	mvn	r1, #0	; 0x0
  4800c0:	ebfd2d4e 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  4800c4:	e5940018 	ldr	r0, [r4, #24]
  4800c8:	e2877001 	add	r7, r7, #1	; 0x1
  4800cc:	eb03a6a4 	bl	569b64 <_ZN9Character15clearFollowPathEv>
  4800d0:	e5943018 	ldr	r3, [r4, #24]
  4800d4:	e3e02000 	mvn	r2, #0	; 0x0
  4800d8:	e1a01008 	mov	r1, r8
  4800dc:	e58388d4 	str	r8, [r3, #2260]
  4800e0:	e5943018 	ldr	r3, [r4, #24]
  4800e4:	e58328d8 	str	r2, [r3, #2264]
  4800e8:	e5940018 	ldr	r0, [r4, #24]
  4800ec:	eb03aad7 	bl	56ac50 <_ZN9Character18setDriveRecklesslyEb>
  4800f0:	e5943018 	ldr	r3, [r4, #24]
  4800f4:	e1a00003 	mov	r0, r3
  4800f8:	e5933000 	ldr	r3, [r3]
  4800fc:	e1a0e00f 	mov	lr, pc
  480100:	e593f0c4 	ldr	pc, [r3, #196]
  480104:	e5848018 	str	r8, [r4, #24]
  480108:	e596300c 	ldr	r3, [r6, #12]
  48010c:	e2844004 	add	r4, r4, #4	; 0x4
  480110:	e1530007 	cmp	r3, r7
  480114:	caffffd1 	bgt	480060 <_ZN4Race5resetEv+0x58>
  480118:	e5960008 	ldr	r0, [r6, #8]
  48011c:	e3a01000 	mov	r1, #0	; 0x0
  480120:	e586100c 	str	r1, [r6, #12]
  480124:	e1500001 	cmp	r0, r1
  480128:	0a000014 	beq	480180 <_ZN4Race5resetEv+0x178>
  48012c:	e3a02001 	mov	r2, #1	; 0x1
  480130:	ebfe80f4 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  480134:	ebfc4234 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  480138:	e5967008 	ldr	r7, [r6, #8]
  48013c:	e1a05000 	mov	r5, r0
  480140:	e5b580fc 	ldr	r8, [r5, #252]!
  480144:	e1580005 	cmp	r8, r5
  480148:	0a000007 	beq	48016c <_ZN4Race5resetEv+0x164>
  48014c:	e5983008 	ldr	r3, [r8, #8]
  480150:	e5984000 	ldr	r4, [r8]
  480154:	e1570003 	cmp	r7, r3
  480158:	0a000039 	beq	480244 <_ZN4Race5resetEv+0x23c>
  48015c:	e1550004 	cmp	r5, r4
  480160:	e1a08004 	mov	r8, r4
  480164:	1afffff8 	bne	48014c <_ZN4Race5resetEv+0x144>
  480168:	e5967008 	ldr	r7, [r6, #8]
  48016c:	e59f3110 	ldr	r3, [pc, #272]	; 480284 <_ZN4Race5resetEv+0x27c>
  480170:	e1a01007 	mov	r1, r7
  480174:	e3a02001 	mov	r2, #1	; 0x1
  480178:	e79a0003 	ldr	r0, [sl, r3]
  48017c:	eb057bac 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  480180:	e5960004 	ldr	r0, [r6, #4]
  480184:	e3500000 	cmp	r0, #0	; 0x0
  480188:	0a000015 	beq	4801e4 <_ZN4Race5resetEv+0x1dc>
  48018c:	e3a01000 	mov	r1, #0	; 0x0
  480190:	e3a02001 	mov	r2, #1	; 0x1
  480194:	ebfe80db 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  480198:	ebfc421b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48019c:	e5967004 	ldr	r7, [r6, #4]
  4801a0:	e1a05000 	mov	r5, r0
  4801a4:	e5b580fc 	ldr	r8, [r5, #252]!
  4801a8:	e1580005 	cmp	r8, r5
  4801ac:	0a000007 	beq	4801d0 <_ZN4Race5resetEv+0x1c8>
  4801b0:	e5983008 	ldr	r3, [r8, #8]
  4801b4:	e5984000 	ldr	r4, [r8]
  4801b8:	e1570003 	cmp	r7, r3
  4801bc:	0a000026 	beq	48025c <_ZN4Race5resetEv+0x254>
  4801c0:	e1550004 	cmp	r5, r4
  4801c4:	e1a08004 	mov	r8, r4
  4801c8:	1afffff8 	bne	4801b0 <_ZN4Race5resetEv+0x1a8>
  4801cc:	e5967004 	ldr	r7, [r6, #4]
  4801d0:	e59f30ac 	ldr	r3, [pc, #172]	; 480284 <_ZN4Race5resetEv+0x27c>
  4801d4:	e1a01007 	mov	r1, r7
  4801d8:	e3a02001 	mov	r2, #1	; 0x1
  4801dc:	e79a0003 	ldr	r0, [sl, r3]
  4801e0:	eb057b93 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  4801e4:	ebfc4208 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4801e8:	e5903004 	ldr	r3, [r0, #4]
  4801ec:	e3530000 	cmp	r3, #0	; 0x0
  4801f0:	0a00001f 	beq	480274 <_ZN4Race5resetEv+0x26c>
  4801f4:	ebfc4204 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4801f8:	e59f4088 	ldr	r4, [pc, #136]	; 480288 <_ZN4Race5resetEv+0x280>
  4801fc:	e08f4004 	add	r4, pc, r4
  480200:	e1a01004 	mov	r1, r4
  480204:	e5900004 	ldr	r0, [r0, #4]
  480208:	eb04f5e2 	bl	5bd998 <_ZN16InGameTextLayout15setRacePositionEPKc>
  48020c:	ebfc41fe 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  480210:	e1a01004 	mov	r1, r4
  480214:	e5900004 	ldr	r0, [r0, #4]
  480218:	e28dd00c 	add	sp, sp, #12	; 0xc
  48021c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  480220:	ea04f4fc 	b	5bd618 <_ZN16InGameTextLayout12setRaceTimerEPKc>
  480224:	e1a00003 	mov	r0, r3
  480228:	e58d3004 	str	r3, [sp, #4]
  48022c:	eb1eec81 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  480230:	e59d3004 	ldr	r3, [sp, #4]
  480234:	e3a01000 	mov	r1, #0	; 0x0
  480238:	e1a00003 	mov	r0, r3
  48023c:	ebfc304f 	bl	38c380 <_Z10CustomFreePvi>
  480240:	eaffff99 	b	4800ac <_ZN4Race5resetEv+0xa4>
  480244:	e1a00008 	mov	r0, r8
  480248:	eb1eec7a 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  48024c:	e1a00008 	mov	r0, r8
  480250:	e3a01000 	mov	r1, #0	; 0x0
  480254:	ebfc3049 	bl	38c380 <_Z10CustomFreePvi>
  480258:	eaffffbf 	b	48015c <_ZN4Race5resetEv+0x154>
  48025c:	e1a00008 	mov	r0, r8
  480260:	eb1eec74 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  480264:	e1a00008 	mov	r0, r8
  480268:	e3a01000 	mov	r1, #0	; 0x0
  48026c:	ebfc3043 	bl	38c380 <_Z10CustomFreePvi>
  480270:	eaffffd2 	b	4801c0 <_ZN4Race5resetEv+0x1b8>
  480274:	e28dd00c 	add	sp, sp, #12	; 0xc
  480278:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  48027c:	00a0548c 	.word	0x00a0548c
  480280:	00003748 	.word	0x00003748
  480284:	00003600 	.word	0x00003600
  480288:	008f42e8 	.word	0x008f42e8
