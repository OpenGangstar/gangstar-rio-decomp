/* _ZN9EngineCar15getCurrentSpeedEf
 * EngineCar::getCurrentSpeed(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9056
 * Address: 0x004fc098  Size: 0x228
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9056
 * Status: analysis listing
 */

004fc098 <_ZN9EngineCar15getCurrentSpeedEf>:
  4fc098:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4fc09c:	ed2d8b02 	vstmdb	sp!, {d8}
  4fc0a0:	e5903164 	ldr	r3, [r0, #356]
  4fc0a4:	ee071a10 	fmsr	s14, r1
  4fc0a8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4fc0ac:	e1a04000 	mov	r4, r0
  4fc0b0:	e3530000 	cmp	r3, #0	; 0x0
  4fc0b4:	ed908a5b 	flds	s16, [r0, #364]
  4fc0b8:	da000010 	ble	4fc100 <_ZN9EngineCar15getCurrentSpeedEf+0x68>
  4fc0bc:	ee063a10 	fmsr	s12, r3
  4fc0c0:	eef87ac6 	fsitos	s15, s12
  4fc0c4:	eddf6a78 	flds	s13, [pc, #480]
  4fc0c8:	ed9f8a78 	flds	s16, [pc, #480]
  4fc0cc:	ee477a26 	fmacs	s15, s14, s13
  4fc0d0:	eefd7ae7 	ftosizs	s15, s15
  4fc0d4:	ee173a90 	fmrs	r3, s15
  4fc0d8:	e3530000 	cmp	r3, #0	; 0x0
  4fc0dc:	edc47a59 	fsts	s15, [r4, #356]
  4fc0e0:	b3a03000 	movlt	r3, #0	; 0x0
  4fc0e4:	b5803164 	strlt	r3, [r0, #356]
  4fc0e8:	eddf7a71 	flds	s15, [pc, #452]
  4fc0ec:	ee686a27 	fmuls	s13, s16, s15
  4fc0f0:	ee160a90 	fmrs	r0, s13
  4fc0f4:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4fc0f8:	ecbd8b02 	vldmia	sp!, {d8}
  4fc0fc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4fc100:	e5903160 	ldr	r3, [r0, #352]
  4fc104:	e3530000 	cmp	r3, #0	; 0x0
  4fc108:	da000018 	ble	4fc170 <_ZN9EngineCar15getCurrentSpeedEf+0xd8>
  4fc10c:	ee063a90 	fmsr	s13, r3
  4fc110:	eef87ae6 	fsitos	s15, s13
  4fc114:	eddf6a64 	flds	s13, [pc, #400]
  4fc118:	e3a02000 	mov	r2, #0	; 0x0
  4fc11c:	e5c02169 	strb	r2, [r0, #361]
  4fc120:	ee477a26 	fmacs	s15, s14, s13
  4fc124:	eefd7ae7 	ftosizs	s15, s15
  4fc128:	ee173a90 	fmrs	r3, s15
  4fc12c:	e1530002 	cmp	r3, r2
  4fc130:	edc47a58 	fsts	s15, [r4, #352]
  4fc134:	b5802160 	strlt	r2, [r0, #352]
  4fc138:	bef77a00 	fconstslt	s15, #112
  4fc13c:	ba000009 	blt	4fc168 <_ZN9EngineCar15getCurrentSpeedEf+0xd0>
  4fc140:	ee073a90 	fmsr	s15, r3
  4fc144:	eeb87ae7 	fsitos	s14, s15
  4fc148:	eddf7a5a 	flds	s15, [pc, #360]
  4fc14c:	eec77a27 	fdivs	s15, s14, s15
  4fc150:	eeb77a00 	fconsts	s14, #112
  4fc154:	ee777a87 	fadds	s15, s15, s14
  4fc158:	eef47ac7 	fcmpes	s15, s14
  4fc15c:	eef1fa10 	fmstat
  4fc160:	cef07a47 	fcpysgt	s15, s14
  4fc164:	da000032 	ble	4fc234 <_ZN9EngineCar15getCurrentSpeedEf+0x19c>
  4fc168:	ee288a27 	fmuls	s16, s16, s15
  4fc16c:	eaffffdd 	b	4fc0e8 <_ZN9EngineCar15getCurrentSpeedEf+0x50>
  4fc170:	e5d0315c 	ldrb	r3, [r0, #348]
  4fc174:	e3a02000 	mov	r2, #0	; 0x0
  4fc178:	e5c02169 	strb	r2, [r0, #361]
  4fc17c:	e1530002 	cmp	r3, r2
  4fc180:	1a000031 	bne	4fc24c <_ZN9EngineCar15getCurrentSpeedEf+0x1b4>
  4fc184:	e5942170 	ldr	r2, [r4, #368]
  4fc188:	e5943174 	ldr	r3, [r4, #372]
  4fc18c:	e1520003 	cmp	r2, r3
  4fc190:	01a05004 	moveq	r5, r4
  4fc194:	0a000004 	beq	4fc1ac <_ZN9EngineCar15getCurrentSpeedEf+0x114>
  4fc198:	e2840e17 	add	r0, r4, #368	; 0x170
  4fc19c:	eb00634b 	bl	514ed0 <_ZNKSt6vectorIP8TrainCar13GameAllocatorIS1_EE4sizeEv>
  4fc1a0:	e5943170 	ldr	r3, [r4, #368]
  4fc1a4:	e2400001 	sub	r0, r0, #1	; 0x1
  4fc1a8:	e7935100 	ldr	r5, [r3, r0, lsl #2]
  4fc1ac:	e595314c 	ldr	r3, [r5, #332]
  4fc1b0:	e3530002 	cmp	r3, #2	; 0x2
  4fc1b4:	8affffcb 	bhi	4fc0e8 <_ZN9EngineCar15getCurrentSpeedEf+0x50>
  4fc1b8:	e3a01000 	mov	r1, #0	; 0x0
  4fc1bc:	e28d700c 	add	r7, sp, #12	; 0xc
  4fc1c0:	e5940158 	ldr	r0, [r4, #344]
  4fc1c4:	e1a02007 	mov	r2, r7
  4fc1c8:	eddf7a38 	flds	s15, [pc, #224]
  4fc1cc:	edcd7a05 	fsts	s15, [sp, #20]
  4fc1d0:	edcd7a03 	fsts	s15, [sp, #12]
  4fc1d4:	edcd7a04 	fsts	s15, [sp, #16]
  4fc1d8:	ebfecb33 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  4fc1dc:	e1a01005 	mov	r1, r5
  4fc1e0:	e5953000 	ldr	r3, [r5]
  4fc1e4:	e1a0000d 	mov	r0, sp
  4fc1e8:	e1a0600d 	mov	r6, sp
  4fc1ec:	e1a0e00f 	mov	lr, pc
  4fc1f0:	e593f06c 	ldr	pc, [r3, #108]
  4fc1f4:	e1a00007 	mov	r0, r7
  4fc1f8:	e1a0100d 	mov	r1, sp
  4fc1fc:	ebfbe2f3 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  4fc200:	eddf6a2d 	flds	s13, [pc, #180]
  4fc204:	edd47a5b 	flds	s15, [r4, #364]
  4fc208:	eeb67a00 	fconsts	s14, #96
  4fc20c:	ee060a10 	fmsr	s12, r0
  4fc210:	eec66a26 	fdivs	s13, s12, s13
  4fc214:	ee278aa6 	fmuls	s16, s15, s13
  4fc218:	eef47a48 	fcmps	s15, s16
  4fc21c:	eef1fa10 	fmstat
  4fc220:	4eb08a67 	fcpysmi	s16, s15
  4fc224:	eeb48a47 	fcmps	s16, s14
  4fc228:	eef1fa10 	fmstat
  4fc22c:	4eb08a47 	fcpysmi	s16, s14
  4fc230:	eaffffac 	b	4fc0e8 <_ZN9EngineCar15getCurrentSpeedEf+0x50>
  4fc234:	eef57a40 	fcmpzs	s15
  4fc238:	ed9f7a1c 	flds	s14, [pc, #112]
  4fc23c:	eef1fa10 	fmstat
  4fc240:	4ef07a47 	fcpysmi	s15, s14
  4fc244:	ee288a27 	fmuls	s16, s16, s15
  4fc248:	eaffffa6 	b	4fc0e8 <_ZN9EngineCar15getCurrentSpeedEf+0x50>
  4fc24c:	e5900158 	ldr	r0, [r0, #344]
  4fc250:	e594514c 	ldr	r5, [r4, #332]
  4fc254:	e28000a4 	add	r0, r0, #164	; 0xa4
  4fc258:	eb005f1b 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  4fc25c:	e2400004 	sub	r0, r0, #4	; 0x4
  4fc260:	e1550000 	cmp	r5, r0
  4fc264:	3a00000c 	bcc	4fc29c <_ZN9EngineCar15getCurrentSpeedEf+0x204>
  4fc268:	e5940158 	ldr	r0, [r4, #344]
  4fc26c:	e594514c 	ldr	r5, [r4, #332]
  4fc270:	e28000a4 	add	r0, r0, #164	; 0xa4
  4fc274:	eb005f14 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  4fc278:	e2400004 	sub	r0, r0, #4	; 0x4
  4fc27c:	e1550000 	cmp	r5, r0
  4fc280:	3affff98 	bcc	4fc0e8 <_ZN9EngineCar15getCurrentSpeedEf+0x50>
  4fc284:	e5940158 	ldr	r0, [r4, #344]
  4fc288:	e1a05004 	mov	r5, r4
  4fc28c:	e28000a4 	add	r0, r0, #164	; 0xa4
  4fc290:	eb005f0d 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  4fc294:	e2401001 	sub	r1, r0, #1	; 0x1
  4fc298:	eaffffc7 	b	4fc1bc <_ZN9EngineCar15getCurrentSpeedEf+0x124>
  4fc29c:	e5d4315c 	ldrb	r3, [r4, #348]
  4fc2a0:	e3530000 	cmp	r3, #0	; 0x0
  4fc2a4:	1affff8f 	bne	4fc0e8 <_ZN9EngineCar15getCurrentSpeedEf+0x50>
  4fc2a8:	eaffffb5 	b	4fc184 <_ZN9EngineCar15getCurrentSpeedEf+0xec>
  4fc2ac:	c47a0000 	.word	0xc47a0000
  4fc2b0:	00000000 	.word	0x00000000
  4fc2b4:	42c80000 	.word	0x42c80000
  4fc2b8:	c53b8000 	.word	0xc53b8000
  4fc2bc:	4b742400 	.word	0x4b742400
