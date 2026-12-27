/* _ZN3Car6UpdateEi
 * Car::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7564
 * Address: 0x004e0024  Size: 0x24c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 7564
 * Status: analysis listing
 */

004e0024 <_ZN3Car6UpdateEi>:
  4e0024:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4e0028:	e1a06000 	mov	r6, r0
  4e002c:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  4e0030:	eb05061d 	bl	6218ac <_ZN7Vehicle6UpdateEi>
  4e0034:	e5d64054 	ldrb	r4, [r6, #84]
  4e0038:	e3540000 	cmp	r4, #0	; 0x0
  4e003c:	1a000032 	bne	4e010c <_ZN3Car6UpdateEi+0xe8>
  4e0040:	e5d631a9 	ldrb	r3, [r6, #425]
  4e0044:	e3530000 	cmp	r3, #0	; 0x0
  4e0048:	0a00002f 	beq	4e010c <_ZN3Car6UpdateEi+0xe8>
  4e004c:	e59f8204 	ldr	r8, [pc, #516]	; 4e0258 <_ZN3Car6UpdateEi+0x234>
  4e0050:	e28d7054 	add	r7, sp, #84	; 0x54
  4e0054:	e59fa200 	ldr	sl, [pc, #512]	; 4e025c <_ZN3Car6UpdateEi+0x238>
  4e0058:	e59f9200 	ldr	r9, [pc, #512]	; 4e0260 <_ZN3Car6UpdateEi+0x23c>
  4e005c:	e08f8008 	add	r8, pc, r8
  4e0060:	e5965024 	ldr	r5, [r6, #36]
  4e0064:	e08fa00a 	add	sl, pc, sl
  4e0068:	e08f9009 	add	r9, pc, r9
  4e006c:	e5953124 	ldr	r3, [r5, #292]
  4e0070:	e3530000 	cmp	r3, #0	; 0x0
  4e0074:	0a00001d 	beq	4e00f0 <_ZN3Car6UpdateEi+0xcc>
  4e0078:	e5933010 	ldr	r3, [r3, #16]
  4e007c:	e1a02004 	mov	r2, r4
  4e0080:	e1a00007 	mov	r0, r7
  4e0084:	e1a01005 	mov	r1, r5
  4e0088:	e5933020 	ldr	r3, [r3, #32]
  4e008c:	e5933064 	ldr	r3, [r3, #100]
  4e0090:	e1540003 	cmp	r4, r3
  4e0094:	e2844001 	add	r4, r4, #1	; 0x1
  4e0098:	aa00001b 	bge	4e010c <_ZN3Car6UpdateEi+0xe8>
  4e009c:	e5953000 	ldr	r3, [r5]
  4e00a0:	e1a0e00f 	mov	lr, pc
  4e00a4:	e593f08c 	ldr	pc, [r3, #140]
  4e00a8:	e59db054 	ldr	fp, [sp, #84]
  4e00ac:	e35b0000 	cmp	fp, #0	; 0x0
  4e00b0:	0affffed 	beq	4e006c <_ZN3Car6UpdateEi+0x48>
  4e00b4:	e59b3000 	ldr	r3, [fp]
  4e00b8:	e3530002 	cmp	r3, #2	; 0x2
  4e00bc:	0a00004b 	beq	4e01f0 <_ZN3Car6UpdateEi+0x1cc>
  4e00c0:	e3a01001 	mov	r1, #1	; 0x1
  4e00c4:	e1a0000b 	mov	r0, fp
  4e00c8:	ebfa9aea 	bl	386c78 <__aeabi_uwrite8+0x648>
  4e00cc:	e3500000 	cmp	r0, #0	; 0x0
  4e00d0:	1affffe5 	bne	4e006c <_ZN3Car6UpdateEi+0x48>
  4e00d4:	e1a0000b 	mov	r0, fp
  4e00d8:	eb09acb9 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4e00dc:	e1a0000b 	mov	r0, fp
  4e00e0:	ebfab15f 	bl	38c664 <_ZdlPv>
  4e00e4:	e5953124 	ldr	r3, [r5, #292]
  4e00e8:	e3530000 	cmp	r3, #0	; 0x0
  4e00ec:	1affffe1 	bne	4e0078 <_ZN3Car6UpdateEi+0x54>
  4e00f0:	e1a03009 	mov	r3, r9
  4e00f4:	e1a00008 	mov	r0, r8
  4e00f8:	e3a010a6 	mov	r1, #166	; 0xa6
  4e00fc:	e1a0200a 	mov	r2, sl
  4e0100:	ebfa449e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e0104:	e5953124 	ldr	r3, [r5, #292]
  4e0108:	eaffffda 	b	4e0078 <_ZN3Car6UpdateEi+0x54>
  4e010c:	e59f3150 	ldr	r3, [pc, #336]	; 4e0264 <_ZN3Car6UpdateEi+0x240>
  4e0110:	e79f5003 	ldr	r5, [pc, r3]
  4e0114:	e5954000 	ldr	r4, [r5]
  4e0118:	e3540000 	cmp	r4, #0	; 0x0
  4e011c:	0a00003f 	beq	4e0220 <_ZN3Car6UpdateEi+0x1fc>
  4e0120:	e5d63793 	ldrb	r3, [r6, #1939]
  4e0124:	e3530000 	cmp	r3, #0	; 0x0
  4e0128:	0a000020 	beq	4e01b0 <_ZN3Car6UpdateEi+0x18c>
  4e012c:	e59635dc 	ldr	r3, [r6, #1500]
  4e0130:	e3530000 	cmp	r3, #0	; 0x0
  4e0134:	da00001d 	ble	4e01b0 <_ZN3Car6UpdateEi+0x18c>
  4e0138:	e2865e83 	add	r5, r6, #2096	; 0x830
  4e013c:	e1a00004 	mov	r0, r4
  4e0140:	e2855008 	add	r5, r5, #8	; 0x8
  4e0144:	e1a01005 	mov	r1, r5
  4e0148:	eb0188a4 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4e014c:	e3500000 	cmp	r0, #0	; 0x0
  4e0150:	1a000029 	bne	4e01fc <_ZN3Car6UpdateEi+0x1d8>
  4e0154:	e28d7048 	add	r7, sp, #72	; 0x48
  4e0158:	e59611ec 	ldr	r1, [r6, #492]
  4e015c:	e1a00007 	mov	r0, r7
  4e0160:	e28d6010 	add	r6, sp, #16	; 0x10
  4e0164:	eb06e1dd 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e0168:	e59f20f8 	ldr	r2, [pc, #248]	; 4e0268 <_ZN3Car6UpdateEi+0x244>
  4e016c:	e1a03007 	mov	r3, r7
  4e0170:	e1a01004 	mov	r1, r4
  4e0174:	e08f2002 	add	r2, pc, r2
  4e0178:	e1a00006 	mov	r0, r6
  4e017c:	e3a0c001 	mov	ip, #1	; 0x1
  4e0180:	eddf7a33 	flds	s15, [pc, #204]
  4e0184:	e58dc004 	str	ip, [sp, #4]
  4e0188:	edcd7a02 	fsts	s15, [sp, #8]
  4e018c:	e58dc000 	str	ip, [sp]
  4e0190:	eb00f434 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4e0194:	e1a00005 	mov	r0, r5
  4e0198:	e1a01006 	mov	r1, r6
  4e019c:	eb10e1f8 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4e01a0:	e1a00006 	mov	r0, r6
  4e01a4:	eb10e193 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4e01a8:	e28dd05c 	add	sp, sp, #92	; 0x5c
  4e01ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4e01b0:	e2866e83 	add	r6, r6, #2096	; 0x830
  4e01b4:	e1a00004 	mov	r0, r4
  4e01b8:	e2866008 	add	r6, r6, #8	; 0x8
  4e01bc:	e1a01006 	mov	r1, r6
  4e01c0:	eb018886 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4e01c4:	e3500000 	cmp	r0, #0	; 0x0
  4e01c8:	0afffff6 	beq	4e01a8 <_ZN3Car6UpdateEi+0x184>
  4e01cc:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4e01d0:	e1a00004 	mov	r0, r4
  4e01d4:	e1a01006 	mov	r1, r6
  4e01d8:	e3432e4c 	movt	r2, #15948	; 0x3e4c
  4e01dc:	eb0184b8 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4e01e0:	e1a00004 	mov	r0, r4
  4e01e4:	e1a01006 	mov	r1, r6
  4e01e8:	eb018418 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4e01ec:	eaffffed 	b	4e01a8 <_ZN3Car6UpdateEi+0x184>
  4e01f0:	e1a0000b 	mov	r0, fp
  4e01f4:	eb09b2fd 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4e01f8:	eaffffb0 	b	4e00c0 <_ZN3Car6UpdateEi+0x9c>
  4e01fc:	e28d703c 	add	r7, sp, #60	; 0x3c
  4e0200:	e59611ec 	ldr	r1, [r6, #492]
  4e0204:	e1a00007 	mov	r0, r7
  4e0208:	eb06e1b4 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e020c:	e1a00004 	mov	r0, r4
  4e0210:	e1a01005 	mov	r1, r5
  4e0214:	e1a02007 	mov	r2, r7
  4e0218:	eb018978 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4e021c:	eaffffe1 	b	4e01a8 <_ZN3Car6UpdateEi+0x184>
  4e0220:	eb10c12c 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4e0224:	e59f1040 	ldr	r1, [pc, #64]	; 4e026c <_ZN3Car6UpdateEi+0x248>
  4e0228:	e30021df 	movw	r2, #479	; 0x1df
  4e022c:	e3a03001 	mov	r3, #1	; 0x1
  4e0230:	e08f1001 	add	r1, pc, r1
  4e0234:	e1a07000 	mov	r7, r0
  4e0238:	e3a00f56 	mov	r0, #344	; 0x158
  4e023c:	ebfab01a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4e0240:	e1a01007 	mov	r1, r7
  4e0244:	e1a04000 	mov	r4, r0
  4e0248:	eb0180f0 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4e024c:	e5854000 	str	r4, [r5]
  4e0250:	eaffffb2 	b	4e0120 <_ZN3Car6UpdateEi+0xfc>
  4e0254:	3e4ccccd 	.word	0x3e4ccccd
  4e0258:	00849d38 	.word	0x00849d38
  4e025c:	00864c84 	.word	0x00864c84
  4e0260:	00849d68 	.word	0x00849d68
  4e0264:	009a6e68 	.word	0x009a6e68
  4e0268:	00863730 	.word	0x00863730
  4e026c:	00849d08 	.word	0x00849d08
