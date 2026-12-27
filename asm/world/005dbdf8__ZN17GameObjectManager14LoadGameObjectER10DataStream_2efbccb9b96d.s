/* _ZN17GameObjectManager14LoadGameObjectER10DataStream
 * GameObjectManager::LoadGameObject(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7455
 * Address: 0x005dbdf8  Size: 0x1630
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 7455
 * Status: analysis listing
 */

005dbdf8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream>:
  5dbdf8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5dbdfc:	e1a05000 	mov	r5, r0
  5dbe00:	e24ddf76 	sub	sp, sp, #472	; 0x1d8
  5dbe04:	e1a00001 	mov	r0, r1
  5dbe08:	e1a07001 	mov	r7, r1
  5dbe0c:	ebfd66d8 	bl	535974 <_ZN10DataStream5Peek4Ev>
  5dbe10:	e59f8ed4 	ldr	r8, [pc, #3796]	; 5dccec <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xef4>
  5dbe14:	e08f8008 	add	r8, pc, r8
  5dbe18:	e2504000 	subs	r4, r0, #0	; 0x0
  5dbe1c:	0a00007b 	beq	5dc010 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x218>
  5dbe20:	e3540005 	cmp	r4, #5	; 0x5
  5dbe24:	0a0000d9 	beq	5dc190 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x398>
  5dbe28:	e3540006 	cmp	r4, #6	; 0x6
  5dbe2c:	0a0000f8 	beq	5dc214 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x41c>
  5dbe30:	e3540007 	cmp	r4, #7	; 0x7
  5dbe34:	0a0000a7 	beq	5dc0d8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x2e0>
  5dbe38:	e3540008 	cmp	r4, #8	; 0x8
  5dbe3c:	0a000115 	beq	5dc298 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x4a0>
  5dbe40:	e3540004 	cmp	r4, #4	; 0x4
  5dbe44:	0a00014d 	beq	5dc380 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x588>
  5dbe48:	e3540009 	cmp	r4, #9	; 0x9
  5dbe4c:	0a00018c 	beq	5dc484 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x68c>
  5dbe50:	e354000a 	cmp	r4, #10	; 0xa
  5dbe54:	0a0001c9 	beq	5dc580 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x788>
  5dbe58:	e354000b 	cmp	r4, #11	; 0xb
  5dbe5c:	0a0001fb 	beq	5dc650 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x858>
  5dbe60:	e3540015 	cmp	r4, #21	; 0x15
  5dbe64:	0a00015a 	beq	5dc3d4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x5dc>
  5dbe68:	e3540016 	cmp	r4, #22	; 0x16
  5dbe6c:	0a00020e 	beq	5dc6ac <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x8b4>
  5dbe70:	e354000c 	cmp	r4, #12	; 0xc
  5dbe74:	0a00021f 	beq	5dc6f8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x900>
  5dbe78:	e3540010 	cmp	r4, #16	; 0x10
  5dbe7c:	0a000245 	beq	5dc798 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x9a0>
  5dbe80:	e3540014 	cmp	r4, #20	; 0x14
  5dbe84:	0a000258 	beq	5dc7ec <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x9f4>
  5dbe88:	e3540017 	cmp	r4, #23	; 0x17
  5dbe8c:	0a000296 	beq	5dc8ec <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xaf4>
  5dbe90:	e3540018 	cmp	r4, #24	; 0x18
  5dbe94:	0a0002c8 	beq	5dc9bc <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xbc4>
  5dbe98:	e3540019 	cmp	r4, #25	; 0x19
  5dbe9c:	0a0002f6 	beq	5dca7c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xc84>
  5dbea0:	e354000d 	cmp	r4, #13	; 0xd
  5dbea4:	0a000307 	beq	5dcac8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xcd0>
  5dbea8:	e354001e 	cmp	r4, #30	; 0x1e
  5dbeac:	0a000342 	beq	5dcbbc <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xdc4>
  5dbeb0:	e354001f 	cmp	r4, #31	; 0x1f
  5dbeb4:	0a00015f 	beq	5dc438 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x640>
  5dbeb8:	e3540020 	cmp	r4, #32	; 0x20
  5dbebc:	0a000351 	beq	5dcc08 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe10>
  5dbec0:	e3540022 	cmp	r4, #34	; 0x22
  5dbec4:	0a000362 	beq	5dcc54 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe5c>
  5dbec8:	e3540021 	cmp	r4, #33	; 0x21
  5dbecc:	0a000373 	beq	5dcca0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xea8>
  5dbed0:	e354001b 	cmp	r4, #27	; 0x1b
  5dbed4:	0a0003ac 	beq	5dcd8c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf94>
  5dbed8:	e354001c 	cmp	r4, #28	; 0x1c
  5dbedc:	0a000403 	beq	5dcef0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x10f8>
  5dbee0:	e354001d 	cmp	r4, #29	; 0x1d
  5dbee4:	0a000424 	beq	5dcf7c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1184>
  5dbee8:	e3540023 	cmp	r4, #35	; 0x23
  5dbeec:	0a000437 	beq	5dcfd0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x11d8>
  5dbef0:	e3540026 	cmp	r4, #38	; 0x26
  5dbef4:	0a00044b 	beq	5dd028 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1230>
  5dbef8:	e3540024 	cmp	r4, #36	; 0x24
  5dbefc:	0a000459 	beq	5dd068 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1270>
  5dbf00:	e3540027 	cmp	r4, #39	; 0x27
  5dbf04:	0a000467 	beq	5dd0a8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x12b0>
  5dbf08:	e354002a 	cmp	r4, #42	; 0x2a
  5dbf0c:	0a000475 	beq	5dd0e8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x12f0>
  5dbf10:	e3540025 	cmp	r4, #37	; 0x25
  5dbf14:	0a000483 	beq	5dd128 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1330>
  5dbf18:	e3540003 	cmp	r4, #3	; 0x3
  5dbf1c:	0a0004bd 	beq	5dd218 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1420>
  5dbf20:	e354000e 	cmp	r4, #14	; 0xe
  5dbf24:	0a0004cb 	beq	5dd258 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1460>
  5dbf28:	e354000f 	cmp	r4, #15	; 0xf
  5dbf2c:	0a0004f1 	beq	5dd2f8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1500>
  5dbf30:	e3540028 	cmp	r4, #40	; 0x28
  5dbf34:	0a000514 	beq	5dd38c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1594>
  5dbf38:	e3540029 	cmp	r4, #41	; 0x29
  5dbf3c:	0a000489 	beq	5dd168 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1370>
  5dbf40:	e59f3e2c 	ldr	r3, [pc, #3628]	; 5dcd74 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf7c>
  5dbf44:	e1a01007 	mov	r1, r7
  5dbf48:	e1a0000d 	mov	r0, sp
  5dbf4c:	e3a06000 	mov	r6, #0	; 0x0
  5dbf50:	e58d600c 	str	r6, [sp, #12]
  5dbf54:	e7983003 	ldr	r3, [r8, r3]
  5dbf58:	e58d6010 	str	r6, [sp, #16]
  5dbf5c:	e283300c 	add	r3, r3, #12	; 0xc
  5dbf60:	e58d6014 	str	r6, [sp, #20]
  5dbf64:	e58d3034 	str	r3, [sp, #52]
  5dbf68:	e58d3004 	str	r3, [sp, #4]
  5dbf6c:	e58d3028 	str	r3, [sp, #40]
  5dbf70:	e58d3030 	str	r3, [sp, #48]
  5dbf74:	ebf90ef0 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5dbf78:	e59f1d70 	ldr	r1, [pc, #3440]	; 5dccf0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xef8>
  5dbf7c:	e3a03001 	mov	r3, #1	; 0x1
  5dbf80:	e3a02fba 	mov	r2, #744	; 0x2e8
  5dbf84:	e3a0006c 	mov	r0, #108	; 0x6c
  5dbf88:	e08f1001 	add	r1, pc, r1
  5dbf8c:	ebf6c0c6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dbf90:	e3a01001 	mov	r1, #1	; 0x1
  5dbf94:	e1a07000 	mov	r7, r0
  5dbf98:	ebf7ba42 	bl	3ca8a8 <_ZN11LevelObjectC1Eb>
  5dbf9c:	e1a02006 	mov	r2, r6
  5dbfa0:	e1a0100d 	mov	r1, sp
  5dbfa4:	e1a00007 	mov	r0, r7
  5dbfa8:	e2646020 	rsb	r6, r4, #32	; 0x20
  5dbfac:	ebf7bb59 	bl	3cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  5dbfb0:	e5973000 	ldr	r3, [r7]
  5dbfb4:	e1a00007 	mov	r0, r7
  5dbfb8:	e1a0e00f 	mov	lr, pc
  5dbfbc:	e593f03c 	ldr	pc, [r3, #60]
  5dbfc0:	e1a0000d 	mov	r0, sp
  5dbfc4:	ebfffddb 	bl	5db738 <_ZN7Structs15GameObjectBasicD1Ev>
  5dbfc8:	e597c050 	ldr	ip, [r7, #80]
  5dbfcc:	e5950010 	ldr	r0, [r5, #16]
  5dbfd0:	e3a01001 	mov	r1, #1	; 0x1
  5dbfd4:	e2548020 	subs	r8, r4, #32	; 0x20
  5dbfd8:	e244500e 	sub	r5, r4, #14	; 0xe
  5dbfdc:	e1a0a30c 	lsl	sl, ip, #6
  5dbfe0:	e1a03631 	lsr	r3, r1, r6
  5dbfe4:	51a03811 	lslpl	r3, r1, r8
  5dbfe8:	e1a02411 	lsl	r2, r1, r4
  5dbfec:	e04ac18c 	sub	ip, sl, ip, lsl #3
  5dbff0:	e1550001 	cmp	r5, r1
  5dbff4:	e080000c 	add	r0, r0, ip
  5dbff8:	93a07000 	movls	r7, #0	; 0x0
  5dbffc:	e1c081d8 	ldrd	r8, [r0, #24]
  5dc000:	e1884002 	orr	r4, r8, r2
  5dc004:	e1895003 	orr	r5, r9, r3
  5dc008:	e1c041f8 	strd	r4, [r0, #24]
  5dc00c:	ea00002e 	b	5dc0cc <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x2d4>
  5dc010:	e59f3d5c 	ldr	r3, [pc, #3420]	; 5dcd74 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf7c>
  5dc014:	e1a01007 	mov	r1, r7
  5dc018:	e1a0000d 	mov	r0, sp
  5dc01c:	e58d400c 	str	r4, [sp, #12]
  5dc020:	e58d4010 	str	r4, [sp, #16]
  5dc024:	e7983003 	ldr	r3, [r8, r3]
  5dc028:	e58d4014 	str	r4, [sp, #20]
  5dc02c:	e283300c 	add	r3, r3, #12	; 0xc
  5dc030:	e58d3034 	str	r3, [sp, #52]
  5dc034:	e58d3004 	str	r3, [sp, #4]
  5dc038:	e58d3028 	str	r3, [sp, #40]
  5dc03c:	e58d3030 	str	r3, [sp, #48]
  5dc040:	ebf90ebd 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5dc044:	e59f1ca8 	ldr	r1, [pc, #3240]	; 5dccf4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xefc>
  5dc048:	e3a03001 	mov	r3, #1	; 0x1
  5dc04c:	e30022c3 	movw	r2, #707	; 0x2c3
  5dc050:	e3a0006c 	mov	r0, #108	; 0x6c
  5dc054:	e08f1001 	add	r1, pc, r1
  5dc058:	ebf6c093 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc05c:	e3a01001 	mov	r1, #1	; 0x1
  5dc060:	e1a07000 	mov	r7, r0
  5dc064:	ebf7ba0f 	bl	3ca8a8 <_ZN11LevelObjectC1Eb>
  5dc068:	e1a00007 	mov	r0, r7
  5dc06c:	e1a0100d 	mov	r1, sp
  5dc070:	e1a02004 	mov	r2, r4
  5dc074:	ebf7bb27 	bl	3cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  5dc078:	e1a00007 	mov	r0, r7
  5dc07c:	e5973000 	ldr	r3, [r7]
  5dc080:	e1a0e00f 	mov	lr, pc
  5dc084:	e593f03c 	ldr	pc, [r3, #60]
  5dc088:	e1a0000d 	mov	r0, sp
  5dc08c:	ebfffda9 	bl	5db738 <_ZN7Structs15GameObjectBasicD1Ev>
  5dc090:	e3a01001 	mov	r1, #1	; 0x1
  5dc094:	e5970050 	ldr	r0, [r7, #80]
  5dc098:	e2648020 	rsb	r8, r4, #32	; 0x20
  5dc09c:	e2546020 	subs	r6, r4, #32	; 0x20
  5dc0a0:	e1a03831 	lsr	r3, r1, r8
  5dc0a4:	e595c010 	ldr	ip, [r5, #16]
  5dc0a8:	51a03611 	lslpl	r3, r1, r6
  5dc0ac:	e1a05300 	lsl	r5, r0, #6
  5dc0b0:	e0450180 	sub	r0, r5, r0, lsl #3
  5dc0b4:	e1a02411 	lsl	r2, r1, r4
  5dc0b8:	e08c1000 	add	r1, ip, r0
  5dc0bc:	e1c181d8 	ldrd	r8, [r1, #24]
  5dc0c0:	e1884002 	orr	r4, r8, r2
  5dc0c4:	e1895003 	orr	r5, r9, r3
  5dc0c8:	e1c141f8 	strd	r4, [r1, #24]
  5dc0cc:	e1a00007 	mov	r0, r7
  5dc0d0:	e28ddf76 	add	sp, sp, #472	; 0x1d8
  5dc0d4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5dc0d8:	e1a0000d 	mov	r0, sp
  5dc0dc:	ebffff2f 	bl	5dbda0 <_ZN7Structs7VehicleC2Ev>
  5dc0e0:	e59f3c8c 	ldr	r3, [pc, #3212]	; 5dcd74 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf7c>
  5dc0e4:	e1a01007 	mov	r1, r7
  5dc0e8:	e1a0000d 	mov	r0, sp
  5dc0ec:	e7983003 	ldr	r3, [r8, r3]
  5dc0f0:	e283300c 	add	r3, r3, #12	; 0xc
  5dc0f4:	e58d316c 	str	r3, [sp, #364]
  5dc0f8:	e58d3168 	str	r3, [sp, #360]
  5dc0fc:	ebfbcceb 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  5dc100:	e1a00007 	mov	r0, r7
  5dc104:	e28d1f5a 	add	r1, sp, #360	; 0x168
  5dc108:	ebfd6551 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dc10c:	e1a00007 	mov	r0, r7
  5dc110:	e28d1f5b 	add	r1, sp, #364	; 0x16c
  5dc114:	ebfd654e 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dc118:	e59f1bd8 	ldr	r1, [pc, #3032]	; 5dccf8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf00>
  5dc11c:	e30022c6 	movw	r2, #710	; 0x2c6
  5dc120:	e3a03001 	mov	r3, #1	; 0x1
  5dc124:	e08f1001 	add	r1, pc, r1
  5dc128:	e3a00e8d 	mov	r0, #2256	; 0x8d0
  5dc12c:	ebf6c05e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc130:	e3a01001 	mov	r1, #1	; 0x1
  5dc134:	e1a08000 	mov	r8, r0
  5dc138:	e1a07000 	mov	r7, r0
  5dc13c:	ebfc256e 	bl	4e56fc <_ZN10HelicopterC1Eb>
  5dc140:	e1a0100d 	mov	r1, sp
  5dc144:	e1a00008 	mov	r0, r8
  5dc148:	e5983000 	ldr	r3, [r8]
  5dc14c:	e1a0e00f 	mov	lr, pc
  5dc150:	e593f1d0 	ldr	pc, [r3, #464]
  5dc154:	e1a00008 	mov	r0, r8
  5dc158:	e5983000 	ldr	r3, [r8]
  5dc15c:	e1a0e00f 	mov	lr, pc
  5dc160:	e593f03c 	ldr	pc, [r3, #60]
  5dc164:	e59d016c 	ldr	r0, [sp, #364]
  5dc168:	e28d1e1d 	add	r1, sp, #464	; 0x1d0
  5dc16c:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc170:	ebf8a3ba 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc174:	e28d1f75 	add	r1, sp, #468	; 0x1d4
  5dc178:	e59d0168 	ldr	r0, [sp, #360]
  5dc17c:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc180:	ebf8a3b6 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc184:	e1a0000d 	mov	r0, sp
  5dc188:	ebfce1d7 	bl	5148ec <_ZN7Structs7VehicleD2Ev>
  5dc18c:	eaffffbf 	b	5dc090 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x298>
  5dc190:	e1a0000d 	mov	r0, sp
  5dc194:	ebffff01 	bl	5dbda0 <_ZN7Structs7VehicleC2Ev>
  5dc198:	e1a01007 	mov	r1, r7
  5dc19c:	e1a0000d 	mov	r0, sp
  5dc1a0:	ebfbccc2 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  5dc1a4:	e1a00007 	mov	r0, r7
  5dc1a8:	ebfd648e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc1ac:	e58d0168 	str	r0, [sp, #360]
  5dc1b0:	e1a00007 	mov	r0, r7
  5dc1b4:	ebfd648b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc1b8:	e59f1b3c 	ldr	r1, [pc, #2876]	; 5dccfc <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf04>
  5dc1bc:	e3a03001 	mov	r3, #1	; 0x1
  5dc1c0:	e3a02fb1 	mov	r2, #708	; 0x2c4
  5dc1c4:	e08f1001 	add	r1, pc, r1
  5dc1c8:	e58d016c 	str	r0, [sp, #364]
  5dc1cc:	e3a00d21 	mov	r0, #2112	; 0x840
  5dc1d0:	ebf6c035 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc1d4:	e3a01001 	mov	r1, #1	; 0x1
  5dc1d8:	e1a08000 	mov	r8, r0
  5dc1dc:	e1a07000 	mov	r7, r0
  5dc1e0:	ebfc5473 	bl	4f13b4 <_ZN4MotoC1Eb>
  5dc1e4:	e1a00008 	mov	r0, r8
  5dc1e8:	e1a0100d 	mov	r1, sp
  5dc1ec:	e5983000 	ldr	r3, [r8]
  5dc1f0:	e1a0e00f 	mov	lr, pc
  5dc1f4:	e593f1d0 	ldr	pc, [r3, #464]
  5dc1f8:	e1a00008 	mov	r0, r8
  5dc1fc:	e5983000 	ldr	r3, [r8]
  5dc200:	e1a0e00f 	mov	lr, pc
  5dc204:	e593f03c 	ldr	pc, [r3, #60]
  5dc208:	e1a0000d 	mov	r0, sp
  5dc20c:	ebfce1b6 	bl	5148ec <_ZN7Structs7VehicleD2Ev>
  5dc210:	eaffff9e 	b	5dc090 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x298>
  5dc214:	e1a0000d 	mov	r0, sp
  5dc218:	ebfffee0 	bl	5dbda0 <_ZN7Structs7VehicleC2Ev>
  5dc21c:	e1a01007 	mov	r1, r7
  5dc220:	e1a0000d 	mov	r0, sp
  5dc224:	ebfbcca1 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  5dc228:	e1a00007 	mov	r0, r7
  5dc22c:	ebfd646d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc230:	e58d0168 	str	r0, [sp, #360]
  5dc234:	e1a00007 	mov	r0, r7
  5dc238:	ebfd6445 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5dc23c:	e5cd016c 	strb	r0, [sp, #364]
  5dc240:	e1a00007 	mov	r0, r7
  5dc244:	ebfd6467 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc248:	e58d0170 	str	r0, [sp, #368]
  5dc24c:	e1a00007 	mov	r0, r7
  5dc250:	ebfd6464 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc254:	e59f1aa4 	ldr	r1, [pc, #2724]	; 5dcd00 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf08>
  5dc258:	e30022c5 	movw	r2, #709	; 0x2c5
  5dc25c:	e3a03001 	mov	r3, #1	; 0x1
  5dc260:	e08f1001 	add	r1, pc, r1
  5dc264:	e58d0174 	str	r0, [sp, #372]
  5dc268:	e3a00d22 	mov	r0, #2176	; 0x880
  5dc26c:	ebf6c00e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc270:	e3a01001 	mov	r1, #1	; 0x1
  5dc274:	e1a08000 	mov	r8, r0
  5dc278:	e1a07000 	mov	r7, r0
  5dc27c:	ebfbef2d 	bl	4d7f38 <_ZN4BoatC1Eb>
  5dc280:	e1a00008 	mov	r0, r8
  5dc284:	e1a0100d 	mov	r1, sp
  5dc288:	e5983000 	ldr	r3, [r8]
  5dc28c:	e1a0e00f 	mov	lr, pc
  5dc290:	e593f1d0 	ldr	pc, [r3, #464]
  5dc294:	eaffffd7 	b	5dc1f8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x400>
  5dc298:	e1a0000d 	mov	r0, sp
  5dc29c:	ebfffebf 	bl	5dbda0 <_ZN7Structs7VehicleC2Ev>
  5dc2a0:	e59f3acc 	ldr	r3, [pc, #2764]	; 5dcd74 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf7c>
  5dc2a4:	e1a01007 	mov	r1, r7
  5dc2a8:	e1a0000d 	mov	r0, sp
  5dc2ac:	e7983003 	ldr	r3, [r8, r3]
  5dc2b0:	e283300c 	add	r3, r3, #12	; 0xc
  5dc2b4:	e58d3178 	str	r3, [sp, #376]
  5dc2b8:	e58d3174 	str	r3, [sp, #372]
  5dc2bc:	ebfbcc7b 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  5dc2c0:	e1a00007 	mov	r0, r7
  5dc2c4:	ebfd6422 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5dc2c8:	e5cd0168 	strb	r0, [sp, #360]
  5dc2cc:	e1a00007 	mov	r0, r7
  5dc2d0:	ebfd6444 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc2d4:	e58d016c 	str	r0, [sp, #364]
  5dc2d8:	e1a00007 	mov	r0, r7
  5dc2dc:	ebfd6441 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc2e0:	e28d1f5d 	add	r1, sp, #372	; 0x174
  5dc2e4:	e58d0170 	str	r0, [sp, #368]
  5dc2e8:	e1a00007 	mov	r0, r7
  5dc2ec:	ebfd64d8 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dc2f0:	e28d1f5e 	add	r1, sp, #376	; 0x178
  5dc2f4:	e1a00007 	mov	r0, r7
  5dc2f8:	ebfd64d5 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dc2fc:	e1a00007 	mov	r0, r7
  5dc300:	ebfd6438 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc304:	e59f19f8 	ldr	r1, [pc, #2552]	; 5dcd04 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf0c>
  5dc308:	e30022c7 	movw	r2, #711	; 0x2c7
  5dc30c:	e3a03001 	mov	r3, #1	; 0x1
  5dc310:	e08f1001 	add	r1, pc, r1
  5dc314:	e58d017c 	str	r0, [sp, #380]
  5dc318:	e3a00e97 	mov	r0, #2416	; 0x970
  5dc31c:	ebf6bfe2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc320:	e3a01001 	mov	r1, #1	; 0x1
  5dc324:	e1a08000 	mov	r8, r0
  5dc328:	e1a07000 	mov	r7, r0
  5dc32c:	ebfbce16 	bl	4cfb8c <_ZN8AirplaneC1Eb>
  5dc330:	e1a0100d 	mov	r1, sp
  5dc334:	e1a00008 	mov	r0, r8
  5dc338:	e5983000 	ldr	r3, [r8]
  5dc33c:	e1a0e00f 	mov	lr, pc
  5dc340:	e593f1d0 	ldr	pc, [r3, #464]
  5dc344:	e5983000 	ldr	r3, [r8]
  5dc348:	e1a00008 	mov	r0, r8
  5dc34c:	e1a0e00f 	mov	lr, pc
  5dc350:	e593f03c 	ldr	pc, [r3, #60]
  5dc354:	e59d0178 	ldr	r0, [sp, #376]
  5dc358:	e28d1f72 	add	r1, sp, #456	; 0x1c8
  5dc35c:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc360:	ebf8a33e 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc364:	e59d0174 	ldr	r0, [sp, #372]
  5dc368:	e28d1f73 	add	r1, sp, #460	; 0x1cc
  5dc36c:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc370:	ebf8a33a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc374:	e1a0000d 	mov	r0, sp
  5dc378:	ebfce15b 	bl	5148ec <_ZN7Structs7VehicleD2Ev>
  5dc37c:	eaffff43 	b	5dc090 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x298>
  5dc380:	e1a0000d 	mov	r0, sp
  5dc384:	ebfffe85 	bl	5dbda0 <_ZN7Structs7VehicleC2Ev>
  5dc388:	e1a0000d 	mov	r0, sp
  5dc38c:	e1a01007 	mov	r1, r7
  5dc390:	ebfbcc46 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  5dc394:	e59f196c 	ldr	r1, [pc, #2412]	; 5dcd08 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf10>
  5dc398:	e3a02fb2 	mov	r2, #712	; 0x2c8
  5dc39c:	e3a03001 	mov	r3, #1	; 0x1
  5dc3a0:	e08f1001 	add	r1, pc, r1
  5dc3a4:	e3a00e86 	mov	r0, #2144	; 0x860
  5dc3a8:	ebf6bfbf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc3ac:	e3a01001 	mov	r1, #1	; 0x1
  5dc3b0:	e1a08000 	mov	r8, r0
  5dc3b4:	e1a07000 	mov	r7, r0
  5dc3b8:	ebfc05eb 	bl	4ddb6c <_ZN3CarC1Eb>
  5dc3bc:	e1a00008 	mov	r0, r8
  5dc3c0:	e1a0100d 	mov	r1, sp
  5dc3c4:	e5983000 	ldr	r3, [r8]
  5dc3c8:	e1a0e00f 	mov	lr, pc
  5dc3cc:	e593f110 	ldr	pc, [r3, #272]
  5dc3d0:	eaffff88 	b	5dc1f8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x400>
  5dc3d4:	e1a0000d 	mov	r0, sp
  5dc3d8:	ebfffcc6 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dc3dc:	e1a01007 	mov	r1, r7
  5dc3e0:	e1a0000d 	mov	r0, sp
  5dc3e4:	ebfff230 	bl	5d8cac <_ZN7Structs10Checkpoint4ReadER10DataStream>
  5dc3e8:	e59f191c 	ldr	r1, [pc, #2332]	; 5dcd0c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf14>
  5dc3ec:	e3a02fb3 	mov	r2, #716	; 0x2cc
  5dc3f0:	e3a03001 	mov	r3, #1	; 0x1
  5dc3f4:	e08f1001 	add	r1, pc, r1
  5dc3f8:	e3a000a4 	mov	r0, #164	; 0xa4
  5dc3fc:	ebf6bfaa 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc400:	e3a01001 	mov	r1, #1	; 0x1
  5dc404:	e1a08000 	mov	r8, r0
  5dc408:	e1a07000 	mov	r7, r0
  5dc40c:	eb014d3d 	bl	62f908 <_ZN4ShopC1Eb>
  5dc410:	e1a00008 	mov	r0, r8
  5dc414:	e1a0100d 	mov	r1, sp
  5dc418:	eb014d74 	bl	62f9f0 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE>
  5dc41c:	e1a00008 	mov	r0, r8
  5dc420:	e5983000 	ldr	r3, [r8]
  5dc424:	e1a0e00f 	mov	lr, pc
  5dc428:	e593f03c 	ldr	pc, [r3, #60]
  5dc42c:	e1a0000d 	mov	r0, sp
  5dc430:	ebfad30b 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  5dc434:	eaffff15 	b	5dc090 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x298>
  5dc438:	e1a0000d 	mov	r0, sp
  5dc43c:	ebfffcad 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dc440:	e1a0000d 	mov	r0, sp
  5dc444:	e1a01007 	mov	r1, r7
  5dc448:	ebfb1f61 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dc44c:	e59f18bc 	ldr	r1, [pc, #2236]	; 5dcd10 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf18>
  5dc450:	e30022d6 	movw	r2, #726	; 0x2d6
  5dc454:	e3a03001 	mov	r3, #1	; 0x1
  5dc458:	e08f1001 	add	r1, pc, r1
  5dc45c:	e3a00f61 	mov	r0, #388	; 0x184
  5dc460:	ebf6bf91 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc464:	e3a01001 	mov	r1, #1	; 0x1
  5dc468:	e1a08000 	mov	r8, r0
  5dc46c:	e1a07000 	mov	r7, r0
  5dc470:	ebfc7b5c 	bl	4fb1e8 <_ZN9EngineCarC1Eb>
  5dc474:	e1a00008 	mov	r0, r8
  5dc478:	e1a0100d 	mov	r1, sp
  5dc47c:	ebfc7b81 	bl	4fb288 <_ZN9EngineCar4LoadERKN7Structs9EngineCarE>
  5dc480:	eaffffe5 	b	5dc41c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x624>
  5dc484:	e1a0000d 	mov	r0, sp
  5dc488:	ebfffc9a 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dc48c:	e59f38e0 	ldr	r3, [pc, #2272]	; 5dcd74 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf7c>
  5dc490:	e1a01007 	mov	r1, r7
  5dc494:	e1a0000d 	mov	r0, sp
  5dc498:	e7983003 	ldr	r3, [r8, r3]
  5dc49c:	e283300c 	add	r3, r3, #12	; 0xc
  5dc4a0:	e58d30f0 	str	r3, [sp, #240]
  5dc4a4:	e58d3094 	str	r3, [sp, #148]
  5dc4a8:	e58d30bc 	str	r3, [sp, #188]
  5dc4ac:	e58d30c0 	str	r3, [sp, #192]
  5dc4b0:	e58d30c4 	str	r3, [sp, #196]
  5dc4b4:	e58d30dc 	str	r3, [sp, #220]
  5dc4b8:	e58d30e4 	str	r3, [sp, #228]
  5dc4bc:	ebf99afa 	bl	4430ac <_ZN7Structs6Weapon4ReadER10DataStream>
  5dc4c0:	e59f184c 	ldr	r1, [pc, #2124]	; 5dcd14 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf1c>
  5dc4c4:	e30022c9 	movw	r2, #713	; 0x2c9
  5dc4c8:	e3a03001 	mov	r3, #1	; 0x1
  5dc4cc:	e3a00e1a 	mov	r0, #416	; 0x1a0
  5dc4d0:	e08f1001 	add	r1, pc, r1
  5dc4d4:	ebf6bf74 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc4d8:	e3a01001 	mov	r1, #1	; 0x1
  5dc4dc:	e1a08000 	mov	r8, r0
  5dc4e0:	e1a07000 	mov	r7, r0
  5dc4e4:	ebf9a418 	bl	44554c <_ZN6WeaponC1Eb>
  5dc4e8:	e1a0100d 	mov	r1, sp
  5dc4ec:	e1a00008 	mov	r0, r8
  5dc4f0:	ebf9a4bb 	bl	4457e4 <_ZN6Weapon4LoadERKN7Structs6WeaponE>
  5dc4f4:	e5983000 	ldr	r3, [r8]
  5dc4f8:	e1a00008 	mov	r0, r8
  5dc4fc:	e1a0e00f 	mov	lr, pc
  5dc500:	e593f03c 	ldr	pc, [r3, #60]
  5dc504:	e59d00f0 	ldr	r0, [sp, #240]
  5dc508:	e28d1f6b 	add	r1, sp, #428	; 0x1ac
  5dc50c:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc510:	ebf8a2d2 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc514:	e59d00e4 	ldr	r0, [sp, #228]
  5dc518:	e28d1e1b 	add	r1, sp, #432	; 0x1b0
  5dc51c:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc520:	ebf8a2ce 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc524:	e59d00dc 	ldr	r0, [sp, #220]
  5dc528:	e28d1f6d 	add	r1, sp, #436	; 0x1b4
  5dc52c:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc530:	ebf8a2ca 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc534:	e59d00c4 	ldr	r0, [sp, #196]
  5dc538:	e28d1f6e 	add	r1, sp, #440	; 0x1b8
  5dc53c:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc540:	ebf8a2c6 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc544:	e59d00c0 	ldr	r0, [sp, #192]
  5dc548:	e28d1f6f 	add	r1, sp, #444	; 0x1bc
  5dc54c:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc550:	ebf8a2c2 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc554:	e59d00bc 	ldr	r0, [sp, #188]
  5dc558:	e28d1d07 	add	r1, sp, #448	; 0x1c0
  5dc55c:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc560:	ebf8a2be 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc564:	e59d0094 	ldr	r0, [sp, #148]
  5dc568:	e28d1f71 	add	r1, sp, #452	; 0x1c4
  5dc56c:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc570:	ebf8a2ba 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc574:	e1a0000d 	mov	r0, sp
  5dc578:	ebfad2b9 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  5dc57c:	eafffec3 	b	5dc090 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x298>
  5dc580:	e1a0000d 	mov	r0, sp
  5dc584:	e3a06000 	mov	r6, #0	; 0x0
  5dc588:	ebfffc5a 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dc58c:	e59f37e0 	ldr	r3, [pc, #2016]	; 5dcd74 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf7c>
  5dc590:	e1a01007 	mov	r1, r7
  5dc594:	e1a0000d 	mov	r0, sp
  5dc598:	e58d6074 	str	r6, [sp, #116]
  5dc59c:	e1a0a00d 	mov	sl, sp
  5dc5a0:	e7983003 	ldr	r3, [r8, r3]
  5dc5a4:	e58d6078 	str	r6, [sp, #120]
  5dc5a8:	e283300c 	add	r3, r3, #12	; 0xc
  5dc5ac:	e58d607c 	str	r6, [sp, #124]
  5dc5b0:	e58d3094 	str	r3, [sp, #148]
  5dc5b4:	e58d6080 	str	r6, [sp, #128]
  5dc5b8:	e58d6084 	str	r6, [sp, #132]
  5dc5bc:	e58d6088 	str	r6, [sp, #136]
  5dc5c0:	ebfb29e8 	bl	4a6d68 <_ZN7Structs3NPC4ReadER10DataStream>
  5dc5c4:	e59f174c 	ldr	r1, [pc, #1868]	; 5dcd18 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf20>
  5dc5c8:	e3a03001 	mov	r3, #1	; 0x1
  5dc5cc:	e30022ca 	movw	r2, #714	; 0x2ca
  5dc5d0:	e3000b48 	movw	r0, #2888	; 0xb48
  5dc5d4:	e08f1001 	add	r1, pc, r1
  5dc5d8:	ebf6bf33 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc5dc:	e3a01001 	mov	r1, #1	; 0x1
  5dc5e0:	e1a08000 	mov	r8, r0
  5dc5e4:	e1a07000 	mov	r7, r0
  5dc5e8:	ebfb2aea 	bl	4a7198 <_ZN3NPCC1Eb>
  5dc5ec:	e1a0100d 	mov	r1, sp
  5dc5f0:	e1a02006 	mov	r2, r6
  5dc5f4:	e1a00008 	mov	r0, r8
  5dc5f8:	ebfb2dd3 	bl	4a7d4c <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE>
  5dc5fc:	e1a00008 	mov	r0, r8
  5dc600:	e5983000 	ldr	r3, [r8]
  5dc604:	e1a0e00f 	mov	lr, pc
  5dc608:	e593f03c 	ldr	pc, [r3, #60]
  5dc60c:	e59d0094 	ldr	r0, [sp, #148]
  5dc610:	e28d1d06 	add	r1, sp, #384	; 0x180
  5dc614:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc618:	ebf8a290 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc61c:	e59d0080 	ldr	r0, [sp, #128]
  5dc620:	e1500006 	cmp	r0, r6
  5dc624:	0a000001 	beq	5dc630 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x838>
  5dc628:	e1a01006 	mov	r1, r6
  5dc62c:	ebf6bf53 	bl	38c380 <_Z10CustomFreePvi>
  5dc630:	e59d0074 	ldr	r0, [sp, #116]
  5dc634:	e3500000 	cmp	r0, #0	; 0x0
  5dc638:	0a000001 	beq	5dc644 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x84c>
  5dc63c:	e3a01000 	mov	r1, #0	; 0x0
  5dc640:	ebf6bf4e 	bl	38c380 <_Z10CustomFreePvi>
  5dc644:	e1a0000d 	mov	r0, sp
  5dc648:	ebfad285 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  5dc64c:	eafffe8f 	b	5dc090 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x298>
  5dc650:	e1a0000d 	mov	r0, sp
  5dc654:	ebfffc27 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dc658:	e1a01007 	mov	r1, r7
  5dc65c:	e1a0000d 	mov	r0, sp
  5dc660:	ebfff191 	bl	5d8cac <_ZN7Structs10Checkpoint4ReadER10DataStream>
  5dc664:	e59f16b0 	ldr	r1, [pc, #1712]	; 5dcd1c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf24>
  5dc668:	e30022cb 	movw	r2, #715	; 0x2cb
  5dc66c:	e3a03001 	mov	r3, #1	; 0x1
  5dc670:	e08f1001 	add	r1, pc, r1
  5dc674:	e3a00098 	mov	r0, #152	; 0x98
  5dc678:	ebf6bf0b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc67c:	e3a01001 	mov	r1, #1	; 0x1
  5dc680:	e1a08000 	mov	r8, r0
  5dc684:	e1a07000 	mov	r7, r0
  5dc688:	ebfaa887 	bl	4868ac <_ZN10CheckpointC1Eb>
  5dc68c:	e1a00008 	mov	r0, r8
  5dc690:	e1a0100d 	mov	r1, sp
  5dc694:	ebfaa8c4 	bl	4869ac <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE>
  5dc698:	e1a00008 	mov	r0, r8
  5dc69c:	e5983000 	ldr	r3, [r8]
  5dc6a0:	e1a0e00f 	mov	lr, pc
  5dc6a4:	e593f03c 	ldr	pc, [r3, #60]
  5dc6a8:	eaffffe5 	b	5dc644 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x84c>
  5dc6ac:	e1a0000d 	mov	r0, sp
  5dc6b0:	ebfffc10 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dc6b4:	e1a0000d 	mov	r0, sp
  5dc6b8:	e1a01007 	mov	r1, r7
  5dc6bc:	ebfff17a 	bl	5d8cac <_ZN7Structs10Checkpoint4ReadER10DataStream>
  5dc6c0:	e59f1658 	ldr	r1, [pc, #1624]	; 5dcd20 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf28>
  5dc6c4:	e30022cd 	movw	r2, #717	; 0x2cd
  5dc6c8:	e3a03001 	mov	r3, #1	; 0x1
  5dc6cc:	e08f1001 	add	r1, pc, r1
  5dc6d0:	e3a000a8 	mov	r0, #168	; 0xa8
  5dc6d4:	ebf6bef4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc6d8:	e3a01001 	mov	r1, #1	; 0x1
  5dc6dc:	e1a08000 	mov	r8, r0
  5dc6e0:	e1a07000 	mov	r7, r0
  5dc6e4:	ebfbabcd 	bl	4c7620 <_ZN8TeleportC1Eb>
  5dc6e8:	e1a00008 	mov	r0, r8
  5dc6ec:	e1a0100d 	mov	r1, sp
  5dc6f0:	ebfbabf6 	bl	4c76d0 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE>
  5dc6f4:	eaffffe7 	b	5dc698 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x8a0>
  5dc6f8:	e1a0000d 	mov	r0, sp
  5dc6fc:	ebfffbfd 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dc700:	e1a01007 	mov	r1, r7
  5dc704:	e1a0000d 	mov	r0, sp
  5dc708:	ebf90d0b 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5dc70c:	e1a00007 	mov	r0, r7
  5dc710:	ebfd630f 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5dc714:	e5cd0064 	strb	r0, [sp, #100]
  5dc718:	e1a00007 	mov	r0, r7
  5dc71c:	ebfd6355 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5dc720:	e58d0068 	str	r0, [sp, #104]
  5dc724:	e1a00007 	mov	r0, r7
  5dc728:	ebfd6352 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5dc72c:	e58d006c 	str	r0, [sp, #108]
  5dc730:	e1a00007 	mov	r0, r7
  5dc734:	ebfd634f 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5dc738:	e1a01007 	mov	r1, r7
  5dc73c:	e58d0070 	str	r0, [sp, #112]
  5dc740:	e28d0074 	add	r0, sp, #116	; 0x74
  5dc744:	ebfff1c8 	bl	5d8e6c <_ZN7Structs8SVector34ReadER10DataStream>
  5dc748:	e59f15d4 	ldr	r1, [pc, #1492]	; 5dcd24 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf2c>
  5dc74c:	e30022ce 	movw	r2, #718	; 0x2ce
  5dc750:	e3a03001 	mov	r3, #1	; 0x1
  5dc754:	e08f1001 	add	r1, pc, r1
  5dc758:	e3a000f8 	mov	r0, #248	; 0xf8
  5dc75c:	ebf6bed2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc760:	e3a01001 	mov	r1, #1	; 0x1
  5dc764:	e1a08000 	mov	r8, r0
  5dc768:	e2807048 	add	r7, r0, #72	; 0x48
  5dc76c:	ebfcb327 	bl	509410 <_ZN11SceneCameraC1Eb>
  5dc770:	e1a00008 	mov	r0, r8
  5dc774:	e1a0100d 	mov	r1, sp
  5dc778:	ebfcb39e 	bl	5095f8 <_ZN11SceneCamera4LoadERKN7Structs11SceneCameraE>
  5dc77c:	e1a00007 	mov	r0, r7
  5dc780:	e5983048 	ldr	r3, [r8, #72]
  5dc784:	e1a0e00f 	mov	lr, pc
  5dc788:	e593f03c 	ldr	pc, [r3, #60]
  5dc78c:	e1a0000d 	mov	r0, sp
  5dc790:	ebfad233 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  5dc794:	eafffe3d 	b	5dc090 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x298>
  5dc798:	e1a0000d 	mov	r0, sp
  5dc79c:	ebfffbd5 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dc7a0:	e1a0000d 	mov	r0, sp
  5dc7a4:	e1a01007 	mov	r1, r7
  5dc7a8:	ebf90ce3 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5dc7ac:	e59f1574 	ldr	r1, [pc, #1396]	; 5dcd28 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf30>
  5dc7b0:	e3a03001 	mov	r3, #1	; 0x1
  5dc7b4:	e30022cf 	movw	r2, #719	; 0x2cf
  5dc7b8:	e08f1001 	add	r1, pc, r1
  5dc7bc:	e3a00088 	mov	r0, #136	; 0x88
  5dc7c0:	ebf6beb9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc7c4:	e3a01001 	mov	r1, #1	; 0x1
  5dc7c8:	e1a08000 	mov	r8, r0
  5dc7cc:	e1a07000 	mov	r7, r0
  5dc7d0:	ebfbb006 	bl	4c87f0 <_ZN14TransformationC1Eb>
  5dc7d4:	ebf9e3a3 	bl	455668 <_ZN13CLightFactory11getInstanceEv>
  5dc7d8:	e1a0100d 	mov	r1, sp
  5dc7dc:	e1a02000 	mov	r2, r0
  5dc7e0:	e1a00008 	mov	r0, r8
  5dc7e4:	ebfbb03a 	bl	4c88d4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  5dc7e8:	eaffff0b 	b	5dc41c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x624>
  5dc7ec:	e1a0000d 	mov	r0, sp
  5dc7f0:	ebfffbc0 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dc7f4:	e59f3578 	ldr	r3, [pc, #1400]	; 5dcd74 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf7c>
  5dc7f8:	e1a01007 	mov	r1, r7
  5dc7fc:	e1a0000d 	mov	r0, sp
  5dc800:	e7983003 	ldr	r3, [r8, r3]
  5dc804:	e283300c 	add	r3, r3, #12	; 0xc
  5dc808:	e58d3074 	str	r3, [sp, #116]
  5dc80c:	ebf90cca 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5dc810:	e1a00007 	mov	r0, r7
  5dc814:	ebfd62f3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc818:	e58d0064 	str	r0, [sp, #100]
  5dc81c:	e1a00007 	mov	r0, r7
  5dc820:	ebfd62f0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc824:	e58d0068 	str	r0, [sp, #104]
  5dc828:	e1a00007 	mov	r0, r7
  5dc82c:	ebfd62ed 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc830:	e58d006c 	str	r0, [sp, #108]
  5dc834:	e1a00007 	mov	r0, r7
  5dc838:	ebfd62ea 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc83c:	e28d1074 	add	r1, sp, #116	; 0x74
  5dc840:	e58d0070 	str	r0, [sp, #112]
  5dc844:	e1a00007 	mov	r0, r7
  5dc848:	ebfd6381 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dc84c:	e1a00007 	mov	r0, r7
  5dc850:	ebfd62e4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc854:	e58d0078 	str	r0, [sp, #120]
  5dc858:	e1a00007 	mov	r0, r7
  5dc85c:	ebfd62e1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc860:	e58d007c 	str	r0, [sp, #124]
  5dc864:	e1a00007 	mov	r0, r7
  5dc868:	ebfd62de 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc86c:	e58d0080 	str	r0, [sp, #128]
  5dc870:	e1a00007 	mov	r0, r7
  5dc874:	ebfd62db 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc878:	e58d0084 	str	r0, [sp, #132]
  5dc87c:	e1a00007 	mov	r0, r7
  5dc880:	ebfd62d8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc884:	e58d0088 	str	r0, [sp, #136]
  5dc888:	e1a00007 	mov	r0, r7
  5dc88c:	ebfd62d5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc890:	e59f1494 	ldr	r1, [pc, #1172]	; 5dcd2c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf34>
  5dc894:	e3a02e2d 	mov	r2, #720	; 0x2d0
  5dc898:	e3a03001 	mov	r3, #1	; 0x1
  5dc89c:	e08f1001 	add	r1, pc, r1
  5dc8a0:	e58d008c 	str	r0, [sp, #140]
  5dc8a4:	e3a000ec 	mov	r0, #236	; 0xec
  5dc8a8:	ebf6be7f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc8ac:	e3a01001 	mov	r1, #1	; 0x1
  5dc8b0:	e1a08000 	mov	r8, r0
  5dc8b4:	e1a07000 	mov	r7, r0
  5dc8b8:	ebf99b4c 	bl	4435f0 <_ZN10ProjectileC1Eb>
  5dc8bc:	e1a0100d 	mov	r1, sp
  5dc8c0:	e1a00008 	mov	r0, r8
  5dc8c4:	ebf99b8c 	bl	4436fc <_ZN10Projectile4LoadERKN7Structs10ProjectileE>
  5dc8c8:	e1a00008 	mov	r0, r8
  5dc8cc:	e5983000 	ldr	r3, [r8]
  5dc8d0:	e1a0e00f 	mov	lr, pc
  5dc8d4:	e593f03c 	ldr	pc, [r3, #60]
  5dc8d8:	e28d1f6a 	add	r1, sp, #424	; 0x1a8
  5dc8dc:	e59d0074 	ldr	r0, [sp, #116]
  5dc8e0:	e240000c 	sub	r0, r0, #12	; 0xc
  5dc8e4:	ebf8a1dd 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dc8e8:	eaffff55 	b	5dc644 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x84c>
  5dc8ec:	e1a0000d 	mov	r0, sp
  5dc8f0:	e3a06000 	mov	r6, #0	; 0x0
  5dc8f4:	ebfffb7f 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dc8f8:	e1a01007 	mov	r1, r7
  5dc8fc:	e1a0000d 	mov	r0, sp
  5dc900:	e58d6064 	str	r6, [sp, #100]
  5dc904:	e58d6068 	str	r6, [sp, #104]
  5dc908:	e28d9064 	add	r9, sp, #100	; 0x64
  5dc90c:	e58d606c 	str	r6, [sp, #108]
  5dc910:	ebf90c89 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5dc914:	e1a00007 	mov	r0, r7
  5dc918:	e1a08006 	mov	r8, r6
  5dc91c:	ebfd62b1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc920:	e1a0a00d 	mov	sl, sp
  5dc924:	e1a06009 	mov	r6, r9
  5dc928:	e1a01000 	mov	r1, r0
  5dc92c:	e1a00009 	mov	r0, r9
  5dc930:	eb00182b 	bl	5e29e4 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_+0xbc>
  5dc934:	ea000003 	b	5dc948 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xb50>
  5dc938:	e59d9064 	ldr	r9, [sp, #100]
  5dc93c:	ebfd62a9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc940:	e7890108 	str	r0, [r9, r8, lsl #2]
  5dc944:	e2888001 	add	r8, r8, #1	; 0x1
  5dc948:	e1a00006 	mov	r0, r6
  5dc94c:	ebf8649c 	bl	3f5bc4 <_ZNKSt6vectorIi13GameAllocatorIiEE4sizeEv>
  5dc950:	e1500008 	cmp	r0, r8
  5dc954:	e1a00007 	mov	r0, r7
  5dc958:	8afffff6 	bhi	5dc938 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xb40>
  5dc95c:	e59f13cc 	ldr	r1, [pc, #972]	; 5dcd30 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf38>
  5dc960:	e3a03001 	mov	r3, #1	; 0x1
  5dc964:	e30022d1 	movw	r2, #721	; 0x2d1
  5dc968:	e3a000bc 	mov	r0, #188	; 0xbc
  5dc96c:	e08f1001 	add	r1, pc, r1
  5dc970:	ebf6be4d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dc974:	e3a01001 	mov	r1, #1	; 0x1
  5dc978:	e1a08000 	mov	r8, r0
  5dc97c:	e1a07000 	mov	r7, r0
  5dc980:	ebfb4833 	bl	4aea54 <_ZN4PathC1Eb>
  5dc984:	ebf9e337 	bl	455668 <_ZN13CLightFactory11getInstanceEv>
  5dc988:	e1a0100d 	mov	r1, sp
  5dc98c:	e1a02000 	mov	r2, r0
  5dc990:	e1a00008 	mov	r0, r8
  5dc994:	ebfb4851 	bl	4aeae0 <_ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE>
  5dc998:	e1a00008 	mov	r0, r8
  5dc99c:	e5983000 	ldr	r3, [r8]
  5dc9a0:	e1a0e00f 	mov	lr, pc
  5dc9a4:	e593f03c 	ldr	pc, [r3, #60]
  5dc9a8:	e1a00006 	mov	r0, r6
  5dc9ac:	ebf86373 	bl	3f5780 <_ZNSt6vectorIi13GameAllocatorIiEED1Ev>
  5dc9b0:	e1a0000d 	mov	r0, sp
  5dc9b4:	ebfad1aa 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  5dc9b8:	eafffdb4 	b	5dc090 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x298>
  5dc9bc:	e1a0000d 	mov	r0, sp
  5dc9c0:	ebfffb4c 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dc9c4:	e59f33a8 	ldr	r3, [pc, #936]	; 5dcd74 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf7c>
  5dc9c8:	e1a01007 	mov	r1, r7
  5dc9cc:	e1a0000d 	mov	r0, sp
  5dc9d0:	e7983003 	ldr	r3, [r8, r3]
  5dc9d4:	e283300c 	add	r3, r3, #12	; 0xc
  5dc9d8:	e58d3068 	str	r3, [sp, #104]
  5dc9dc:	ebf90c56 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5dc9e0:	e1a00007 	mov	r0, r7
  5dc9e4:	ebfd627f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dc9e8:	e28d1068 	add	r1, sp, #104	; 0x68
  5dc9ec:	e58d0064 	str	r0, [sp, #100]
  5dc9f0:	e1a00007 	mov	r0, r7
  5dc9f4:	ebfd6316 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dc9f8:	e1a00007 	mov	r0, r7
  5dc9fc:	ebfd6279 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dca00:	e58d006c 	str	r0, [sp, #108]
  5dca04:	e1a00007 	mov	r0, r7
  5dca08:	ebfd6276 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dca0c:	e58d0070 	str	r0, [sp, #112]
  5dca10:	e1a00007 	mov	r0, r7
  5dca14:	ebfd6273 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dca18:	e59f1314 	ldr	r1, [pc, #788]	; 5dcd34 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf3c>
  5dca1c:	e30022d2 	movw	r2, #722	; 0x2d2
  5dca20:	e3a03001 	mov	r3, #1	; 0x1
  5dca24:	e08f1001 	add	r1, pc, r1
  5dca28:	e58d0074 	str	r0, [sp, #116]
  5dca2c:	e3a000a8 	mov	r0, #168	; 0xa8
  5dca30:	ebf6be1d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dca34:	e3a01001 	mov	r1, #1	; 0x1
  5dca38:	e1a08000 	mov	r8, r0
  5dca3c:	e1a07000 	mov	r7, r0
  5dca40:	ebfab8a0 	bl	48acc8 <_ZN4ItemC1Eb>
  5dca44:	e1a0100d 	mov	r1, sp
  5dca48:	e1a00008 	mov	r0, r8
  5dca4c:	ebfab8d7 	bl	48adb0 <_ZN4Item4LoadERKN7Structs4ItemE>
  5dca50:	e1a00008 	mov	r0, r8
  5dca54:	e5983000 	ldr	r3, [r8]
  5dca58:	e1a0e00f 	mov	lr, pc
  5dca5c:	e593f03c 	ldr	pc, [r3, #60]
  5dca60:	e59d0068 	ldr	r0, [sp, #104]
  5dca64:	e28d1f69 	add	r1, sp, #420	; 0x1a4
  5dca68:	e240000c 	sub	r0, r0, #12	; 0xc
  5dca6c:	ebf8a17b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dca70:	e1a0000d 	mov	r0, sp
  5dca74:	ebfad17a 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  5dca78:	eafffd84 	b	5dc090 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x298>
  5dca7c:	e1a0000d 	mov	r0, sp
  5dca80:	ebfffb1c 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dca84:	e1a0000d 	mov	r0, sp
  5dca88:	e1a01007 	mov	r1, r7
  5dca8c:	ebf90c2a 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5dca90:	e59f12a0 	ldr	r1, [pc, #672]	; 5dcd38 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf40>
  5dca94:	e30022d3 	movw	r2, #723	; 0x2d3
  5dca98:	e3a03001 	mov	r3, #1	; 0x1
  5dca9c:	e08f1001 	add	r1, pc, r1
  5dcaa0:	e3a00070 	mov	r0, #112	; 0x70
  5dcaa4:	ebf6be00 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dcaa8:	e3a01001 	mov	r1, #1	; 0x1
  5dcaac:	e1a08000 	mov	r8, r0
  5dcab0:	e1a07000 	mov	r7, r0
  5dcab4:	ebfaa974 	bl	48708c <_ZN11CoverObjectC1Eb>
  5dcab8:	e1a00008 	mov	r0, r8
  5dcabc:	e1a0100d 	mov	r1, sp
  5dcac0:	ebfaa98e 	bl	487100 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE>
  5dcac4:	eafffe54 	b	5dc41c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x624>
  5dcac8:	e1a0000d 	mov	r0, sp
  5dcacc:	ebfffb09 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dcad0:	e1a01007 	mov	r1, r7
  5dcad4:	e1a0000d 	mov	r0, sp
  5dcad8:	ebf90c17 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5dcadc:	e1a00007 	mov	r0, r7
  5dcae0:	ebfd6240 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcae4:	e58d0064 	str	r0, [sp, #100]
  5dcae8:	e1a00007 	mov	r0, r7
  5dcaec:	ebfd623d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcaf0:	e58d0068 	str	r0, [sp, #104]
  5dcaf4:	e1a00007 	mov	r0, r7
  5dcaf8:	ebfd623a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcafc:	e58d006c 	str	r0, [sp, #108]
  5dcb00:	e1a00007 	mov	r0, r7
  5dcb04:	ebfd6237 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcb08:	e58d0070 	str	r0, [sp, #112]
  5dcb0c:	e1a00007 	mov	r0, r7
  5dcb10:	ebfd6234 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcb14:	e58d0074 	str	r0, [sp, #116]
  5dcb18:	e1a00007 	mov	r0, r7
  5dcb1c:	ebfd6231 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcb20:	e58d0078 	str	r0, [sp, #120]
  5dcb24:	e1a00007 	mov	r0, r7
  5dcb28:	ebfd622e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcb2c:	e58d007c 	str	r0, [sp, #124]
  5dcb30:	e1a00007 	mov	r0, r7
  5dcb34:	ebfd622b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcb38:	e58d0080 	str	r0, [sp, #128]
  5dcb3c:	e1a00007 	mov	r0, r7
  5dcb40:	ebfd6228 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcb44:	e58d0084 	str	r0, [sp, #132]
  5dcb48:	e1a00007 	mov	r0, r7
  5dcb4c:	ebfd6225 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcb50:	e58d0088 	str	r0, [sp, #136]
  5dcb54:	e1a00007 	mov	r0, r7
  5dcb58:	ebfd6222 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcb5c:	e58d008c 	str	r0, [sp, #140]
  5dcb60:	e1a00007 	mov	r0, r7
  5dcb64:	ebfd621f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcb68:	e58d0090 	str	r0, [sp, #144]
  5dcb6c:	e1a00007 	mov	r0, r7
  5dcb70:	ebfd621c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dcb74:	e59f11c0 	ldr	r1, [pc, #448]	; 5dcd3c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf44>
  5dcb78:	e3a03001 	mov	r3, #1	; 0x1
  5dcb7c:	e3a02fb5 	mov	r2, #724	; 0x2d4
  5dcb80:	e08f1001 	add	r1, pc, r1
  5dcb84:	e58d0094 	str	r0, [sp, #148]
  5dcb88:	e3a00ed1 	mov	r0, #3344	; 0xd10
  5dcb8c:	ebf6bdc6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dcb90:	e3a01001 	mov	r1, #1	; 0x1
  5dcb94:	e1a08000 	mov	r8, r0
  5dcb98:	e1a07000 	mov	r7, r0
  5dcb9c:	ebfb5917 	bl	4b3000 <_ZN6PlayerC1Eb>
  5dcba0:	e1a00008 	mov	r0, r8
  5dcba4:	e1a0100d 	mov	r1, sp
  5dcba8:	e3a02000 	mov	r2, #0	; 0x0
  5dcbac:	e5983000 	ldr	r3, [r8]
  5dcbb0:	e1a0e00f 	mov	lr, pc
  5dcbb4:	e593f208 	ldr	pc, [r3, #520]
  5dcbb8:	eafffe17 	b	5dc41c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x624>
  5dcbbc:	e1a0000d 	mov	r0, sp
  5dcbc0:	ebfffacc 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dcbc4:	e1a0000d 	mov	r0, sp
  5dcbc8:	e1a01007 	mov	r1, r7
  5dcbcc:	ebfb1d80 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dcbd0:	e59f1168 	ldr	r1, [pc, #360]	; 5dcd40 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf48>
  5dcbd4:	e30022d5 	movw	r2, #725	; 0x2d5
  5dcbd8:	e3a03001 	mov	r3, #1	; 0x1
  5dcbdc:	e08f1001 	add	r1, pc, r1
  5dcbe0:	e3a00f56 	mov	r0, #344	; 0x158
  5dcbe4:	ebf6bdb0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dcbe8:	e3a01001 	mov	r1, #1	; 0x1
  5dcbec:	e1a08000 	mov	r8, r0
  5dcbf0:	e1a07000 	mov	r7, r0
  5dcbf4:	ebfc7490 	bl	4f9e3c <_ZN8TrainCarC1Eb>
  5dcbf8:	e1a00008 	mov	r0, r8
  5dcbfc:	e1a0100d 	mov	r1, sp
  5dcc00:	ebfc752f 	bl	4fa0c4 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE>
  5dcc04:	eafffe04 	b	5dc41c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x624>
  5dcc08:	e1a0000d 	mov	r0, sp
  5dcc0c:	ebfffab9 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dcc10:	e1a0000d 	mov	r0, sp
  5dcc14:	e1a01007 	mov	r1, r7
  5dcc18:	ebfb1d6d 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dcc1c:	e59f1120 	ldr	r1, [pc, #288]	; 5dcd44 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf4c>
  5dcc20:	e30022d7 	movw	r2, #727	; 0x2d7
  5dcc24:	e3a03001 	mov	r3, #1	; 0x1
  5dcc28:	e08f1001 	add	r1, pc, r1
  5dcc2c:	e3a00f56 	mov	r0, #344	; 0x158
  5dcc30:	ebf6bd9d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dcc34:	e3a01001 	mov	r1, #1	; 0x1
  5dcc38:	e1a08000 	mov	r8, r0
  5dcc3c:	e1a07000 	mov	r7, r0
  5dcc40:	ebfc813f 	bl	4fd144 <_ZN12PassengerCarC1Eb>
  5dcc44:	e1a00008 	mov	r0, r8
  5dcc48:	e1a0100d 	mov	r1, sp
  5dcc4c:	ebfc814b 	bl	4fd180 <_ZN12PassengerCar4LoadERKN7Structs12PassengerCarE>
  5dcc50:	eafffdf1 	b	5dc41c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x624>
  5dcc54:	e1a0000d 	mov	r0, sp
  5dcc58:	ebfffaa6 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dcc5c:	e1a0000d 	mov	r0, sp
  5dcc60:	e1a01007 	mov	r1, r7
  5dcc64:	ebfb1d5a 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dcc68:	e59f10d8 	ldr	r1, [pc, #216]	; 5dcd48 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf50>
  5dcc6c:	e3a02fb6 	mov	r2, #728	; 0x2d8
  5dcc70:	e3a03001 	mov	r3, #1	; 0x1
  5dcc74:	e08f1001 	add	r1, pc, r1
  5dcc78:	e3a00f56 	mov	r0, #344	; 0x158
  5dcc7c:	ebf6bd8a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dcc80:	e3a01001 	mov	r1, #1	; 0x1
  5dcc84:	e1a08000 	mov	r8, r0
  5dcc88:	e1a07000 	mov	r7, r0
  5dcc8c:	ebfc8186 	bl	4fd2ac <_ZN8CargoCarC1Eb>
  5dcc90:	e1a00008 	mov	r0, r8
  5dcc94:	e1a0100d 	mov	r1, sp
  5dcc98:	ebfc8192 	bl	4fd2e8 <_ZN8CargoCar4LoadERKN7Structs8CargoCarE>
  5dcc9c:	eafffdde 	b	5dc41c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x624>
  5dcca0:	e1a0000d 	mov	r0, sp
  5dcca4:	ebfffa93 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dcca8:	e1a0000d 	mov	r0, sp
  5dccac:	e1a01007 	mov	r1, r7
  5dccb0:	ebfb1d47 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dccb4:	e59f1090 	ldr	r1, [pc, #144]	; 5dcd4c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf54>
  5dccb8:	e30022d9 	movw	r2, #729	; 0x2d9
  5dccbc:	e3a03001 	mov	r3, #1	; 0x1
  5dccc0:	e08f1001 	add	r1, pc, r1
  5dccc4:	e3a00e1d 	mov	r0, #464	; 0x1d0
  5dccc8:	ebf6bd77 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dcccc:	e3a01001 	mov	r1, #1	; 0x1
  5dccd0:	e1a08000 	mov	r8, r0
  5dccd4:	e1a07000 	mov	r7, r0
  5dccd8:	ebfc81ee 	bl	4fd498 <_ZN12ExplosiveCarC1Eb>
  5dccdc:	e1a00008 	mov	r0, r8
  5dcce0:	e1a0100d 	mov	r1, sp
  5dcce4:	ebfc821b 	bl	4fd558 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE>
  5dcce8:	eafffdcb 	b	5dc41c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x624>
  5dccec:	008a9690 	.word	0x008a9690
  5dccf0:	00776c4c 	.word	0x00776c4c
  5dccf4:	00776b80 	.word	0x00776b80
  5dccf8:	00776ab0 	.word	0x00776ab0
  5dccfc:	00776a10 	.word	0x00776a10
  5dcd00:	00776974 	.word	0x00776974
  5dcd04:	007768c4 	.word	0x007768c4
  5dcd08:	00776834 	.word	0x00776834
  5dcd0c:	007767e0 	.word	0x007767e0
  5dcd10:	0077677c 	.word	0x0077677c
  5dcd14:	00776704 	.word	0x00776704
  5dcd18:	00776600 	.word	0x00776600
  5dcd1c:	00776564 	.word	0x00776564
  5dcd20:	00776508 	.word	0x00776508
  5dcd24:	00776480 	.word	0x00776480
  5dcd28:	0077641c 	.word	0x0077641c
  5dcd2c:	00776338 	.word	0x00776338
  5dcd30:	00776268 	.word	0x00776268
  5dcd34:	007761b0 	.word	0x007761b0
  5dcd38:	00776138 	.word	0x00776138
  5dcd3c:	00776054 	.word	0x00776054
  5dcd40:	00775ff8 	.word	0x00775ff8
  5dcd44:	00775fac 	.word	0x00775fac
  5dcd48:	00775f60 	.word	0x00775f60
  5dcd4c:	00775f14 	.word	0x00775f14
  5dcd50:	00775d78 	.word	0x00775d78
  5dcd54:	00775cb0 	.word	0x00775cb0
  5dcd58:	00775c38 	.word	0x00775c38
  5dcd5c:	00775be4 	.word	0x00775be4
  5dcd60:	00775b8c 	.word	0x00775b8c
  5dcd64:	00775b4c 	.word	0x00775b4c
  5dcd68:	00775b0c 	.word	0x00775b0c
  5dcd6c:	00775acc 	.word	0x00775acc
  5dcd70:	00775a8c 	.word	0x00775a8c
  5dcd74:	000041b8 	.word	0x000041b8
  5dcd78:	00775a18 	.word	0x00775a18
  5dcd7c:	0077599c 	.word	0x0077599c
  5dcd80:	00775948 	.word	0x00775948
  5dcd84:	0077587c 	.word	0x0077587c
  5dcd88:	00775800 	.word	0x00775800
  5dcd8c:	e1a0000d 	mov	r0, sp
  5dcd90:	ebfffa58 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dcd94:	e51f3028 	ldr	r3, [pc, #-40]	; 5dcd74 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf7c>
  5dcd98:	e1a01007 	mov	r1, r7
  5dcd9c:	e1a0000d 	mov	r0, sp
  5dcda0:	e7983003 	ldr	r3, [r8, r3]
  5dcda4:	e283300c 	add	r3, r3, #12	; 0xc
  5dcda8:	e58d30b0 	str	r3, [sp, #176]
  5dcdac:	e58d3074 	str	r3, [sp, #116]
  5dcdb0:	e58d3078 	str	r3, [sp, #120]
  5dcdb4:	e58d307c 	str	r3, [sp, #124]
  5dcdb8:	e58d3090 	str	r3, [sp, #144]
  5dcdbc:	e58d30ac 	str	r3, [sp, #172]
  5dcdc0:	ebf90b5d 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5dcdc4:	e1a01007 	mov	r1, r7
  5dcdc8:	e28d0064 	add	r0, sp, #100	; 0x64
  5dcdcc:	ebfff016 	bl	5d8e2c <_ZN7Structs6SColor4ReadER10DataStream>
  5dcdd0:	e1a00007 	mov	r0, r7
  5dcdd4:	e28d1074 	add	r1, sp, #116	; 0x74
  5dcdd8:	ebfd621d 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dcddc:	e1a00007 	mov	r0, r7
  5dcde0:	e28d1078 	add	r1, sp, #120	; 0x78
  5dcde4:	ebfd621a 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dcde8:	e1a00007 	mov	r0, r7
  5dcdec:	e28d107c 	add	r1, sp, #124	; 0x7c
  5dcdf0:	ebfd6217 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dcdf4:	e1a01007 	mov	r1, r7
  5dcdf8:	e28d0080 	add	r0, sp, #128	; 0x80
  5dcdfc:	ebfff00a 	bl	5d8e2c <_ZN7Structs6SColor4ReadER10DataStream>
  5dce00:	e1a00007 	mov	r0, r7
  5dce04:	e28d1090 	add	r1, sp, #144	; 0x90
  5dce08:	ebfd6211 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dce0c:	e1a01007 	mov	r1, r7
  5dce10:	e28d0094 	add	r0, sp, #148	; 0x94
  5dce14:	ebfff014 	bl	5d8e6c <_ZN7Structs8SVector34ReadER10DataStream>
  5dce18:	e1a01007 	mov	r1, r7
  5dce1c:	e28d00a0 	add	r0, sp, #160	; 0xa0
  5dce20:	ebfff011 	bl	5d8e6c <_ZN7Structs8SVector34ReadER10DataStream>
  5dce24:	e1a00007 	mov	r0, r7
  5dce28:	e28d10ac 	add	r1, sp, #172	; 0xac
  5dce2c:	ebfd6208 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dce30:	e1a00007 	mov	r0, r7
  5dce34:	e28d10b0 	add	r1, sp, #176	; 0xb0
  5dce38:	ebfd6205 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dce3c:	e1a01007 	mov	r1, r7
  5dce40:	e28d00b4 	add	r0, sp, #180	; 0xb4
  5dce44:	ebffeff8 	bl	5d8e2c <_ZN7Structs6SColor4ReadER10DataStream>
  5dce48:	e1a00007 	mov	r0, r7
  5dce4c:	ebfd6189 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5dce50:	e51f1108 	ldr	r1, [pc, #-264]	; 5dcd50 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf58>
  5dce54:	e30022da 	movw	r2, #730	; 0x2da
  5dce58:	e3a03001 	mov	r3, #1	; 0x1
  5dce5c:	e08f1001 	add	r1, pc, r1
  5dce60:	e58d00c4 	str	r0, [sp, #196]
  5dce64:	e3a000f0 	mov	r0, #240	; 0xf0
  5dce68:	ebf6bd0f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dce6c:	e3a01001 	mov	r1, #1	; 0x1
  5dce70:	e1a08000 	mov	r8, r0
  5dce74:	e1a07000 	mov	r7, r0
  5dce78:	ebfaaea1 	bl	488904 <_ZN7EnvZoneC1Eb>
  5dce7c:	e1a0100d 	mov	r1, sp
  5dce80:	e1a00008 	mov	r0, r8
  5dce84:	ebfaaedb 	bl	4889f8 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE>
  5dce88:	e5983000 	ldr	r3, [r8]
  5dce8c:	e1a00008 	mov	r0, r8
  5dce90:	e1a0e00f 	mov	lr, pc
  5dce94:	e593f03c 	ldr	pc, [r3, #60]
  5dce98:	e59d00b0 	ldr	r0, [sp, #176]
  5dce9c:	e28d1f63 	add	r1, sp, #396	; 0x18c
  5dcea0:	e240000c 	sub	r0, r0, #12	; 0xc
  5dcea4:	ebf8a06d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dcea8:	e59d00ac 	ldr	r0, [sp, #172]
  5dceac:	e28d1e19 	add	r1, sp, #400	; 0x190
  5dceb0:	e240000c 	sub	r0, r0, #12	; 0xc
  5dceb4:	ebf8a069 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dceb8:	e59d0090 	ldr	r0, [sp, #144]
  5dcebc:	e28d1f65 	add	r1, sp, #404	; 0x194
  5dcec0:	e240000c 	sub	r0, r0, #12	; 0xc
  5dcec4:	ebf8a065 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dcec8:	e59d007c 	ldr	r0, [sp, #124]
  5dcecc:	e28d1f66 	add	r1, sp, #408	; 0x198
  5dced0:	e240000c 	sub	r0, r0, #12	; 0xc
  5dced4:	ebf8a061 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dced8:	e59d0078 	ldr	r0, [sp, #120]
  5dcedc:	e28d1f67 	add	r1, sp, #412	; 0x19c
  5dcee0:	e240000c 	sub	r0, r0, #12	; 0xc
  5dcee4:	ebf8a05d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dcee8:	e28d1e1a 	add	r1, sp, #416	; 0x1a0
  5dceec:	eafffe7a 	b	5dc8dc <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xae4>
  5dcef0:	e1a0000d 	mov	r0, sp
  5dcef4:	ebfff9ff 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dcef8:	e1a01007 	mov	r1, r7
  5dcefc:	e1a0000d 	mov	r0, sp
  5dcf00:	e3a03000 	mov	r3, #0	; 0x0
  5dcf04:	e58d306c 	str	r3, [sp, #108]
  5dcf08:	e58d3064 	str	r3, [sp, #100]
  5dcf0c:	e58d3068 	str	r3, [sp, #104]
  5dcf10:	ebffef7f 	bl	5d8d14 <_ZN7Structs12ParentMarker4ReadER10DataStream>
  5dcf14:	e51f11c8 	ldr	r1, [pc, #-456]	; 5dcd54 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf5c>
  5dcf18:	e30022db 	movw	r2, #731	; 0x2db
  5dcf1c:	e3a03001 	mov	r3, #1	; 0x1
  5dcf20:	e3a0009c 	mov	r0, #156	; 0x9c
  5dcf24:	e08f1001 	add	r1, pc, r1
  5dcf28:	ebf6bcdf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dcf2c:	e3a01001 	mov	r1, #1	; 0x1
  5dcf30:	e1a08000 	mov	r8, r0
  5dcf34:	e1a07000 	mov	r7, r0
  5dcf38:	ebfb3c99 	bl	4ac1a4 <_ZN12ParentMarkerC1Eb>
  5dcf3c:	e5983000 	ldr	r3, [r8]
  5dcf40:	e593a104 	ldr	sl, [r3, #260]
  5dcf44:	ebf9e1c7 	bl	455668 <_ZN13CLightFactory11getInstanceEv>
  5dcf48:	e1a0100d 	mov	r1, sp
  5dcf4c:	e1a02000 	mov	r2, r0
  5dcf50:	e1a00008 	mov	r0, r8
  5dcf54:	e12fff3a 	blx	sl
  5dcf58:	e1a00008 	mov	r0, r8
  5dcf5c:	e5983000 	ldr	r3, [r8]
  5dcf60:	e1a0e00f 	mov	lr, pc
  5dcf64:	e593f03c 	ldr	pc, [r3, #60]
  5dcf68:	e28d0064 	add	r0, sp, #100	; 0x64
  5dcf6c:	ebf86379 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  5dcf70:	e1a0000d 	mov	r0, sp
  5dcf74:	ebfad03a 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  5dcf78:	eafffc44 	b	5dc090 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x298>
  5dcf7c:	e1a0000d 	mov	r0, sp
  5dcf80:	ebfff9dc 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dcf84:	e1a0000d 	mov	r0, sp
  5dcf88:	e1a01007 	mov	r1, r7
  5dcf8c:	ebf90aea 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5dcf90:	e51f1240 	ldr	r1, [pc, #-576]	; 5dcd58 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf60>
  5dcf94:	e3a03001 	mov	r3, #1	; 0x1
  5dcf98:	e3a02fb7 	mov	r2, #732	; 0x2dc
  5dcf9c:	e08f1001 	add	r1, pc, r1
  5dcfa0:	e3a00088 	mov	r0, #136	; 0x88
  5dcfa4:	ebf6bcc0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dcfa8:	e3a01001 	mov	r1, #1	; 0x1
  5dcfac:	e1a08000 	mov	r8, r0
  5dcfb0:	e1a07000 	mov	r7, r0
  5dcfb4:	ebfbae0d 	bl	4c87f0 <_ZN14TransformationC1Eb>
  5dcfb8:	ebf9e1aa 	bl	455668 <_ZN13CLightFactory11getInstanceEv>
  5dcfbc:	e1a0100d 	mov	r1, sp
  5dcfc0:	e1a02000 	mov	r2, r0
  5dcfc4:	e1a00008 	mov	r0, r8
  5dcfc8:	ebfbae41 	bl	4c88d4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  5dcfcc:	eafffdb1 	b	5dc698 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x8a0>
  5dcfd0:	e1a0000d 	mov	r0, sp
  5dcfd4:	ebfff9c7 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dcfd8:	e1a01007 	mov	r1, r7
  5dcfdc:	e1a0000d 	mov	r0, sp
  5dcfe0:	ebfb1c7b 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dcfe4:	e51f1290 	ldr	r1, [pc, #-656]	; 5dcd5c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf64>
  5dcfe8:	e3a03001 	mov	r3, #1	; 0x1
  5dcfec:	e30022dd 	movw	r2, #733	; 0x2dd
  5dcff0:	e08f1001 	add	r1, pc, r1
  5dcff4:	e3a00f4a 	mov	r0, #296	; 0x128
  5dcff8:	ebf6bcab 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dcffc:	e3a01001 	mov	r1, #1	; 0x1
  5dd000:	e1a08000 	mov	r8, r0
  5dd004:	e1a07000 	mov	r7, r0
  5dd008:	ebfc8d55 	bl	500564 <_ZN14VendingMachineC1Eb>
  5dd00c:	e1a00008 	mov	r0, r8
  5dd010:	e1a0100d 	mov	r1, sp
  5dd014:	e3a02000 	mov	r2, #0	; 0x0
  5dd018:	e5983000 	ldr	r3, [r8]
  5dd01c:	e1a0e00f 	mov	lr, pc
  5dd020:	e593f108 	ldr	pc, [r3, #264]
  5dd024:	eafffd9b 	b	5dc698 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x8a0>
  5dd028:	e1a0000d 	mov	r0, sp
  5dd02c:	ebfff9b1 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dd030:	e1a0000d 	mov	r0, sp
  5dd034:	e1a01007 	mov	r1, r7
  5dd038:	ebfb1c65 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dd03c:	e51f12e4 	ldr	r1, [pc, #-740]	; 5dcd60 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf68>
  5dd040:	e3a03001 	mov	r3, #1	; 0x1
  5dd044:	e30022de 	movw	r2, #734	; 0x2de
  5dd048:	e08f1001 	add	r1, pc, r1
  5dd04c:	e3a00d05 	mov	r0, #320	; 0x140
  5dd050:	ebf6bc95 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dd054:	e3a01001 	mov	r1, #1	; 0x1
  5dd058:	e1a08000 	mov	r8, r0
  5dd05c:	e1a07000 	mov	r7, r0
  5dd060:	ebfc7079 	bl	4f924c <_ZN6ParrotC1Eb>
  5dd064:	eaffffe8 	b	5dd00c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1214>
  5dd068:	e1a0000d 	mov	r0, sp
  5dd06c:	ebfff9a1 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dd070:	e1a0000d 	mov	r0, sp
  5dd074:	e1a01007 	mov	r1, r7
  5dd078:	ebfb1c55 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dd07c:	e51f1320 	ldr	r1, [pc, #-800]	; 5dcd64 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf6c>
  5dd080:	e3a03001 	mov	r3, #1	; 0x1
  5dd084:	e30022df 	movw	r2, #735	; 0x2df
  5dd088:	e08f1001 	add	r1, pc, r1
  5dd08c:	e3a00e11 	mov	r0, #272	; 0x110
  5dd090:	ebf6bc85 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dd094:	e3a01001 	mov	r1, #1	; 0x1
  5dd098:	e1a08000 	mov	r8, r0
  5dd09c:	e1a07000 	mov	r7, r0
  5dd0a0:	ebfc6acb 	bl	4f7bd4 <_ZN7GasTankC1Eb>
  5dd0a4:	eaffffd8 	b	5dd00c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1214>
  5dd0a8:	e1a0000d 	mov	r0, sp
  5dd0ac:	ebfff991 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dd0b0:	e1a0000d 	mov	r0, sp
  5dd0b4:	e1a01007 	mov	r1, r7
  5dd0b8:	ebfb1c45 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dd0bc:	e51f135c 	ldr	r1, [pc, #-860]	; 5dcd68 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf70>
  5dd0c0:	e3a03001 	mov	r3, #1	; 0x1
  5dd0c4:	e3a02e2e 	mov	r2, #736	; 0x2e0
  5dd0c8:	e08f1001 	add	r1, pc, r1
  5dd0cc:	e3a00f42 	mov	r0, #264	; 0x108
  5dd0d0:	ebf6bc75 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dd0d4:	e3a01001 	mov	r1, #1	; 0x1
  5dd0d8:	e1a08000 	mov	r8, r0
  5dd0dc:	e1a07000 	mov	r7, r0
  5dd0e0:	ebfc6df5 	bl	4f88bc <_ZN5JesusC1Eb>
  5dd0e4:	eaffffc8 	b	5dd00c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1214>
  5dd0e8:	e1a0000d 	mov	r0, sp
  5dd0ec:	ebfff981 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dd0f0:	e1a0000d 	mov	r0, sp
  5dd0f4:	e1a01007 	mov	r1, r7
  5dd0f8:	ebfb1c35 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dd0fc:	e51f1398 	ldr	r1, [pc, #-920]	; 5dcd6c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf74>
  5dd100:	e3a03001 	mov	r3, #1	; 0x1
  5dd104:	e30022e1 	movw	r2, #737	; 0x2e1
  5dd108:	e08f1001 	add	r1, pc, r1
  5dd10c:	e3a00f42 	mov	r0, #264	; 0x108
  5dd110:	ebf6bc65 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dd114:	e3a01001 	mov	r1, #1	; 0x1
  5dd118:	e1a08000 	mov	r8, r0
  5dd11c:	e1a07000 	mov	r7, r0
  5dd120:	ebfc6f8d 	bl	4f8f5c <_ZN8TombDoorC1Eb>
  5dd124:	eaffffb8 	b	5dd00c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1214>
  5dd128:	e1a0000d 	mov	r0, sp
  5dd12c:	ebfff971 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dd130:	e1a0000d 	mov	r0, sp
  5dd134:	e1a01007 	mov	r1, r7
  5dd138:	ebfb1c25 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dd13c:	e51f13d4 	ldr	r1, [pc, #-980]	; 5dcd70 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf78>
  5dd140:	e3a03001 	mov	r3, #1	; 0x1
  5dd144:	e30022e2 	movw	r2, #738	; 0x2e2
  5dd148:	e08f1001 	add	r1, pc, r1
  5dd14c:	e3a00e19 	mov	r0, #400	; 0x190
  5dd150:	ebf6bc55 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dd154:	e3a01001 	mov	r1, #1	; 0x1
  5dd158:	e1a08000 	mov	r8, r0
  5dd15c:	e1a07000 	mov	r7, r0
  5dd160:	ebfc6bc0 	bl	4f8068 <_ZN13GhettoBlasterC1Eb>
  5dd164:	eaffffa8 	b	5dd00c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1214>
  5dd168:	e1a0000d 	mov	r0, sp
  5dd16c:	ebfffb0b 	bl	5dbda0 <_ZN7Structs7VehicleC2Ev>
  5dd170:	e51f3404 	ldr	r3, [pc, #-1028]	; 5dcd74 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf7c>
  5dd174:	e1a01007 	mov	r1, r7
  5dd178:	e1a0000d 	mov	r0, sp
  5dd17c:	e7983003 	ldr	r3, [r8, r3]
  5dd180:	e283300c 	add	r3, r3, #12	; 0xc
  5dd184:	e58d316c 	str	r3, [sp, #364]
  5dd188:	e58d3168 	str	r3, [sp, #360]
  5dd18c:	ebfbc8c7 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  5dd190:	e1a00007 	mov	r0, r7
  5dd194:	e28d1f5a 	add	r1, sp, #360	; 0x168
  5dd198:	ebfd612d 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dd19c:	e1a00007 	mov	r0, r7
  5dd1a0:	e28d1f5b 	add	r1, sp, #364	; 0x16c
  5dd1a4:	ebfd612a 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5dd1a8:	e1a00007 	mov	r0, r7
  5dd1ac:	ebfd608d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dd1b0:	e51f1440 	ldr	r1, [pc, #-1088]	; 5dcd78 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf80>
  5dd1b4:	e30022e7 	movw	r2, #743	; 0x2e7
  5dd1b8:	e3a03001 	mov	r3, #1	; 0x1
  5dd1bc:	e08f1001 	add	r1, pc, r1
  5dd1c0:	e58d0170 	str	r0, [sp, #368]
  5dd1c4:	e3a00e92 	mov	r0, #2336	; 0x920
  5dd1c8:	ebf6bc37 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dd1cc:	e3a01001 	mov	r1, #1	; 0x1
  5dd1d0:	e1a08000 	mov	r8, r0
  5dd1d4:	e1a07000 	mov	r7, r0
  5dd1d8:	ebfc3ac5 	bl	4ebcf4 <_ZN7JetpackC1Eb>
  5dd1dc:	e1a0100d 	mov	r1, sp
  5dd1e0:	e1a00008 	mov	r0, r8
  5dd1e4:	e5983000 	ldr	r3, [r8]
  5dd1e8:	e1a0e00f 	mov	lr, pc
  5dd1ec:	e593f1d0 	ldr	pc, [r3, #464]
  5dd1f0:	e1a00008 	mov	r0, r8
  5dd1f4:	e5983000 	ldr	r3, [r8]
  5dd1f8:	e1a0e00f 	mov	lr, pc
  5dd1fc:	e593f03c 	ldr	pc, [r3, #60]
  5dd200:	e59d016c 	ldr	r0, [sp, #364]
  5dd204:	e28d1f62 	add	r1, sp, #392	; 0x188
  5dd208:	e240000c 	sub	r0, r0, #12	; 0xc
  5dd20c:	ebf89f93 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dd210:	e28d1f61 	add	r1, sp, #388	; 0x184
  5dd214:	eafffbd7 	b	5dc178 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x380>
  5dd218:	e1a0000d 	mov	r0, sp
  5dd21c:	ebfff935 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dd220:	e1a0000d 	mov	r0, sp
  5dd224:	e1a01007 	mov	r1, r7
  5dd228:	ebfb1be9 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  5dd22c:	e51f14b8 	ldr	r1, [pc, #-1208]	; 5dcd7c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf84>
  5dd230:	e3a03001 	mov	r3, #1	; 0x1
  5dd234:	e30022e3 	movw	r2, #739	; 0x2e3
  5dd238:	e08f1001 	add	r1, pc, r1
  5dd23c:	e3a00f42 	mov	r0, #264	; 0x108
  5dd240:	ebf6bc19 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dd244:	e3a01001 	mov	r1, #1	; 0x1
  5dd248:	e1a08000 	mov	r8, r0
  5dd24c:	e1a07000 	mov	r7, r0
  5dd250:	ebfc6532 	bl	4f6720 <_ZN10GameObjectC1Eb>
  5dd254:	eaffff6c 	b	5dd00c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1214>
  5dd258:	e1a0000d 	mov	r0, sp
  5dd25c:	ebfff925 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dd260:	e1a01007 	mov	r1, r7
  5dd264:	e1a0000d 	mov	r0, sp
  5dd268:	e3a03000 	mov	r3, #0	; 0x0
  5dd26c:	e58d3070 	str	r3, [sp, #112]
  5dd270:	e58d3068 	str	r3, [sp, #104]
  5dd274:	e58d306c 	str	r3, [sp, #108]
  5dd278:	ebffef08 	bl	5d8ea0 <_ZN7Structs10SpawnPoint4ReadER10DataStream>
  5dd27c:	e51f1504 	ldr	r1, [pc, #-1284]	; 5dcd80 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf88>
  5dd280:	e3a02fb9 	mov	r2, #740	; 0x2e4
  5dd284:	e3a03001 	mov	r3, #1	; 0x1
  5dd288:	e3a00098 	mov	r0, #152	; 0x98
  5dd28c:	e08f1001 	add	r1, pc, r1
  5dd290:	ebf6bc05 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dd294:	e3a01001 	mov	r1, #1	; 0x1
  5dd298:	e1a07000 	mov	r7, r0
  5dd29c:	e1a08000 	mov	r8, r0
  5dd2a0:	ebfb8ee9 	bl	4c0e4c <_ZN10SpawnPointC1Eb>
  5dd2a4:	e1a00007 	mov	r0, r7
  5dd2a8:	e1a0100d 	mov	r1, sp
  5dd2ac:	ebfb8f81 	bl	4c10b8 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE>
  5dd2b0:	e5973000 	ldr	r3, [r7]
  5dd2b4:	e1a00007 	mov	r0, r7
  5dd2b8:	e1a0e00f 	mov	lr, pc
  5dd2bc:	e593f03c 	ldr	pc, [r3, #60]
  5dd2c0:	e28d0068 	add	r0, sp, #104	; 0x68
  5dd2c4:	ebf8612d 	bl	3f5780 <_ZNSt6vectorIi13GameAllocatorIiEED1Ev>
  5dd2c8:	e1a0000d 	mov	r0, sp
  5dd2cc:	ebfacf64 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  5dd2d0:	e3a01001 	mov	r1, #1	; 0x1
  5dd2d4:	e5980050 	ldr	r0, [r8, #80]
  5dd2d8:	e2647020 	rsb	r7, r4, #32	; 0x20
  5dd2dc:	e2546020 	subs	r6, r4, #32	; 0x20
  5dd2e0:	e1a03731 	lsr	r3, r1, r7
  5dd2e4:	e595c010 	ldr	ip, [r5, #16]
  5dd2e8:	e3a07000 	mov	r7, #0	; 0x0
  5dd2ec:	e1a05300 	lsl	r5, r0, #6
  5dd2f0:	51a03611 	lslpl	r3, r1, r6
  5dd2f4:	eafffb6d 	b	5dc0b0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x2b8>
  5dd2f8:	e1a0000d 	mov	r0, sp
  5dd2fc:	ebfff8fd 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dd300:	e1a01007 	mov	r1, r7
  5dd304:	e1a0000d 	mov	r0, sp
  5dd308:	e3a03000 	mov	r3, #0	; 0x0
  5dd30c:	e58d3070 	str	r3, [sp, #112]
  5dd310:	e58d3068 	str	r3, [sp, #104]
  5dd314:	e58d306c 	str	r3, [sp, #108]
  5dd318:	ebffeee0 	bl	5d8ea0 <_ZN7Structs10SpawnPoint4ReadER10DataStream>
  5dd31c:	e1a00007 	mov	r0, r7
  5dd320:	ebfd6030 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dd324:	e58d007c 	str	r0, [sp, #124]
  5dd328:	e1a00007 	mov	r0, r7
  5dd32c:	ebfd602d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dd330:	e1a01007 	mov	r1, r7
  5dd334:	e58d0080 	str	r0, [sp, #128]
  5dd338:	e28d0084 	add	r0, sp, #132	; 0x84
  5dd33c:	ebffeeca 	bl	5d8e6c <_ZN7Structs8SVector34ReadER10DataStream>
  5dd340:	e1a01007 	mov	r1, r7
  5dd344:	e28d0090 	add	r0, sp, #144	; 0x90
  5dd348:	ebffeec7 	bl	5d8e6c <_ZN7Structs8SVector34ReadER10DataStream>
  5dd34c:	e51f15d0 	ldr	r1, [pc, #-1488]	; 5dcd84 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf8c>
  5dd350:	e30022e5 	movw	r2, #741	; 0x2e5
  5dd354:	e3a03001 	mov	r3, #1	; 0x1
  5dd358:	e08f1001 	add	r1, pc, r1
  5dd35c:	e3a000e8 	mov	r0, #232	; 0xe8
  5dd360:	ebf6bbd1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dd364:	e3a01001 	mov	r1, #1	; 0x1
  5dd368:	e1a07000 	mov	r7, r0
  5dd36c:	e1a08000 	mov	r8, r0
  5dd370:	ebfb9574 	bl	4c2948 <_ZN9SpawnZoneC1Eb>
  5dd374:	e1a0100d 	mov	r1, sp
  5dd378:	e1a00007 	mov	r0, r7
  5dd37c:	e5973000 	ldr	r3, [r7]
  5dd380:	e1a0e00f 	mov	lr, pc
  5dd384:	e593f10c 	ldr	pc, [r3, #268]
  5dd388:	eaffffc8 	b	5dd2b0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x14b8>
  5dd38c:	e1a0000d 	mov	r0, sp
  5dd390:	ebfff8d8 	bl	5db6f8 <_ZN7Structs15GameObjectBasicC2Ev>
  5dd394:	e1a0000d 	mov	r0, sp
  5dd398:	e1a01007 	mov	r1, r7
  5dd39c:	e3a03000 	mov	r3, #0	; 0x0
  5dd3a0:	e58d306c 	str	r3, [sp, #108]
  5dd3a4:	e58d3064 	str	r3, [sp, #100]
  5dd3a8:	e58d3068 	str	r3, [sp, #104]
  5dd3ac:	ebffee58 	bl	5d8d14 <_ZN7Structs12ParentMarker4ReadER10DataStream>
  5dd3b0:	e28d0070 	add	r0, sp, #112	; 0x70
  5dd3b4:	e1a01007 	mov	r1, r7
  5dd3b8:	ebffeeab 	bl	5d8e6c <_ZN7Structs8SVector34ReadER10DataStream>
  5dd3bc:	e1a01007 	mov	r1, r7
  5dd3c0:	e28d007c 	add	r0, sp, #124	; 0x7c
  5dd3c4:	ebffeea8 	bl	5d8e6c <_ZN7Structs8SVector34ReadER10DataStream>
  5dd3c8:	e51f1648 	ldr	r1, [pc, #-1608]	; 5dcd88 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xf90>
  5dd3cc:	e30022e6 	movw	r2, #742	; 0x2e6
  5dd3d0:	e3a03001 	mov	r3, #1	; 0x1
  5dd3d4:	e08f1001 	add	r1, pc, r1
  5dd3d8:	e3a000b8 	mov	r0, #184	; 0xb8
  5dd3dc:	ebf6bbb2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5dd3e0:	e3a01001 	mov	r1, #1	; 0x1
  5dd3e4:	e1a08000 	mov	r8, r0
  5dd3e8:	e1a07000 	mov	r7, r0
  5dd3ec:	ebfb3fa3 	bl	4ad280 <_ZN16JumpParentMarkerC1Eb>
  5dd3f0:	e5983000 	ldr	r3, [r8]
  5dd3f4:	e593a108 	ldr	sl, [r3, #264]
  5dd3f8:	ebf9e09a 	bl	455668 <_ZN13CLightFactory11getInstanceEv>
  5dd3fc:	e1a0100d 	mov	r1, sp
  5dd400:	e1a02000 	mov	r2, r0
  5dd404:	e1a00008 	mov	r0, r8
  5dd408:	e12fff3a 	blx	sl
  5dd40c:	e1a00008 	mov	r0, r8
  5dd410:	e5983000 	ldr	r3, [r8]
  5dd414:	e1a0e00f 	mov	lr, pc
  5dd418:	e593f03c 	ldr	pc, [r3, #60]
  5dd41c:	e28d0064 	add	r0, sp, #100	; 0x64
  5dd420:	ebf8624c 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  5dd424:	eafffc86 	b	5dc644 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x84c>
