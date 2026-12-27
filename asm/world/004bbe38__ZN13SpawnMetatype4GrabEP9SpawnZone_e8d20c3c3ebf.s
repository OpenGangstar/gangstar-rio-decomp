/* _ZN13SpawnMetatype4GrabEP9SpawnZone
 * SpawnMetatype::Grab(SpawnZone*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22460
 * Address: 0x004bbe38  Size: 0x35c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMetatype
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22460
 * Status: analysis listing
 */

004bbe38 <_ZN13SpawnMetatype4GrabEP9SpawnZone>:
  4bbe38:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4bbe3c:	e59f2344 	ldr	r2, [pc, #836]	; 4bc188 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x350>
  4bbe40:	e24dd094 	sub	sp, sp, #148	; 0x94
  4bbe44:	e1a07000 	mov	r7, r0
  4bbe48:	e08f2002 	add	r2, pc, r2
  4bbe4c:	e58d200c 	str	r2, [sp, #12]
  4bbe50:	e59f2334 	ldr	r2, [pc, #820]	; 4bc18c <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x354>
  4bbe54:	e59d900c 	ldr	r9, [sp, #12]
  4bbe58:	e58d1010 	str	r1, [sp, #16]
  4bbe5c:	e5903000 	ldr	r3, [r0]
  4bbe60:	e7992002 	ldr	r2, [r9, r2]
  4bbe64:	e1a01303 	lsl	r1, r3, #6
  4bbe68:	e5922010 	ldr	r2, [r2, #16]
  4bbe6c:	e0413183 	sub	r3, r1, r3, lsl #3
  4bbe70:	e0823003 	add	r3, r2, r3
  4bbe74:	e5d33020 	ldrb	r3, [r3, #32]
  4bbe78:	e3530000 	cmp	r3, #0	; 0x0
  4bbe7c:	0a00009c 	beq	4bc0f4 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x2bc>
  4bbe80:	e590802c 	ldr	r8, [r0, #44]
  4bbe84:	e3580000 	cmp	r8, #0	; 0x0
  4bbe88:	e2883001 	add	r3, r8, #1	; 0x1
  4bbe8c:	e580302c 	str	r3, [r0, #44]
  4bbe90:	1a000097 	bne	4bc0f4 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x2bc>
  4bbe94:	e59fa2f4 	ldr	sl, [pc, #756]	; 4bc190 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x358>
  4bbe98:	e28dc034 	add	ip, sp, #52	; 0x34
  4bbe9c:	e28de064 	add	lr, sp, #100	; 0x64
  4bbea0:	e28d1074 	add	r1, sp, #116	; 0x74
  4bbea4:	e28d2084 	add	r2, sp, #132	; 0x84
  4bbea8:	e799400a 	ldr	r4, [r9, sl]
  4bbeac:	e28d9044 	add	r9, sp, #68	; 0x44
  4bbeb0:	e58da024 	str	sl, [sp, #36]
  4bbeb4:	e28da054 	add	sl, sp, #84	; 0x54
  4bbeb8:	e5903004 	ldr	r3, [r0, #4]
  4bbebc:	e58dc000 	str	ip, [sp]
  4bbec0:	e3530001 	cmp	r3, #1	; 0x1
  4bbec4:	b3a03001 	movlt	r3, #1	; 0x1
  4bbec8:	e58de01c 	str	lr, [sp, #28]
  4bbecc:	e58d3014 	str	r3, [sp, #20]
  4bbed0:	e2843018 	add	r3, r4, #24	; 0x18
  4bbed4:	e58d1020 	str	r1, [sp, #32]
  4bbed8:	e58d2018 	str	r2, [sp, #24]
  4bbedc:	e58d3004 	str	r3, [sp, #4]
  4bbee0:	e58d9028 	str	r9, [sp, #40]
  4bbee4:	e58da02c 	str	sl, [sp, #44]
  4bbee8:	ea000034 	b	4bbfc0 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x188>
  4bbeec:	e1560003 	cmp	r6, r3
  4bbef0:	0a000081 	beq	4bc0fc <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x2c4>
  4bbef4:	e59d0000 	ldr	r0, [sp]
  4bbef8:	e3a01001 	mov	r1, #1	; 0x1
  4bbefc:	eb018927 	bl	51e3a0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x34e4>
  4bbf00:	e594c01c 	ldr	ip, [r4, #28]
  4bbf04:	e5945020 	ldr	r5, [r4, #32]
  4bbf08:	e1a03004 	mov	r3, r4
  4bbf0c:	e5946024 	ldr	r6, [r4, #36]
  4bbf10:	e58dc068 	str	ip, [sp, #104]
  4bbf14:	e59dc034 	ldr	ip, [sp, #52]
  4bbf18:	e594e018 	ldr	lr, [r4, #24]
  4bbf1c:	e59d001c 	ldr	r0, [sp, #28]
  4bbf20:	e58dc074 	str	ip, [sp, #116]
  4bbf24:	e59dc038 	ldr	ip, [sp, #56]
  4bbf28:	e59d1020 	ldr	r1, [sp, #32]
  4bbf2c:	e59d2018 	ldr	r2, [sp, #24]
  4bbf30:	e58dc078 	str	ip, [sp, #120]
  4bbf34:	e59dc03c 	ldr	ip, [sp, #60]
  4bbf38:	e58d506c 	str	r5, [sp, #108]
  4bbf3c:	e58d6070 	str	r6, [sp, #112]
  4bbf40:	e58dc07c 	str	ip, [sp, #124]
  4bbf44:	e59dc040 	ldr	ip, [sp, #64]
  4bbf48:	e58de064 	str	lr, [sp, #100]
  4bbf4c:	e58dc080 	str	ip, [sp, #128]
  4bbf50:	eb017871 	bl	51a11c <_ZSt22__uninitialized_fill_aISt15_Deque_iteratorI12DelayedSpawnRS1_PS1_ES1_13GameAllocatorIS1_EEvT_S7_RKT0_RT1_>
  4bbf54:	e59dc000 	ldr	ip, [sp]
  4bbf58:	e59d9004 	ldr	r9, [sp, #4]
  4bbf5c:	e89c000f 	ldm	ip, {r0, r1, r2, r3}
  4bbf60:	e889000f 	stm	r9, {r0, r1, r2, r3}
  4bbf64:	e2845018 	add	r5, r4, #24	; 0x18
  4bbf68:	e8950460 	ldm	r5, {r5, r6, sl}
  4bbf6c:	e1a0c00a 	mov	ip, sl
  4bbf70:	e5949024 	ldr	r9, [r4, #36]
  4bbf74:	e58da008 	str	sl, [sp, #8]
  4bbf78:	e1550006 	cmp	r5, r6
  4bbf7c:	e58dc03c 	str	ip, [sp, #60]
  4bbf80:	e58d5034 	str	r5, [sp, #52]
  4bbf84:	e58d6038 	str	r6, [sp, #56]
  4bbf88:	e58d9040 	str	r9, [sp, #64]
  4bbf8c:	0a000053 	beq	4bc0e0 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x2a8>
  4bbf90:	e59d2010 	ldr	r2, [sp, #16]
  4bbf94:	e245300c 	sub	r3, r5, #12	; 0xc
  4bbf98:	e59d1014 	ldr	r1, [sp, #20]
  4bbf9c:	e2888001 	add	r8, r8, #1	; 0x1
  4bbfa0:	e58d3034 	str	r3, [sp, #52]
  4bbfa4:	e505200c 	str	r2, [r5, #-12]
  4bbfa8:	e1580001 	cmp	r8, r1
  4bbfac:	e5972000 	ldr	r2, [r7]
  4bbfb0:	e3a01001 	mov	r1, #1	; 0x1
  4bbfb4:	e5c31008 	strb	r1, [r3, #8]
  4bbfb8:	e5832004 	str	r2, [r3, #4]
  4bbfbc:	aa00004c 	bge	4bc0f4 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x2bc>
  4bbfc0:	e5946018 	ldr	r6, [r4, #24]
  4bbfc4:	e3a0e000 	mov	lr, #0	; 0x0
  4bbfc8:	e594c010 	ldr	ip, [r4, #16]
  4bbfcc:	e3a09000 	mov	r9, #0	; 0x0
  4bbfd0:	e5943008 	ldr	r3, [r4, #8]
  4bbfd4:	e594101c 	ldr	r1, [r4, #28]
  4bbfd8:	e063000c 	rsb	r0, r3, ip
  4bbfdc:	e5cde08c 	strb	lr, [sp, #140]
  4bbfe0:	e0611006 	rsb	r1, r1, r6
  4bbfe4:	e5942014 	ldr	r2, [r4, #20]
  4bbfe8:	e1a00140 	asr	r0, r0, #2
  4bbfec:	e594a024 	ldr	sl, [r4, #36]
  4bbff0:	e1a01141 	asr	r1, r1, #2
  4bbff4:	e58d9088 	str	r9, [sp, #136]
  4bbff8:	e0805100 	add	r5, r0, r0, lsl #2
  4bbffc:	e062a00a 	rsb	sl, r2, sl
  4bc000:	e081e101 	add	lr, r1, r1, lsl #2
  4bc004:	e58d9084 	str	r9, [sp, #132]
  4bc008:	e0855205 	add	r5, r5, r5, lsl #4
  4bc00c:	e1a0a14a 	asr	sl, sl, #2
  4bc010:	e08ee20e 	add	lr, lr, lr, lsl #4
  4bc014:	e24aa001 	sub	sl, sl, #1	; 0x1
  4bc018:	e0855405 	add	r5, r5, r5, lsl #8
  4bc01c:	e08ee40e 	add	lr, lr, lr, lsl #8
  4bc020:	e0855805 	add	r5, r5, r5, lsl #16
  4bc024:	e08ee80e 	add	lr, lr, lr, lsl #16
  4bc028:	e0805085 	add	r5, r0, r5, lsl #1
  4bc02c:	e081e08e 	add	lr, r1, lr, lsl #1
  4bc030:	e3a0102a 	mov	r1, #42	; 0x2a
  4bc034:	e085e00e 	add	lr, r5, lr
  4bc038:	e02eea91 	mla	lr, r1, sl, lr
  4bc03c:	e29e1001 	adds	r1, lr, #1	; 0x1
  4bc040:	3affffa9 	bcc	4bbeec <_ZN13SpawnMetatype4GrabEP9SpawnZone+0xb4>
  4bc044:	e594e00c 	ldr	lr, [r4, #12]
  4bc048:	e59d0000 	ldr	r0, [sp]
  4bc04c:	e58d3034 	str	r3, [sp, #52]
  4bc050:	e58dc03c 	str	ip, [sp, #60]
  4bc054:	e58de038 	str	lr, [sp, #56]
  4bc058:	e58d2040 	str	r2, [sp, #64]
  4bc05c:	eb017297 	bl	518ac0 <_ZNSt15_Deque_iteratorI12DelayedSpawnRS0_PS0_EpLEi>
  4bc060:	e5943024 	ldr	r3, [r4, #36]
  4bc064:	e590900c 	ldr	r9, [r0, #12]
  4bc068:	e8900060 	ldm	r0, {r5, r6}
  4bc06c:	e1530009 	cmp	r3, r9
  4bc070:	e5900008 	ldr	r0, [r0, #8]
  4bc074:	e58d0008 	str	r0, [sp, #8]
  4bc078:	9a00000a 	bls	4bc0a8 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x270>
  4bc07c:	e2433001 	sub	r3, r3, #1	; 0x1
  4bc080:	e289b004 	add	fp, r9, #4	; 0x4
  4bc084:	e0693003 	rsb	r3, r9, r3
  4bc088:	e1a0a009 	mov	sl, r9
  4bc08c:	e3c33003 	bic	r3, r3, #3	; 0x3
  4bc090:	e08bb003 	add	fp, fp, r3
  4bc094:	e5ba0004 	ldr	r0, [sl, #4]!
  4bc098:	e3a01000 	mov	r1, #0	; 0x0
  4bc09c:	ebfb40b7 	bl	38c380 <_Z10CustomFreePvi>
  4bc0a0:	e15a000b 	cmp	sl, fp
  4bc0a4:	1afffffa 	bne	4bc094 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x25c>
  4bc0a8:	e59da00c 	ldr	sl, [sp, #12]
  4bc0ac:	e1550006 	cmp	r5, r6
  4bc0b0:	e59d2024 	ldr	r2, [sp, #36]
  4bc0b4:	e59dc008 	ldr	ip, [sp, #8]
  4bc0b8:	e58d5034 	str	r5, [sp, #52]
  4bc0bc:	e79a3002 	ldr	r3, [sl, r2]
  4bc0c0:	e58dc03c 	str	ip, [sp, #60]
  4bc0c4:	e58d6038 	str	r6, [sp, #56]
  4bc0c8:	e5835018 	str	r5, [r3, #24]
  4bc0cc:	e5839024 	str	r9, [r3, #36]
  4bc0d0:	e583c020 	str	ip, [r3, #32]
  4bc0d4:	e583601c 	str	r6, [r3, #28]
  4bc0d8:	e58d9040 	str	r9, [sp, #64]
  4bc0dc:	1affffab 	bne	4bbf90 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x158>
  4bc0e0:	e2491004 	sub	r1, r9, #4	; 0x4
  4bc0e4:	e59d0000 	ldr	r0, [sp]
  4bc0e8:	eb0172a1 	bl	518b74 <_ZNSt15_Deque_iteratorI12DelayedSpawnRS0_PS0_E11_M_set_nodeEPS2_>
  4bc0ec:	e59d503c 	ldr	r5, [sp, #60]
  4bc0f0:	eaffffa6 	b	4bbf90 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x158>
  4bc0f4:	e28dd094 	add	sp, sp, #148	; 0x94
  4bc0f8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4bc0fc:	e59d0000 	ldr	r0, [sp]
  4bc100:	e3a01001 	mov	r1, #1	; 0x1
  4bc104:	eb018847 	bl	51e228 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x336c>
  4bc108:	e59dc034 	ldr	ip, [sp, #52]
  4bc10c:	e594500c 	ldr	r5, [r4, #12]
  4bc110:	e1a03004 	mov	r3, r4
  4bc114:	e5946010 	ldr	r6, [r4, #16]
  4bc118:	e58dc044 	str	ip, [sp, #68]
  4bc11c:	e59dc038 	ldr	ip, [sp, #56]
  4bc120:	e594a014 	ldr	sl, [r4, #20]
  4bc124:	e594e008 	ldr	lr, [r4, #8]
  4bc128:	e58dc048 	str	ip, [sp, #72]
  4bc12c:	e59dc03c 	ldr	ip, [sp, #60]
  4bc130:	e59d0028 	ldr	r0, [sp, #40]
  4bc134:	e59d102c 	ldr	r1, [sp, #44]
  4bc138:	e58dc04c 	str	ip, [sp, #76]
  4bc13c:	e59dc040 	ldr	ip, [sp, #64]
  4bc140:	e59d2018 	ldr	r2, [sp, #24]
  4bc144:	e58d5058 	str	r5, [sp, #88]
  4bc148:	e58dc050 	str	ip, [sp, #80]
  4bc14c:	e58d605c 	str	r6, [sp, #92]
  4bc150:	e58da060 	str	sl, [sp, #96]
  4bc154:	e58de054 	str	lr, [sp, #84]
  4bc158:	eb0177ef 	bl	51a11c <_ZSt22__uninitialized_fill_aISt15_Deque_iteratorI12DelayedSpawnRS1_PS1_ES1_13GameAllocatorIS1_EEvT_S7_RKT0_RT1_>
  4bc15c:	e59d9000 	ldr	r9, [sp]
  4bc160:	e284c008 	add	ip, r4, #8	; 0x8
  4bc164:	e594a020 	ldr	sl, [r4, #32]
  4bc168:	e5945018 	ldr	r5, [r4, #24]
  4bc16c:	e899000f 	ldm	r9, {r0, r1, r2, r3}
  4bc170:	e594601c 	ldr	r6, [r4, #28]
  4bc174:	e58da008 	str	sl, [sp, #8]
  4bc178:	e5949024 	ldr	r9, [r4, #36]
  4bc17c:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  4bc180:	e1a0c00a 	mov	ip, sl
  4bc184:	eaffff7b 	b	4bbf78 <_ZN13SpawnMetatype4GrabEP9SpawnZone+0x140>
  4bc188:	009c965c 	.word	0x009c965c
  4bc18c:	00003600 	.word	0x00003600
  4bc190:	0000480c 	.word	0x0000480c
