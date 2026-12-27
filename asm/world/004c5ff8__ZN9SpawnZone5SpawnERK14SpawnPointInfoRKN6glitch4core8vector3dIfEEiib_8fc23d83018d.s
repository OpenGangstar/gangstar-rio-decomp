/* _ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib
 * SpawnZone::Spawn(SpawnPointInfo const&, glitch::core::vector3d<float> const&, int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3425
 * Address: 0x004c5ff8  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3425
 * Status: analysis listing
 */

004c5ff8 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib>:
  4c5ff8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c5ffc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4c6000:	e1a05001 	mov	r5, r1
  4c6004:	e59f41b8 	ldr	r4, [pc, #440]	; 4c61c4 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x1cc>
  4c6008:	e58d0014 	str	r0, [sp, #20]
  4c600c:	e58d2020 	str	r2, [sp, #32]
  4c6010:	e08f4004 	add	r4, pc, r4
  4c6014:	e5912020 	ldr	r2, [r1, #32]
  4c6018:	e5dd1054 	ldrb	r1, [sp, #84]
  4c601c:	e3520000 	cmp	r2, #0	; 0x0
  4c6020:	e58d3024 	str	r3, [sp, #36]
  4c6024:	e5903050 	ldr	r3, [r0, #80]
  4c6028:	15923050 	ldrne	r3, [r2, #80]
  4c602c:	e3510000 	cmp	r1, #0	; 0x0
  4c6030:	1a00004f 	bne	4c6174 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x17c>
  4c6034:	e59f918c 	ldr	r9, [pc, #396]	; 4c61c8 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x1d0>
  4c6038:	e1a00303 	lsl	r0, r3, #6
  4c603c:	e1a03183 	lsl	r3, r3, #3
  4c6040:	e58d3018 	str	r3, [sp, #24]
  4c6044:	e0632000 	rsb	r2, r3, r0
  4c6048:	e58d001c 	str	r0, [sp, #28]
  4c604c:	e7946009 	ldr	r6, [r4, r9]
  4c6050:	e0863002 	add	r3, r6, r2
  4c6054:	e28360b4 	add	r6, r3, #180	; 0xb4
  4c6058:	e593b0b8 	ldr	fp, [r3, #184]
  4c605c:	e593a0b4 	ldr	sl, [r3, #180]
  4c6060:	e15a000b 	cmp	sl, fp
  4c6064:	0a00000e 	beq	4c60a4 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0xac>
  4c6068:	e28a7004 	add	r7, sl, #4	; 0x4
  4c606c:	e15b0007 	cmp	fp, r7
  4c6070:	0a00000b 	beq	4c60a4 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0xac>
  4c6074:	e3a08004 	mov	r8, #4	; 0x4
  4c6078:	ebfaad1a 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4c607c:	e1a01148 	asr	r1, r8, #2
  4c6080:	e2811001 	add	r1, r1, #1	; 0x1
  4c6084:	e2888004 	add	r8, r8, #4	; 0x4
  4c6088:	ebfaed5f 	bl	38160c <__aeabi_idivmod>
  4c608c:	e5973000 	ldr	r3, [r7]
  4c6090:	e79a2101 	ldr	r2, [sl, r1, lsl #2]
  4c6094:	e4872004 	str	r2, [r7], #4
  4c6098:	e15b0007 	cmp	fp, r7
  4c609c:	e78a3101 	str	r3, [sl, r1, lsl #2]
  4c60a0:	1afffff4 	bne	4c6078 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x80>
  4c60a4:	e59f3120 	ldr	r3, [pc, #288]	; 4c61cc <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x1d4>
  4c60a8:	e7943003 	ldr	r3, [r4, r3]
  4c60ac:	e5933000 	ldr	r3, [r3]
  4c60b0:	e1a00003 	mov	r0, r3
  4c60b4:	e5933000 	ldr	r3, [r3]
  4c60b8:	e1a0e00f 	mov	lr, pc
  4c60bc:	e593f140 	ldr	pc, [r3, #320]
  4c60c0:	e59d101c 	ldr	r1, [sp, #28]
  4c60c4:	e59d2018 	ldr	r2, [sp, #24]
  4c60c8:	e7943009 	ldr	r3, [r4, r9]
  4c60cc:	e0628001 	rsb	r8, r2, r1
  4c60d0:	e0833008 	add	r3, r3, r8
  4c60d4:	e59310b8 	ldr	r1, [r3, #184]
  4c60d8:	e59320b4 	ldr	r2, [r3, #180]
  4c60dc:	e0623001 	rsb	r3, r2, r1
  4c60e0:	e1b03123 	lsrs	r3, r3, #2
  4c60e4:	0a000033 	beq	4c61b8 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x1c0>
  4c60e8:	e3a03000 	mov	r3, #0	; 0x0
  4c60ec:	e59fa0dc 	ldr	sl, [pc, #220]	; 4c61d0 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x1d8>
  4c60f0:	e1a07003 	mov	r7, r3
  4c60f4:	ea000008 	b	4c611c <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x124>
  4c60f8:	e5961004 	ldr	r1, [r6, #4]
  4c60fc:	e1a03007 	mov	r3, r7
  4c6100:	e5962000 	ldr	r2, [r6]
  4c6104:	e0622001 	rsb	r2, r2, r1
  4c6108:	e1570142 	cmp	r7, r2, asr #2
  4c610c:	2a000029 	bcs	4c61b8 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x1c0>
  4c6110:	e7942009 	ldr	r2, [r4, r9]
  4c6114:	e0822008 	add	r2, r2, r8
  4c6118:	e59220b4 	ldr	r2, [r2, #180]
  4c611c:	e7923103 	ldr	r3, [r2, r3, lsl #2]
  4c6120:	e2877001 	add	r7, r7, #1	; 0x1
  4c6124:	e3730001 	cmn	r3, #1	; 0x1
  4c6128:	e1a02303 	lsl	r2, r3, #6
  4c612c:	0afffff1 	beq	4c60f8 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x100>
  4c6130:	e794100a 	ldr	r1, [r4, sl]
  4c6134:	e1a00003 	mov	r0, r3
  4c6138:	e0423183 	sub	r3, r2, r3, lsl #3
  4c613c:	e5912010 	ldr	r2, [r1, #16]
  4c6140:	e0823003 	add	r3, r2, r3
  4c6144:	e5932028 	ldr	r2, [r3, #40]
  4c6148:	e5933024 	ldr	r3, [r3, #36]
  4c614c:	e1530002 	cmp	r3, r2
  4c6150:	0a000002 	beq	4c6160 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x168>
  4c6154:	e5933000 	ldr	r3, [r3]
  4c6158:	e3530000 	cmp	r3, #0	; 0x0
  4c615c:	aaffffe5 	bge	4c60f8 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x100>
  4c6160:	ebfff071 	bl	4c232c <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE>
  4c6164:	e3500000 	cmp	r0, #0	; 0x0
  4c6168:	0affffe2 	beq	4c60f8 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x100>
  4c616c:	e1a01000 	mov	r1, r0
  4c6170:	ea000006 	b	4c6190 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x198>
  4c6174:	ebfb2b7a 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4c6178:	e1a01005 	mov	r1, r5
  4c617c:	e5902004 	ldr	r2, [r0, #4]
  4c6180:	e59d0014 	ldr	r0, [sp, #20]
  4c6184:	ebffef6d 	bl	4c1f40 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi>
  4c6188:	e2501000 	subs	r1, r0, #0	; 0x0
  4c618c:	0a000009 	beq	4c61b8 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib+0x1c0>
  4c6190:	e59dc024 	ldr	ip, [sp, #36]
  4c6194:	e1a02005 	mov	r2, r5
  4c6198:	e59d0014 	ldr	r0, [sp, #20]
  4c619c:	e59d3020 	ldr	r3, [sp, #32]
  4c61a0:	e58dc000 	str	ip, [sp]
  4c61a4:	e59dc050 	ldr	ip, [sp, #80]
  4c61a8:	e58dc004 	str	ip, [sp, #4]
  4c61ac:	e3a0c000 	mov	ip, #0	; 0x0
  4c61b0:	e58dc008 	str	ip, [sp, #8]
  4c61b4:	ebfffea1 	bl	4c5c40 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC>
  4c61b8:	e3a00001 	mov	r0, #1	; 0x1
  4c61bc:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4c61c0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c61c4:	009bf494 	.word	0x009bf494
  4c61c8:	000029f4 	.word	0x000029f4
  4c61cc:	00003748 	.word	0x00003748
  4c61d0:	00003600 	.word	0x00003600
