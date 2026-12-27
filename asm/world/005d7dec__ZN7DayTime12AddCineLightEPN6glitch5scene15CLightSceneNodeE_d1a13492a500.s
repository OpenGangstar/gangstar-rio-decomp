/* _ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE
 * DayTime::AddCineLight(glitch::scene::CLightSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6908
 * Address: 0x005d7dec  Size: 0x1a8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 6908
 * Status: analysis listing
 */

005d7dec <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE>:
  5d7dec:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5d7df0:	e5908198 	ldr	r8, [r0, #408]
  5d7df4:	e590619c 	ldr	r6, [r0, #412]
  5d7df8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5d7dfc:	e1a04000 	mov	r4, r0
  5d7e00:	e1580006 	cmp	r8, r6
  5d7e04:	0a000006 	beq	5d7e24 <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0x38>
  5d7e08:	e3580000 	cmp	r8, #0	; 0x0
  5d7e0c:	15881000 	strne	r1, [r8]
  5d7e10:	15908198 	ldrne	r8, [r0, #408]
  5d7e14:	e2888004 	add	r8, r8, #4	; 0x4
  5d7e18:	e5808198 	str	r8, [r0, #408]
  5d7e1c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5d7e20:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5d7e24:	e2805f65 	add	r5, r0, #404	; 0x194
  5d7e28:	e58d1004 	str	r1, [sp, #4]
  5d7e2c:	e1a00005 	mov	r0, r5
  5d7e30:	eb00020e 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d7e34:	e59d1004 	ldr	r1, [sp, #4]
  5d7e38:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  5d7e3c:	0a000050 	beq	5d7f84 <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0x198>
  5d7e40:	e1a00005 	mov	r0, r5
  5d7e44:	e58d1004 	str	r1, [sp, #4]
  5d7e48:	eb000208 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d7e4c:	e1a07000 	mov	r7, r0
  5d7e50:	e1a00005 	mov	r0, r5
  5d7e54:	eb000205 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d7e58:	e3500001 	cmp	r0, #1	; 0x1
  5d7e5c:	20877000 	addcs	r7, r7, r0
  5d7e60:	32877001 	addcc	r7, r7, #1	; 0x1
  5d7e64:	e1a00005 	mov	r0, r5
  5d7e68:	eb000200 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d7e6c:	e59d1004 	ldr	r1, [sp, #4]
  5d7e70:	e1570000 	cmp	r7, r0
  5d7e74:	33e07003 	mvncc	r7, #3	; 0x3
  5d7e78:	33e05103 	mvncc	r5, #-1073741824	; 0xc0000000
  5d7e7c:	2a000035 	bcs	5d7f58 <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0x16c>
  5d7e80:	e594a194 	ldr	sl, [r4, #404]
  5d7e84:	e3550000 	cmp	r5, #0	; 0x0
  5d7e88:	e06aa008 	rsb	sl, sl, r8
  5d7e8c:	e1a0a14a 	asr	sl, sl, #2
  5d7e90:	1a000035 	bne	5d7f6c <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0x180>
  5d7e94:	e085310a 	add	r3, r5, sl, lsl #2
  5d7e98:	e3530000 	cmp	r3, #0	; 0x0
  5d7e9c:	1785110a 	strne	r1, [r5, sl, lsl #2]
  5d7ea0:	e5941194 	ldr	r1, [r4, #404]
  5d7ea4:	e1580001 	cmp	r8, r1
  5d7ea8:	01a03005 	moveq	r3, r5
  5d7eac:	0a00000d 	beq	5d7ee8 <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0xfc>
  5d7eb0:	e2810004 	add	r0, r1, #4	; 0x4
  5d7eb4:	e3a03000 	mov	r3, #0	; 0x0
  5d7eb8:	e0600006 	rsb	r0, r0, r6
  5d7ebc:	e3c00003 	bic	r0, r0, #3	; 0x3
  5d7ec0:	e2800004 	add	r0, r0, #4	; 0x4
  5d7ec4:	e0852003 	add	r2, r5, r3
  5d7ec8:	e3520000 	cmp	r2, #0	; 0x0
  5d7ecc:	17912003 	ldrne	r2, [r1, r3]
  5d7ed0:	17852003 	strne	r2, [r5, r3]
  5d7ed4:	e2833004 	add	r3, r3, #4	; 0x4
  5d7ed8:	e1530000 	cmp	r3, r0
  5d7edc:	1afffff8 	bne	5d7ec4 <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0xd8>
  5d7ee0:	e0818003 	add	r8, r1, r3
  5d7ee4:	e0853003 	add	r3, r5, r3
  5d7ee8:	e5940198 	ldr	r0, [r4, #408]
  5d7eec:	e2836004 	add	r6, r3, #4	; 0x4
  5d7ef0:	e1580000 	cmp	r8, r0
  5d7ef4:	0a00000d 	beq	5d7f30 <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0x144>
  5d7ef8:	e1a02008 	mov	r2, r8
  5d7efc:	e1a03006 	mov	r3, r6
  5d7f00:	e3530000 	cmp	r3, #0	; 0x0
  5d7f04:	15921000 	ldrne	r1, [r2]
  5d7f08:	e2822004 	add	r2, r2, #4	; 0x4
  5d7f0c:	15831000 	strne	r1, [r3]
  5d7f10:	e1500002 	cmp	r0, r2
  5d7f14:	e2833004 	add	r3, r3, #4	; 0x4
  5d7f18:	1afffff8 	bne	5d7f00 <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0x114>
  5d7f1c:	e2883004 	add	r3, r8, #4	; 0x4
  5d7f20:	e0633000 	rsb	r3, r3, r0
  5d7f24:	e3c33003 	bic	r3, r3, #3	; 0x3
  5d7f28:	e2833004 	add	r3, r3, #4	; 0x4
  5d7f2c:	e0866003 	add	r6, r6, r3
  5d7f30:	e5940194 	ldr	r0, [r4, #404]
  5d7f34:	e3500000 	cmp	r0, #0	; 0x0
  5d7f38:	0a000001 	beq	5d7f44 <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0x158>
  5d7f3c:	e3a01000 	mov	r1, #0	; 0x0
  5d7f40:	ebf6d10e 	bl	38c380 <_Z10CustomFreePvi>
  5d7f44:	e0857007 	add	r7, r5, r7
  5d7f48:	e5846198 	str	r6, [r4, #408]
  5d7f4c:	e584719c 	str	r7, [r4, #412]
  5d7f50:	e5845194 	str	r5, [r4, #404]
  5d7f54:	eaffffb0 	b	5d7e1c <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0x30>
  5d7f58:	e3e05103 	mvn	r5, #-1073741824	; 0xc0000000
  5d7f5c:	e1570005 	cmp	r7, r5
  5d7f60:	31a05007 	movcc	r5, r7
  5d7f64:	e1a07105 	lsl	r7, r5, #2
  5d7f68:	eaffffc4 	b	5d7e80 <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0x94>
  5d7f6c:	e1a00007 	mov	r0, r7
  5d7f70:	e58d1004 	str	r1, [sp, #4]
  5d7f74:	ebf6d0fb 	bl	38c368 <_Z11CustomAllocj>
  5d7f78:	e59d1004 	ldr	r1, [sp, #4]
  5d7f7c:	e1a05000 	mov	r5, r0
  5d7f80:	eaffffc3 	b	5d7e94 <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0xa8>
  5d7f84:	e59f0004 	ldr	r0, [pc, #4]	; 5d7f90 <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE+0x1a4>
  5d7f88:	e08f0000 	add	r0, pc, r0
  5d7f8c:	eb198567 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5d7f90:	00751f14 	.word	0x00751f14
