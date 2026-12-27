/* _ZN12TrainManager13registerTrainEP9EngineCar
 * TrainManager::registerTrain(EngineCar*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23875
 * Address: 0x004ffdc0  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23875
 * Status: analysis listing
 */

004ffdc0 <_ZN12TrainManager13registerTrainEP9EngineCar>:
  4ffdc0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4ffdc4:	e5908010 	ldr	r8, [r0, #16]
  4ffdc8:	e5906014 	ldr	r6, [r0, #20]
  4ffdcc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4ffdd0:	e1a04000 	mov	r4, r0
  4ffdd4:	e1580006 	cmp	r8, r6
  4ffdd8:	0a00000a 	beq	4ffe08 <_ZN12TrainManager13registerTrainEP9EngineCar+0x48>
  4ffddc:	e3580000 	cmp	r8, #0	; 0x0
  4ffde0:	15881000 	strne	r1, [r8]
  4ffde4:	15908010 	ldrne	r8, [r0, #16]
  4ffde8:	e2888004 	add	r8, r8, #4	; 0x4
  4ffdec:	e5808010 	str	r8, [r0, #16]
  4ffdf0:	e5943028 	ldr	r3, [r4, #40]
  4ffdf4:	e3730001 	cmn	r3, #1	; 0x1
  4ffdf8:	03a03000 	moveq	r3, #0	; 0x0
  4ffdfc:	05843028 	streq	r3, [r4, #40]
  4ffe00:	e28dd00c 	add	sp, sp, #12	; 0xc
  4ffe04:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4ffe08:	e280500c 	add	r5, r0, #12	; 0xc
  4ffe0c:	e58d1004 	str	r1, [sp, #4]
  4ffe10:	e1a00005 	mov	r0, r5
  4ffe14:	eb005432 	bl	514ee4 <_ZNKSt6vectorIP9EngineCar13GameAllocatorIS1_EE4sizeEv>
  4ffe18:	e59d1004 	ldr	r1, [sp, #4]
  4ffe1c:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  4ffe20:	0a000050 	beq	4fff68 <_ZN12TrainManager13registerTrainEP9EngineCar+0x1a8>
  4ffe24:	e1a00005 	mov	r0, r5
  4ffe28:	e58d1004 	str	r1, [sp, #4]
  4ffe2c:	eb00542c 	bl	514ee4 <_ZNKSt6vectorIP9EngineCar13GameAllocatorIS1_EE4sizeEv>
  4ffe30:	e1a07000 	mov	r7, r0
  4ffe34:	e1a00005 	mov	r0, r5
  4ffe38:	eb005429 	bl	514ee4 <_ZNKSt6vectorIP9EngineCar13GameAllocatorIS1_EE4sizeEv>
  4ffe3c:	e3500001 	cmp	r0, #1	; 0x1
  4ffe40:	20877000 	addcs	r7, r7, r0
  4ffe44:	32877001 	addcc	r7, r7, #1	; 0x1
  4ffe48:	e1a00005 	mov	r0, r5
  4ffe4c:	eb005424 	bl	514ee4 <_ZNKSt6vectorIP9EngineCar13GameAllocatorIS1_EE4sizeEv>
  4ffe50:	e59d1004 	ldr	r1, [sp, #4]
  4ffe54:	e1570000 	cmp	r7, r0
  4ffe58:	33e07003 	mvncc	r7, #3	; 0x3
  4ffe5c:	33e05103 	mvncc	r5, #-1073741824	; 0xc0000000
  4ffe60:	2a000035 	bcs	4fff3c <_ZN12TrainManager13registerTrainEP9EngineCar+0x17c>
  4ffe64:	e594a00c 	ldr	sl, [r4, #12]
  4ffe68:	e3550000 	cmp	r5, #0	; 0x0
  4ffe6c:	e06aa008 	rsb	sl, sl, r8
  4ffe70:	e1a0a14a 	asr	sl, sl, #2
  4ffe74:	1a000035 	bne	4fff50 <_ZN12TrainManager13registerTrainEP9EngineCar+0x190>
  4ffe78:	e085310a 	add	r3, r5, sl, lsl #2
  4ffe7c:	e3530000 	cmp	r3, #0	; 0x0
  4ffe80:	1785110a 	strne	r1, [r5, sl, lsl #2]
  4ffe84:	e594100c 	ldr	r1, [r4, #12]
  4ffe88:	e1580001 	cmp	r8, r1
  4ffe8c:	01a03005 	moveq	r3, r5
  4ffe90:	0a00000d 	beq	4ffecc <_ZN12TrainManager13registerTrainEP9EngineCar+0x10c>
  4ffe94:	e2810004 	add	r0, r1, #4	; 0x4
  4ffe98:	e3a03000 	mov	r3, #0	; 0x0
  4ffe9c:	e0600006 	rsb	r0, r0, r6
  4ffea0:	e3c00003 	bic	r0, r0, #3	; 0x3
  4ffea4:	e2800004 	add	r0, r0, #4	; 0x4
  4ffea8:	e0852003 	add	r2, r5, r3
  4ffeac:	e3520000 	cmp	r2, #0	; 0x0
  4ffeb0:	17912003 	ldrne	r2, [r1, r3]
  4ffeb4:	17852003 	strne	r2, [r5, r3]
  4ffeb8:	e2833004 	add	r3, r3, #4	; 0x4
  4ffebc:	e1530000 	cmp	r3, r0
  4ffec0:	1afffff8 	bne	4ffea8 <_ZN12TrainManager13registerTrainEP9EngineCar+0xe8>
  4ffec4:	e0818003 	add	r8, r1, r3
  4ffec8:	e0853003 	add	r3, r5, r3
  4ffecc:	e5940010 	ldr	r0, [r4, #16]
  4ffed0:	e2836004 	add	r6, r3, #4	; 0x4
  4ffed4:	e1580000 	cmp	r8, r0
  4ffed8:	0a00000d 	beq	4fff14 <_ZN12TrainManager13registerTrainEP9EngineCar+0x154>
  4ffedc:	e1a02008 	mov	r2, r8
  4ffee0:	e1a03006 	mov	r3, r6
  4ffee4:	e3530000 	cmp	r3, #0	; 0x0
  4ffee8:	15921000 	ldrne	r1, [r2]
  4ffeec:	e2822004 	add	r2, r2, #4	; 0x4
  4ffef0:	15831000 	strne	r1, [r3]
  4ffef4:	e1500002 	cmp	r0, r2
  4ffef8:	e2833004 	add	r3, r3, #4	; 0x4
  4ffefc:	1afffff8 	bne	4ffee4 <_ZN12TrainManager13registerTrainEP9EngineCar+0x124>
  4fff00:	e2883004 	add	r3, r8, #4	; 0x4
  4fff04:	e0633000 	rsb	r3, r3, r0
  4fff08:	e3c33003 	bic	r3, r3, #3	; 0x3
  4fff0c:	e2833004 	add	r3, r3, #4	; 0x4
  4fff10:	e0866003 	add	r6, r6, r3
  4fff14:	e594000c 	ldr	r0, [r4, #12]
  4fff18:	e3500000 	cmp	r0, #0	; 0x0
  4fff1c:	0a000001 	beq	4fff28 <_ZN12TrainManager13registerTrainEP9EngineCar+0x168>
  4fff20:	e3a01000 	mov	r1, #0	; 0x0
  4fff24:	ebfa3115 	bl	38c380 <_Z10CustomFreePvi>
  4fff28:	e0857007 	add	r7, r5, r7
  4fff2c:	e5846010 	str	r6, [r4, #16]
  4fff30:	e5847014 	str	r7, [r4, #20]
  4fff34:	e584500c 	str	r5, [r4, #12]
  4fff38:	eaffffac 	b	4ffdf0 <_ZN12TrainManager13registerTrainEP9EngineCar+0x30>
  4fff3c:	e3e05103 	mvn	r5, #-1073741824	; 0xc0000000
  4fff40:	e1570005 	cmp	r7, r5
  4fff44:	31a05007 	movcc	r5, r7
  4fff48:	e1a07105 	lsl	r7, r5, #2
  4fff4c:	eaffffc4 	b	4ffe64 <_ZN12TrainManager13registerTrainEP9EngineCar+0xa4>
  4fff50:	e1a00007 	mov	r0, r7
  4fff54:	e58d1004 	str	r1, [sp, #4]
  4fff58:	ebfa3102 	bl	38c368 <_Z11CustomAllocj>
  4fff5c:	e59d1004 	ldr	r1, [sp, #4]
  4fff60:	e1a05000 	mov	r5, r0
  4fff64:	eaffffc3 	b	4ffe78 <_ZN12TrainManager13registerTrainEP9EngineCar+0xb8>
  4fff68:	e59f0004 	ldr	r0, [pc, #4]	; 4fff74 <_ZN12TrainManager13registerTrainEP9EngineCar+0x1b4>
  4fff6c:	e08f0000 	add	r0, pc, r0
  4fff70:	eb1ce56e 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4fff74:	00829f30 	.word	0x00829f30
