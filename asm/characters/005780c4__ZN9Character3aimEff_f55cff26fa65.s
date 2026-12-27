/* _ZN9Character3aimEff
 * Character::aim(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21227
 * Address: 0x005780c4  Size: 0x264
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 21227
 * Status: analysis listing
 */

005780c4 <_ZN9Character3aimEff>:
  5780c4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5780c8:	e5903884 	ldr	r3, [r0, #2180]
  5780cc:	e59f523c 	ldr	r5, [pc, #572]	; 578310 <_ZN9Character3aimEff+0x24c>
  5780d0:	e1a04000 	mov	r4, r0
  5780d4:	e3530000 	cmp	r3, #0	; 0x0
  5780d8:	e1a0a001 	mov	sl, r1
  5780dc:	e08f5005 	add	r5, pc, r5
  5780e0:	e1a08002 	mov	r8, r2
  5780e4:	0a000007 	beq	578108 <_ZN9Character3aimEff+0x44>
  5780e8:	e30038b8 	movw	r3, #2232	; 0x8b8
  5780ec:	e3a01000 	mov	r1, #0	; 0x0
  5780f0:	e18060d3 	ldrd	r6, [r0, r3]
  5780f4:	e3a00c01 	mov	r0, #256	; 0x100
  5780f8:	e0062000 	and	r2, r6, r0
  5780fc:	e0073001 	and	r3, r7, r1
  578100:	e3520c01 	cmp	r2, #256	; 0x100
  578104:	0a00001b 	beq	578178 <_ZN9Character3aimEff+0xb4>
  578108:	e59f6204 	ldr	r6, [pc, #516]	; 578314 <_ZN9Character3aimEff+0x250>
  57810c:	e7957006 	ldr	r7, [r5, r6]
  578110:	e5970000 	ldr	r0, [r7]
  578114:	e3500000 	cmp	r0, #0	; 0x0
  578118:	0a000055 	beq	578274 <_ZN9Character3aimEff+0x1b0>
  57811c:	e2847070 	add	r7, r4, #112	; 0x70
  578120:	e3a02001 	mov	r2, #1	; 0x1
  578124:	e1a01007 	mov	r1, r7
  578128:	eb01bb49 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57812c:	e59434b0 	ldr	r3, [r4, #1200]
  578130:	e1500003 	cmp	r0, r3
  578134:	e1a09000 	mov	r9, r0
  578138:	0a000032 	beq	578208 <_ZN9Character3aimEff+0x144>
  57813c:	e7955006 	ldr	r5, [r5, r6]
  578140:	e5950000 	ldr	r0, [r5]
  578144:	e3500000 	cmp	r0, #0	; 0x0
  578148:	0a000063 	beq	5782dc <_ZN9Character3aimEff+0x218>
  57814c:	e1a01007 	mov	r1, r7
  578150:	e3a02096 	mov	r2, #150	; 0x96
  578154:	eb01bb3e 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  578158:	e59434b0 	ldr	r3, [r4, #1200]
  57815c:	e1500003 	cmp	r0, r3
  578160:	e1a05000 	mov	r5, r0
  578164:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  578168:	e594444c 	ldr	r4, [r4, #1100]
  57816c:	ebfcae3a 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  578170:	e1a00005 	mov	r0, r5
  578174:	ea000026 	b	578214 <_ZN9Character3aimEff+0x150>
  578178:	e3530000 	cmp	r3, #0	; 0x0
  57817c:	1affffe1 	bne	578108 <_ZN9Character3aimEff+0x44>
  578180:	e59f618c 	ldr	r6, [pc, #396]	; 578314 <_ZN9Character3aimEff+0x250>
  578184:	e7957006 	ldr	r7, [r5, r6]
  578188:	e5970000 	ldr	r0, [r7]
  57818c:	e3500000 	cmp	r0, #0	; 0x0
  578190:	0a00002a 	beq	578240 <_ZN9Character3aimEff+0x17c>
  578194:	e2847070 	add	r7, r4, #112	; 0x70
  578198:	e3a020b2 	mov	r2, #178	; 0xb2
  57819c:	e1a01007 	mov	r1, r7
  5781a0:	eb01bb2b 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  5781a4:	e5943488 	ldr	r3, [r4, #1160]
  5781a8:	e1500003 	cmp	r0, r3
  5781ac:	e1a09000 	mov	r9, r0
  5781b0:	0a00001e 	beq	578230 <_ZN9Character3aimEff+0x16c>
  5781b4:	e7955006 	ldr	r5, [r5, r6]
  5781b8:	e5950000 	ldr	r0, [r5]
  5781bc:	e3500000 	cmp	r0, #0	; 0x0
  5781c0:	0a000038 	beq	5782a8 <_ZN9Character3aimEff+0x1e4>
  5781c4:	e1a01007 	mov	r1, r7
  5781c8:	e3a020cd 	mov	r2, #205	; 0xcd
  5781cc:	eb01bb20 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  5781d0:	e5943488 	ldr	r3, [r4, #1160]
  5781d4:	e1500003 	cmp	r0, r3
  5781d8:	e1a05000 	mov	r5, r0
  5781dc:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  5781e0:	e594444c 	ldr	r4, [r4, #1100]
  5781e4:	ebfcae1c 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  5781e8:	e1a00005 	mov	r0, r5
  5781ec:	eb01b7f2 	bl	5e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>
  5781f0:	e1a0200a 	mov	r2, sl
  5781f4:	e1a03008 	mov	r3, r8
  5781f8:	e5901004 	ldr	r1, [r0, #4]
  5781fc:	e1a00004 	mov	r0, r4
  578200:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  578204:	eafd52af 	b	4cccc8 <_ZN12AnimatorTree18setBlend2_5WeightsEiff>
  578208:	e594444c 	ldr	r4, [r4, #1100]
  57820c:	ebfcae12 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  578210:	e1a00009 	mov	r0, r9
  578214:	eb01b7e8 	bl	5e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>
  578218:	e1a0200a 	mov	r2, sl
  57821c:	e1a03008 	mov	r3, r8
  578220:	e5901004 	ldr	r1, [r0, #4]
  578224:	e1a00004 	mov	r0, r4
  578228:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  57822c:	eafd51a8 	b	4cc8d4 <_ZN12AnimatorTree16setBlend9WeightsEiff>
  578230:	e594444c 	ldr	r4, [r4, #1100]
  578234:	ebfcae08 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  578238:	e1a00009 	mov	r0, r9
  57823c:	eaffffea 	b	5781ec <_ZN9Character3aimEff+0x128>
  578240:	e59f10d0 	ldr	r1, [pc, #208]	; 578318 <_ZN9Character3aimEff+0x254>
  578244:	e3a020c0 	mov	r2, #192	; 0xc0
  578248:	e3a03001 	mov	r3, #1	; 0x1
  57824c:	e3a0004c 	mov	r0, #76	; 0x4c
  578250:	e08f1001 	add	r1, pc, r1
  578254:	ebf85014 	bl	38c2ac <_Z11CustomAllocjPKcii>
  578258:	e1a09000 	mov	r9, r0
  57825c:	eb01b595 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  578260:	e1a00009 	mov	r0, r9
  578264:	e5879000 	str	r9, [r7]
  578268:	eb01b5e3 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57826c:	e5970000 	ldr	r0, [r7]
  578270:	eaffffc7 	b	578194 <_ZN9Character3aimEff+0xd0>
  578274:	e59f10a0 	ldr	r1, [pc, #160]	; 57831c <_ZN9Character3aimEff+0x258>
  578278:	e3a020c0 	mov	r2, #192	; 0xc0
  57827c:	e3a03001 	mov	r3, #1	; 0x1
  578280:	e3a0004c 	mov	r0, #76	; 0x4c
  578284:	e08f1001 	add	r1, pc, r1
  578288:	ebf85007 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57828c:	e1a09000 	mov	r9, r0
  578290:	eb01b588 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  578294:	e1a00009 	mov	r0, r9
  578298:	e5879000 	str	r9, [r7]
  57829c:	eb01b5d6 	bl	5e59fc <_ZN16AnimationManager4initEv>
  5782a0:	e5970000 	ldr	r0, [r7]
  5782a4:	eaffff9c 	b	57811c <_ZN9Character3aimEff+0x58>
  5782a8:	e59f1070 	ldr	r1, [pc, #112]	; 578320 <_ZN9Character3aimEff+0x25c>
  5782ac:	e3a020c0 	mov	r2, #192	; 0xc0
  5782b0:	e3a03001 	mov	r3, #1	; 0x1
  5782b4:	e3a0004c 	mov	r0, #76	; 0x4c
  5782b8:	e08f1001 	add	r1, pc, r1
  5782bc:	ebf84ffa 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5782c0:	e1a06000 	mov	r6, r0
  5782c4:	eb01b57b 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  5782c8:	e1a00006 	mov	r0, r6
  5782cc:	e5856000 	str	r6, [r5]
  5782d0:	eb01b5c9 	bl	5e59fc <_ZN16AnimationManager4initEv>
  5782d4:	e5950000 	ldr	r0, [r5]
  5782d8:	eaffffb9 	b	5781c4 <_ZN9Character3aimEff+0x100>
  5782dc:	e59f1040 	ldr	r1, [pc, #64]	; 578324 <_ZN9Character3aimEff+0x260>
  5782e0:	e3a020c0 	mov	r2, #192	; 0xc0
  5782e4:	e3a03001 	mov	r3, #1	; 0x1
  5782e8:	e3a0004c 	mov	r0, #76	; 0x4c
  5782ec:	e08f1001 	add	r1, pc, r1
  5782f0:	ebf84fed 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5782f4:	e1a06000 	mov	r6, r0
  5782f8:	eb01b56e 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  5782fc:	e1a00006 	mov	r0, r6
  578300:	e5856000 	str	r6, [r5]
  578304:	eb01b5bc 	bl	5e59fc <_ZN16AnimationManager4initEv>
  578308:	e5950000 	ldr	r0, [r5]
  57830c:	eaffff8e 	b	57814c <_ZN9Character3aimEff+0x88>
  578310:	0090d3c8 	.word	0x0090d3c8
  578314:	00004638 	.word	0x00004638
  578318:	007be7a8 	.word	0x007be7a8
  57831c:	007be774 	.word	0x007be774
  578320:	007be740 	.word	0x007be740
  578324:	007be70c 	.word	0x007be70c
