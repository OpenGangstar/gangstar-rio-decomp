/* _ZN4Item6UpdateEi
 * Item::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36206
 * Address: 0x0048b0e4  Size: 0x1e0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36206
 * Status: analysis listing
 */

0048b0e4 <_ZN4Item6UpdateEi>:
  48b0e4:	e92d4030 	push	{r4, r5, lr}
  48b0e8:	e5d03088 	ldrb	r3, [r0, #136]
  48b0ec:	e24dd014 	sub	sp, sp, #20	; 0x14
  48b0f0:	e1a04000 	mov	r4, r0
  48b0f4:	e3530000 	cmp	r3, #0	; 0x0
  48b0f8:	e1a05001 	mov	r5, r1
  48b0fc:	13a03000 	movne	r3, #0	; 0x0
  48b100:	15c03088 	strbne	r3, [r0, #136]
  48b104:	0a000001 	beq	48b110 <_ZN4Item6UpdateEi+0x2c>
  48b108:	e28dd014 	add	sp, sp, #20	; 0x14
  48b10c:	e8bd8030 	pop	{r4, r5, pc}
  48b110:	e5903000 	ldr	r3, [r0]
  48b114:	e1a0e00f 	mov	lr, pc
  48b118:	e593f068 	ldr	pc, [r3, #104]
  48b11c:	e3500000 	cmp	r0, #0	; 0x0
  48b120:	1a00003c 	bne	48b218 <_ZN4Item6UpdateEi+0x134>
  48b124:	e1a00004 	mov	r0, r4
  48b128:	eb00019e 	bl	48b7a8 <_ZNK4Item8unlockedEv>
  48b12c:	e3500000 	cmp	r0, #0	; 0x0
  48b130:	0a00001c 	beq	48b1a8 <_ZN4Item6UpdateEi+0xc4>
  48b134:	e5942050 	ldr	r2, [r4, #80]
  48b138:	e300316f 	movw	r3, #367	; 0x16f
  48b13c:	e1520003 	cmp	r2, r3
  48b140:	0a000043 	beq	48b254 <_ZN4Item6UpdateEi+0x170>
  48b144:	e28d5004 	add	r5, sp, #4	; 0x4
  48b148:	e1a01004 	mov	r1, r4
  48b14c:	e5943000 	ldr	r3, [r4]
  48b150:	e1a00005 	mov	r0, r5
  48b154:	e1a0e00f 	mov	lr, pc
  48b158:	e593f06c 	ldr	pc, [r3, #108]
  48b15c:	eb01d910 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  48b160:	eb01e394 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  48b164:	e5903000 	ldr	r3, [r0]
  48b168:	e1a0e00f 	mov	lr, pc
  48b16c:	e593f0a4 	ldr	pc, [r3, #164]
  48b170:	e1a01000 	mov	r1, r0
  48b174:	e1a00005 	mov	r0, r5
  48b178:	ebfda714 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  48b17c:	e5943008 	ldr	r3, [r4, #8]
  48b180:	e3130002 	tst	r3, #2	; 0x2
  48b184:	ee070a90 	fmsr	s15, r0
  48b188:	1a000026 	bne	48b228 <_ZN4Item6UpdateEi+0x144>
  48b18c:	ed9f7a4b 	flds	s14, [pc, #300]
  48b190:	eef47ac7 	fcmpes	s15, s14
  48b194:	eef1fa10 	fmstat
  48b198:	8affffda 	bhi	48b108 <_ZN4Item6UpdateEi+0x24>
  48b19c:	e1a00004 	mov	r0, r4
  48b1a0:	eb000048 	bl	48b2c8 <_ZN4Item4showEv>
  48b1a4:	eaffffd7 	b	48b108 <_ZN4Item6UpdateEi+0x24>
  48b1a8:	e5942050 	ldr	r2, [r4, #80]
  48b1ac:	e300316f 	movw	r3, #367	; 0x16f
  48b1b0:	e1520003 	cmp	r2, r3
  48b1b4:	0a00003c 	beq	48b2ac <_ZN4Item6UpdateEi+0x1c8>
  48b1b8:	e5942094 	ldr	r2, [r4, #148]
  48b1bc:	e5943090 	ldr	r3, [r4, #144]
  48b1c0:	e0855002 	add	r5, r5, r2
  48b1c4:	e5845094 	str	r5, [r4, #148]
  48b1c8:	e1550003 	cmp	r5, r3
  48b1cc:	3affffcd 	bcc	48b108 <_ZN4Item6UpdateEi+0x24>
  48b1d0:	e3530000 	cmp	r3, #0	; 0x0
  48b1d4:	0affffcb 	beq	48b108 <_ZN4Item6UpdateEi+0x24>
  48b1d8:	e1a00004 	mov	r0, r4
  48b1dc:	eb00016e 	bl	48b79c <_ZN4Item6unlockEv>
  48b1e0:	e5943008 	ldr	r3, [r4, #8]
  48b1e4:	e3833020 	orr	r3, r3, #32	; 0x20
  48b1e8:	e5843008 	str	r3, [r4, #8]
  48b1ec:	ebfbfe41 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  48b1f0:	e59000c8 	ldr	r0, [r0, #200]
  48b1f4:	e3500000 	cmp	r0, #0	; 0x0
  48b1f8:	0a000002 	beq	48b208 <_ZN4Item6UpdateEi+0x124>
  48b1fc:	e1a01004 	mov	r1, r4
  48b200:	e3a02001 	mov	r2, #1	; 0x1
  48b204:	ebfea5db 	bl	434978 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  48b208:	ebfc15ff 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48b20c:	e1a01004 	mov	r1, r4
  48b210:	ebff29bb 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  48b214:	eaffffbb 	b	48b108 <_ZN4Item6UpdateEi+0x24>
  48b218:	e1a00004 	mov	r0, r4
  48b21c:	e1a01005 	mov	r1, r5
  48b220:	ebfd02fa 	bl	3cbe10 <_ZN11LevelObject6UpdateEi>
  48b224:	eaffffbe 	b	48b124 <_ZN4Item6UpdateEi+0x40>
  48b228:	ed9f7a24 	flds	s14, [pc, #144]
  48b22c:	eef47ac7 	fcmpes	s15, s14
  48b230:	eef1fa10 	fmstat
  48b234:	daffffb3 	ble	48b108 <_ZN4Item6UpdateEi+0x24>
  48b238:	e3130c02 	tst	r3, #512	; 0x200
  48b23c:	13833b02 	orrne	r3, r3, #2048	; 0x800
  48b240:	15843008 	strne	r3, [r4, #8]
  48b244:	1affffaf 	bne	48b108 <_ZN4Item6UpdateEi+0x24>
  48b248:	e1a00004 	mov	r0, r4
  48b24c:	eb000051 	bl	48b398 <_ZN4Item4hideEv>
  48b250:	eaffffac 	b	48b108 <_ZN4Item6UpdateEi+0x24>
  48b254:	ebfc1742 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  48b258:	e5903004 	ldr	r3, [r0, #4]
  48b25c:	e3530000 	cmp	r3, #0	; 0x0
  48b260:	1affffb7 	bne	48b144 <_ZN4Item6UpdateEi+0x60>
  48b264:	e1a00004 	mov	r0, r4
  48b268:	eb000135 	bl	48b744 <_ZN4Item4lockEv>
  48b26c:	e5942008 	ldr	r2, [r4, #8]
  48b270:	e5943090 	ldr	r3, [r4, #144]
  48b274:	e3c22020 	bic	r2, r2, #32	; 0x20
  48b278:	e5842008 	str	r2, [r4, #8]
  48b27c:	e2433001 	sub	r3, r3, #1	; 0x1
  48b280:	e5843094 	str	r3, [r4, #148]
  48b284:	ebfbfe1b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  48b288:	e59000c8 	ldr	r0, [r0, #200]
  48b28c:	e3500000 	cmp	r0, #0	; 0x0
  48b290:	0a000001 	beq	48b29c <_ZN4Item6UpdateEi+0x1b8>
  48b294:	e1a01004 	mov	r1, r4
  48b298:	ebfea6f2 	bl	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  48b29c:	ebfc15da 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48b2a0:	e1a01004 	mov	r1, r4
  48b2a4:	ebff29bc 	bl	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
  48b2a8:	eaffff96 	b	48b108 <_ZN4Item6UpdateEi+0x24>
  48b2ac:	ebfc172c 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  48b2b0:	e5903004 	ldr	r3, [r0, #4]
  48b2b4:	e3530000 	cmp	r3, #0	; 0x0
  48b2b8:	0affff92 	beq	48b108 <_ZN4Item6UpdateEi+0x24>
  48b2bc:	eaffffbd 	b	48b1b8 <_ZN4Item6UpdateEi+0xd4>
  48b2c0:	4bbebc20 	.word	0x4bbebc20
