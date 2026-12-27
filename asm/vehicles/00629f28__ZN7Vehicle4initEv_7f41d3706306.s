/* _ZN7Vehicle4initEv
 * Vehicle::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28758
 * Address: 0x00629f28  Size: 0x3e8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 28758
 * Status: analysis listing
 */

00629f28 <_ZN7Vehicle4initEv>:
  629f28:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  629f2c:	ed2d8b02 	vstmdb	sp!, {d8}
  629f30:	e5903184 	ldr	r3, [r0, #388]
  629f34:	e59fa3b8 	ldr	sl, [pc, #952]	; 62a2f4 <_ZN7Vehicle4initEv+0x3cc>
  629f38:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  629f3c:	e3530000 	cmp	r3, #0	; 0x0
  629f40:	e1a04000 	mov	r4, r0
  629f44:	e08fa00a 	add	sl, pc, sl
  629f48:	0a0000e4 	beq	62a2e0 <_ZN7Vehicle4initEv+0x3b8>
  629f4c:	e59432dc 	ldr	r3, [r4, #732]
  629f50:	e3530000 	cmp	r3, #0	; 0x0
  629f54:	da00000a 	ble	629f84 <_ZN7Vehicle4initEv+0x5c>
  629f58:	e3a03000 	mov	r3, #0	; 0x0
  629f5c:	e1a02003 	mov	r2, r3
  629f60:	e1a00003 	mov	r0, r3
  629f64:	e59412e0 	ldr	r1, [r4, #736]
  629f68:	e2822001 	add	r2, r2, #1	; 0x1
  629f6c:	e0811003 	add	r1, r1, r3
  629f70:	e2833050 	add	r3, r3, #80	; 0x50
  629f74:	e5c10034 	strb	r0, [r1, #52]
  629f78:	e59412dc 	ldr	r1, [r4, #732]
  629f7c:	e1510002 	cmp	r1, r2
  629f80:	cafffff7 	bgt	629f64 <_ZN7Vehicle4initEv+0x3c>
  629f84:	e3a05000 	mov	r5, #0	; 0x0
  629f88:	ed9f8ad8 	flds	s16, [pc, #864]
  629f8c:	e1a02005 	mov	r2, r5
  629f90:	e1a00004 	mov	r0, r4
  629f94:	e59410f4 	ldr	r1, [r4, #244]
  629f98:	ed848a24 	fsts	s16, [r4, #144]
  629f9c:	e5845518 	str	r5, [r4, #1304]
  629fa0:	ed848a26 	fsts	s16, [r4, #152]
  629fa4:	e5c450fc 	strb	r5, [r4, #252]
  629fa8:	e5c45164 	strb	r5, [r4, #356]
  629fac:	e5845108 	str	r5, [r4, #264]
  629fb0:	e584510c 	str	r5, [r4, #268]
  629fb4:	e5c45110 	strb	r5, [r4, #272]
  629fb8:	e5c451e8 	strb	r5, [r4, #488]
  629fbc:	e58455ec 	str	r5, [r4, #1516]
  629fc0:	eb000c95 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  629fc4:	e1a00004 	mov	r0, r4
  629fc8:	e1a01005 	mov	r1, r5
  629fcc:	ebfffe01 	bl	6297d8 <_ZN7Vehicle6repairEb>
  629fd0:	e59425e4 	ldr	r2, [r4, #1508]
  629fd4:	e3e03000 	mvn	r3, #0	; 0x0
  629fd8:	e1a00004 	mov	r0, r4
  629fdc:	e58437c8 	str	r3, [r4, #1992]
  629fe0:	e1a01005 	mov	r1, r5
  629fe4:	e58437c4 	str	r3, [r4, #1988]
  629fe8:	e58425d8 	str	r2, [r4, #1496]
  629fec:	e3a02001 	mov	r2, #1	; 0x1
  629ff0:	e5c45795 	strb	r5, [r4, #1941]
  629ff4:	e5c42544 	strb	r2, [r4, #1348]
  629ff8:	e5c456d0 	strb	r5, [r4, #1744]
  629ffc:	e5c454f4 	strb	r5, [r4, #1268]
  62a000:	e58455e0 	str	r5, [r4, #1504]
  62a004:	ebffed91 	bl	625650 <_ZN7Vehicle5SetUvEb>
  62a008:	e1a01005 	mov	r1, r5
  62a00c:	e2840f89 	add	r0, r4, #548	; 0x224
  62a010:	e58454e4 	str	r5, [r4, #1252]
  62a014:	ebffbea3 	bl	619aa8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  62a018:	e1a00004 	mov	r0, r4
  62a01c:	ebffeb7b 	bl	624e10 <_ZN7Vehicle20resetDoorsAnimationsEv>
  62a020:	e59422dc 	ldr	r2, [r4, #732]
  62a024:	e5943008 	ldr	r3, [r4, #8]
  62a028:	e1520005 	cmp	r2, r5
  62a02c:	e3c33802 	bic	r3, r3, #131072	; 0x20000
  62a030:	e5843008 	str	r3, [r4, #8]
  62a034:	da000077 	ble	62a218 <_ZN7Vehicle4initEv+0x2f0>
  62a038:	e59f32b8 	ldr	r3, [pc, #696]	; 62a2f8 <_ZN7Vehicle4initEv+0x3d0>
  62a03c:	e1a07005 	mov	r7, r5
  62a040:	e59f92b4 	ldr	r9, [pc, #692]	; 62a2fc <_ZN7Vehicle4initEv+0x3d4>
  62a044:	e08f3003 	add	r3, pc, r3
  62a048:	e58d300c 	str	r3, [sp, #12]
  62a04c:	e59f32ac 	ldr	r3, [pc, #684]	; 62a300 <_ZN7Vehicle4initEv+0x3d8>
  62a050:	e08f3003 	add	r3, pc, r3
  62a054:	e58d3010 	str	r3, [sp, #16]
  62a058:	e59f32a4 	ldr	r3, [pc, #676]	; 62a304 <_ZN7Vehicle4initEv+0x3dc>
  62a05c:	e08f3003 	add	r3, pc, r3
  62a060:	e58d3014 	str	r3, [sp, #20]
  62a064:	e28d3074 	add	r3, sp, #116	; 0x74
  62a068:	e58d3008 	str	r3, [sp, #8]
  62a06c:	e59432e0 	ldr	r3, [r4, #736]
  62a070:	e0838005 	add	r8, r3, r5
  62a074:	e7933005 	ldr	r3, [r3, r5]
  62a078:	e3530000 	cmp	r3, #0	; 0x0
  62a07c:	0a000061 	beq	62a208 <_ZN7Vehicle4initEv+0x2e0>
  62a080:	ebf6edd8 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  62a084:	e79a1009 	ldr	r1, [sl, r9]
  62a088:	e3a06000 	mov	r6, #0	; 0x0
  62a08c:	e58d6000 	str	r6, [sp]
  62a090:	e1a02006 	mov	r2, r6
  62a094:	e1a03006 	mov	r3, r6
  62a098:	e5911000 	ldr	r1, [r1]
  62a09c:	e3a0c001 	mov	ip, #1	; 0x1
  62a0a0:	e58dc004 	str	ip, [sp, #4]
  62a0a4:	ebf6f0d8 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  62a0a8:	e1a01006 	mov	r1, r6
  62a0ac:	e5880004 	str	r0, [r8, #4]
  62a0b0:	e59432e0 	ldr	r3, [r4, #736]
  62a0b4:	e0833005 	add	r3, r3, r5
  62a0b8:	e5933004 	ldr	r3, [r3, #4]
  62a0bc:	e1a00003 	mov	r0, r3
  62a0c0:	e5933000 	ldr	r3, [r3]
  62a0c4:	e1a0e00f 	mov	lr, pc
  62a0c8:	e593f054 	ldr	pc, [r3, #84]
  62a0cc:	e59432e0 	ldr	r3, [r4, #736]
  62a0d0:	e0833005 	add	r3, r3, r5
  62a0d4:	e5930004 	ldr	r0, [r3, #4]
  62a0d8:	eb01b96b 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  62a0dc:	e5906000 	ldr	r6, [r0]
  62a0e0:	e5963008 	ldr	r3, [r6, #8]
  62a0e4:	e3530000 	cmp	r3, #0	; 0x0
  62a0e8:	0a000068 	beq	62a290 <_ZN7Vehicle4initEv+0x368>
  62a0ec:	e1a00003 	mov	r0, r3
  62a0f0:	e5933000 	ldr	r3, [r3]
  62a0f4:	e1a0e00f 	mov	lr, pc
  62a0f8:	e593f044 	ldr	pc, [r3, #68]
  62a0fc:	e5903000 	ldr	r3, [r0]
  62a100:	e3530000 	cmp	r3, #0	; 0x0
  62a104:	0a000004 	beq	62a11c <_ZN7Vehicle4initEv+0x1f4>
  62a108:	e1a00003 	mov	r0, r3
  62a10c:	e3a01000 	mov	r1, #0	; 0x0
  62a110:	e5933000 	ldr	r3, [r3]
  62a114:	e1a0e00f 	mov	lr, pc
  62a118:	e593f044 	ldr	pc, [r3, #68]
  62a11c:	e59432e0 	ldr	r3, [r4, #736]
  62a120:	e0832005 	add	r2, r3, r5
  62a124:	e7936005 	ldr	r6, [r3, r5]
  62a128:	e5923004 	ldr	r3, [r2, #4]
  62a12c:	e5962000 	ldr	r2, [r6]
  62a130:	e3530000 	cmp	r3, #0	; 0x0
  62a134:	e5928070 	ldr	r8, [r2, #112]
  62a138:	e58d3074 	str	r3, [sp, #116]
  62a13c:	0a000005 	beq	62a158 <_ZN7Vehicle4initEv+0x230>
  62a140:	e5932000 	ldr	r2, [r3]
  62a144:	e3a01001 	mov	r1, #1	; 0x1
  62a148:	e512000c 	ldr	r0, [r2, #-12]
  62a14c:	e2800004 	add	r0, r0, #4	; 0x4
  62a150:	e0830000 	add	r0, r3, r0
  62a154:	ebf572b9 	bl	386c40 <__aeabi_uwrite8+0x610>
  62a158:	e1a00006 	mov	r0, r6
  62a15c:	e59d1008 	ldr	r1, [sp, #8]
  62a160:	e12fff38 	blx	r8
  62a164:	e59d6074 	ldr	r6, [sp, #116]
  62a168:	e3560000 	cmp	r6, #0	; 0x0
  62a16c:	0a00000f 	beq	62a1b0 <_ZN7Vehicle4initEv+0x288>
  62a170:	e5963000 	ldr	r3, [r6]
  62a174:	e3a01001 	mov	r1, #1	; 0x1
  62a178:	e513b00c 	ldr	fp, [r3, #-12]
  62a17c:	e086800b 	add	r8, r6, fp
  62a180:	e2880004 	add	r0, r8, #4	; 0x4
  62a184:	ebf572bb 	bl	386c78 <__aeabi_uwrite8+0x648>
  62a188:	e3500000 	cmp	r0, #0	; 0x0
  62a18c:	1a000007 	bne	62a1b0 <_ZN7Vehicle4initEv+0x288>
  62a190:	e1a00008 	mov	r0, r8
  62a194:	e796300b 	ldr	r3, [r6, fp]
  62a198:	e1a0e00f 	mov	lr, pc
  62a19c:	e593f008 	ldr	pc, [r3, #8]
  62a1a0:	e796300b 	ldr	r3, [r6, fp]
  62a1a4:	e1a00008 	mov	r0, r8
  62a1a8:	e1a0e00f 	mov	lr, pc
  62a1ac:	e593f004 	ldr	pc, [r3, #4]
  62a1b0:	e5942488 	ldr	r2, [r4, #1160]
  62a1b4:	e28d1068 	add	r1, sp, #104	; 0x68
  62a1b8:	e59432e0 	ldr	r3, [r4, #736]
  62a1bc:	e1a020a2 	lsr	r2, r2, #1
  62a1c0:	ee072a90 	fmsr	s15, r2
  62a1c4:	eef87a67 	fuitos	s15, s15
  62a1c8:	e0833005 	add	r3, r3, r5
  62a1cc:	e5933004 	ldr	r3, [r3, #4]
  62a1d0:	e1a00003 	mov	r0, r3
  62a1d4:	e5933000 	ldr	r3, [r3]
  62a1d8:	eef17a67 	fnegs	s15, s15
  62a1dc:	e59330a8 	ldr	r3, [r3, #168]
  62a1e0:	ed8d8a1a 	fsts	s16, [sp, #104]
  62a1e4:	ed8d8a1b 	fsts	s16, [sp, #108]
  62a1e8:	edcd7a1c 	fsts	s15, [sp, #112]
  62a1ec:	e12fff33 	blx	r3
  62a1f0:	e59432e0 	ldr	r3, [r4, #736]
  62a1f4:	e3a01000 	mov	r1, #0	; 0x0
  62a1f8:	e0833005 	add	r3, r3, r5
  62a1fc:	e5930004 	ldr	r0, [r3, #4]
  62a200:	eb01babe 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  62a204:	e59422dc 	ldr	r2, [r4, #732]
  62a208:	e2877001 	add	r7, r7, #1	; 0x1
  62a20c:	e2855050 	add	r5, r5, #80	; 0x50
  62a210:	e1570002 	cmp	r7, r2
  62a214:	baffff94 	blt	62a06c <_ZN7Vehicle4initEv+0x144>
  62a218:	e59f30e8 	ldr	r3, [pc, #232]	; 62a308 <_ZN7Vehicle4initEv+0x3e0>
  62a21c:	e79a6003 	ldr	r6, [sl, r3]
  62a220:	e5965000 	ldr	r5, [r6]
  62a224:	e3550000 	cmp	r5, #0	; 0x0
  62a228:	0a00001f 	beq	62a2ac <_ZN7Vehicle4initEv+0x384>
  62a22c:	e28d7040 	add	r7, sp, #64	; 0x40
  62a230:	e59423b4 	ldr	r2, [r4, #948]
  62a234:	e3a03000 	mov	r3, #0	; 0x0
  62a238:	e1a00007 	mov	r0, r7
  62a23c:	e1a01005 	mov	r1, r5
  62a240:	e28d6018 	add	r6, sp, #24	; 0x18
  62a244:	ebfc5bd8 	bl	5411ac <_ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE>
  62a248:	e1a01007 	mov	r1, r7
  62a24c:	e2840e3e 	add	r0, r4, #992	; 0x3e0
  62a250:	eb0bb9cb 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  62a254:	e1a00007 	mov	r0, r7
  62a258:	eb0bb966 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  62a25c:	e1a01005 	mov	r1, r5
  62a260:	e1a00006 	mov	r0, r6
  62a264:	e59423b0 	ldr	r2, [r4, #944]
  62a268:	e3a03000 	mov	r3, #0	; 0x0
  62a26c:	ebfc5bce 	bl	5411ac <_ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE>
  62a270:	e2840fee 	add	r0, r4, #952	; 0x3b8
  62a274:	e1a01006 	mov	r1, r6
  62a278:	eb0bb9c1 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  62a27c:	e1a00006 	mov	r0, r6
  62a280:	eb0bb95c 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  62a284:	e28dd07c 	add	sp, sp, #124	; 0x7c
  62a288:	ecbd8b02 	vldmia	sp!, {d8}
  62a28c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  62a290:	e59d3014 	ldr	r3, [sp, #20]
  62a294:	e3a010a6 	mov	r1, #166	; 0xa6
  62a298:	e59d000c 	ldr	r0, [sp, #12]
  62a29c:	e59d2010 	ldr	r2, [sp, #16]
  62a2a0:	ebf51c36 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  62a2a4:	e5963008 	ldr	r3, [r6, #8]
  62a2a8:	eaffff8f 	b	62a0ec <_ZN7Vehicle4initEv+0x1c4>
  62a2ac:	eb0b9909 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  62a2b0:	e59f1054 	ldr	r1, [pc, #84]	; 62a30c <_ZN7Vehicle4initEv+0x3e4>
  62a2b4:	e30021df 	movw	r2, #479	; 0x1df
  62a2b8:	e3a03001 	mov	r3, #1	; 0x1
  62a2bc:	e08f1001 	add	r1, pc, r1
  62a2c0:	e1a07000 	mov	r7, r0
  62a2c4:	e3a00f56 	mov	r0, #344	; 0x158
  62a2c8:	ebf587f7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  62a2cc:	e1a01007 	mov	r1, r7
  62a2d0:	e1a05000 	mov	r5, r0
  62a2d4:	ebfc58cd 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  62a2d8:	e5865000 	str	r5, [r6]
  62a2dc:	eaffffd2 	b	62a22c <_ZN7Vehicle4initEv+0x304>
  62a2e0:	e5903000 	ldr	r3, [r0]
  62a2e4:	e1a0e00f 	mov	lr, pc
  62a2e8:	e593f138 	ldr	pc, [r3, #312]
  62a2ec:	eaffff16 	b	629f4c <_ZN7Vehicle4initEv+0x24>
  62a2f0:	00000000 	.word	0x00000000
  62a2f4:	0085b560 	.word	0x0085b560
  62a2f8:	006ffd50 	.word	0x006ffd50
  62a2fc:	00002fcc 	.word	0x00002fcc
  62a300:	0072bdd8 	.word	0x0072bdd8
  62a304:	006ffd74 	.word	0x006ffd74
  62a308:	00001ad4 	.word	0x00001ad4
  62a30c:	006ffc7c 	.word	0x006ffc7c
