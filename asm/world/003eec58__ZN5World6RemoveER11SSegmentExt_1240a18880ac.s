/* _ZN5World6RemoveER11SSegmentExt
 * World::Remove(SSegmentExt&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25854
 * Address: 0x003eec58  Size: 0x2d0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 25854
 * Status: analysis listing
 */

003eec58 <_ZN5World6RemoveER11SSegmentExt>:
  3eec58:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3eec5c:	e1a04000 	mov	r4, r0
  3eec60:	e2807030 	add	r7, r0, #48	; 0x30
  3eec64:	e24dd09c 	sub	sp, sp, #156	; 0x9c
  3eec68:	e1a00007 	mov	r0, r7
  3eec6c:	e1a06001 	mov	r6, r1
  3eec70:	eb143173 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3eec74:	e5942074 	ldr	r2, [r4, #116]
  3eec78:	e594506c 	ldr	r5, [r4, #108]
  3eec7c:	e28d3094 	add	r3, sp, #148	; 0x94
  3eec80:	e594e070 	ldr	lr, [r4, #112]
  3eec84:	e28d007c 	add	r0, sp, #124	; 0x7c
  3eec88:	e58d2004 	str	r2, [sp, #4]
  3eec8c:	e28d106c 	add	r1, sp, #108	; 0x6c
  3eec90:	e594c068 	ldr	ip, [r4, #104]
  3eec94:	e28d205c 	add	r2, sp, #92	; 0x5c
  3eec98:	e5949080 	ldr	r9, [r4, #128]
  3eec9c:	e5948078 	ldr	r8, [r4, #120]
  3eeca0:	e594a07c 	ldr	sl, [r4, #124]
  3eeca4:	e594b084 	ldr	fp, [r4, #132]
  3eeca8:	e58dc06c 	str	ip, [sp, #108]
  3eecac:	e59dc004 	ldr	ip, [sp, #4]
  3eecb0:	e58d9064 	str	r9, [sp, #100]
  3eecb4:	e58d5070 	str	r5, [sp, #112]
  3eecb8:	e58de074 	str	lr, [sp, #116]
  3eecbc:	e58dc078 	str	ip, [sp, #120]
  3eecc0:	e58d805c 	str	r8, [sp, #92]
  3eecc4:	e58da060 	str	sl, [sp, #96]
  3eecc8:	e58db068 	str	fp, [sp, #104]
  3eeccc:	e58d6094 	str	r6, [sp, #148]
  3eecd0:	eb005678 	bl	4046b8 <_ZSt4findISt15_Deque_iteratorIP11SSegmentExtRS2_PS2_ES2_ET_S6_S6_RKT0_>
  3eecd4:	e5943078 	ldr	r3, [r4, #120]
  3eecd8:	e59d907c 	ldr	r9, [sp, #124]
  3eecdc:	e1530009 	cmp	r3, r9
  3eece0:	0a00003a 	beq	3eedd0 <_ZN5World6RemoveER11SSegmentExt+0x178>
  3eece4:	e594207c 	ldr	r2, [r4, #124]
  3eece8:	e5940080 	ldr	r0, [r4, #128]
  3eecec:	e5941084 	ldr	r1, [r4, #132]
  3eecf0:	e1530002 	cmp	r3, r2
  3eecf4:	e58d300c 	str	r3, [sp, #12]
  3eecf8:	128da00c 	addne	sl, sp, #12	; 0xc
  3eecfc:	e58d0014 	str	r0, [sp, #20]
  3eed00:	e58d2010 	str	r2, [sp, #16]
  3eed04:	e58d1018 	str	r1, [sp, #24]
  3eed08:	0a000065 	beq	3eeea4 <_ZN5World6RemoveER11SSegmentExt+0x24c>
  3eed0c:	e2432004 	sub	r2, r3, #4	; 0x4
  3eed10:	e58d200c 	str	r2, [sp, #12]
  3eed14:	e5133004 	ldr	r3, [r3, #-4]
  3eed18:	e2845078 	add	r5, r4, #120	; 0x78
  3eed1c:	e2848068 	add	r8, r4, #104	; 0x68
  3eed20:	e1a00005 	mov	r0, r5
  3eed24:	e1a01008 	mov	r1, r8
  3eed28:	e5893000 	str	r3, [r9]
  3eed2c:	eb006c2c 	bl	409de4 <_ZStmiIP11SSegmentExtRS1_PS1_ENSt15_Deque_iteratorIT_T0_T1_E15difference_typeERKS8_SB_>
  3eed30:	e1a01008 	mov	r1, r8
  3eed34:	e3a03000 	mov	r3, #0	; 0x0
  3eed38:	e58d308c 	str	r3, [sp, #140]
  3eed3c:	e2409001 	sub	r9, r0, #1	; 0x1
  3eed40:	e1a00005 	mov	r0, r5
  3eed44:	eb006c26 	bl	409de4 <_ZStmiIP11SSegmentExtRS1_PS1_ENSt15_Deque_iteratorIT_T0_T1_E15difference_typeERKS8_SB_>
  3eed48:	e1590000 	cmp	r9, r0
  3eed4c:	3a000028 	bcc	3eedf4 <_ZN5World6RemoveER11SSegmentExt+0x19c>
  3eed50:	e5941078 	ldr	r1, [r4, #120]
  3eed54:	e0602009 	rsb	r2, r0, r9
  3eed58:	e5943068 	ldr	r3, [r4, #104]
  3eed5c:	e2849060 	add	r9, r4, #96	; 0x60
  3eed60:	e1510003 	cmp	r1, r3
  3eed64:	0a000054 	beq	3eeebc <_ZN5World6RemoveER11SSegmentExt+0x264>
  3eed68:	e1a0000a 	mov	r0, sl
  3eed6c:	e1a01009 	mov	r1, r9
  3eed70:	eb008785 	bl	410b8c <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EE27_M_reserve_elements_at_backEj>
  3eed74:	e594c080 	ldr	ip, [r4, #128]
  3eed78:	e594b078 	ldr	fp, [r4, #120]
  3eed7c:	e1a03009 	mov	r3, r9
  3eed80:	e594807c 	ldr	r8, [r4, #124]
  3eed84:	e28d003c 	add	r0, sp, #60	; 0x3c
  3eed88:	e594e084 	ldr	lr, [r4, #132]
  3eed8c:	e28d104c 	add	r1, sp, #76	; 0x4c
  3eed90:	e58dc044 	str	ip, [sp, #68]
  3eed94:	e28d208c 	add	r2, sp, #140	; 0x8c
  3eed98:	e59dc00c 	ldr	ip, [sp, #12]
  3eed9c:	e58db03c 	str	fp, [sp, #60]
  3eeda0:	e58d8040 	str	r8, [sp, #64]
  3eeda4:	e58dc04c 	str	ip, [sp, #76]
  3eeda8:	e59dc010 	ldr	ip, [sp, #16]
  3eedac:	e58de048 	str	lr, [sp, #72]
  3eedb0:	e58dc050 	str	ip, [sp, #80]
  3eedb4:	e59dc014 	ldr	ip, [sp, #20]
  3eedb8:	e58dc054 	str	ip, [sp, #84]
  3eedbc:	e59dc018 	ldr	ip, [sp, #24]
  3eedc0:	e58dc058 	str	ip, [sp, #88]
  3eedc4:	eb00875d 	bl	410b40 <_ZSt22__uninitialized_fill_aISt15_Deque_iteratorIP11SSegmentExtRS2_PS2_ES2_13GameAllocatorIS2_EEvT_S8_RKT0_RT1_>
  3eedc8:	e89a000f 	ldm	sl, {r0, r1, r2, r3}
  3eedcc:	e885000f 	stm	r5, {r0, r1, r2, r3}
  3eedd0:	e3043745 	movw	r3, #18245	; 0x4745
  3eedd4:	e5962028 	ldr	r2, [r6, #40]
  3eedd8:	e3453345 	movt	r3, #21317	; 0x5345
  3eeddc:	e1520003 	cmp	r2, r3
  3eede0:	0a00002a 	beq	3eee90 <_ZN5World6RemoveER11SSegmentExt+0x238>
  3eede4:	e1a00007 	mov	r0, r7
  3eede8:	eb14311d 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3eedec:	e28dd09c 	add	sp, sp, #156	; 0x9c
  3eedf0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3eedf4:	e5942070 	ldr	r2, [r4, #112]
  3eedf8:	e1a0000a 	mov	r0, sl
  3eedfc:	e5943074 	ldr	r3, [r4, #116]
  3eee00:	e1a01009 	mov	r1, r9
  3eee04:	e594e068 	ldr	lr, [r4, #104]
  3eee08:	e594c06c 	ldr	ip, [r4, #108]
  3eee0c:	e58d2014 	str	r2, [sp, #20]
  3eee10:	e58d3018 	str	r3, [sp, #24]
  3eee14:	e58de00c 	str	lr, [sp, #12]
  3eee18:	e58dc010 	str	ip, [sp, #16]
  3eee1c:	eb0082d4 	bl	40f974 <_ZNSt15_Deque_iteratorIP11SSegmentExtRS1_PS1_EpLEi>
  3eee20:	e5943084 	ldr	r3, [r4, #132]
  3eee24:	e590a00c 	ldr	sl, [r0, #12]
  3eee28:	e5902000 	ldr	r2, [r0]
  3eee2c:	e153000a 	cmp	r3, sl
  3eee30:	e58d2004 	str	r2, [sp, #4]
  3eee34:	e9900a00 	ldmib	r0, {r9, fp}
  3eee38:	9a00000a 	bls	3eee68 <_ZN5World6RemoveER11SSegmentExt+0x210>
  3eee3c:	e2433001 	sub	r3, r3, #1	; 0x1
  3eee40:	e28a8004 	add	r8, sl, #4	; 0x4
  3eee44:	e06a3003 	rsb	r3, sl, r3
  3eee48:	e1a0500a 	mov	r5, sl
  3eee4c:	e3c33003 	bic	r3, r3, #3	; 0x3
  3eee50:	e0888003 	add	r8, r8, r3
  3eee54:	e5b50004 	ldr	r0, [r5, #4]!
  3eee58:	e3a01000 	mov	r1, #0	; 0x0
  3eee5c:	ebfe7547 	bl	38c380 <_Z10CustomFreePvi>
  3eee60:	e1550008 	cmp	r5, r8
  3eee64:	1afffffa 	bne	3eee54 <_ZN5World6RemoveER11SSegmentExt+0x1fc>
  3eee68:	e584a084 	str	sl, [r4, #132]
  3eee6c:	e584b080 	str	fp, [r4, #128]
  3eee70:	e584907c 	str	r9, [r4, #124]
  3eee74:	e59d3004 	ldr	r3, [sp, #4]
  3eee78:	e5843078 	str	r3, [r4, #120]
  3eee7c:	e3043745 	movw	r3, #18245	; 0x4745
  3eee80:	e5962028 	ldr	r2, [r6, #40]
  3eee84:	e3453345 	movt	r3, #21317	; 0x5345
  3eee88:	e1520003 	cmp	r2, r3
  3eee8c:	1affffd4 	bne	3eede4 <_ZN5World6RemoveER11SSegmentExt+0x18c>
  3eee90:	e28d1098 	add	r1, sp, #152	; 0x98
  3eee94:	e2840088 	add	r0, r4, #136	; 0x88
  3eee98:	e5216008 	str	r6, [r1, #-8]!
  3eee9c:	eb00570c 	bl	404ad4 <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EE9push_backERKS1_>
  3eeea0:	eaffffcf 	b	3eede4 <_ZN5World6RemoveER11SSegmentExt+0x18c>
  3eeea4:	e28da00c 	add	sl, sp, #12	; 0xc
  3eeea8:	e2411004 	sub	r1, r1, #4	; 0x4
  3eeeac:	e1a0000a 	mov	r0, sl
  3eeeb0:	eb0081d2 	bl	40f600 <_ZNSt15_Deque_iteratorIP11SSegmentExtRS1_PS1_E11_M_set_nodeEPS3_>
  3eeeb4:	e59d3014 	ldr	r3, [sp, #20]
  3eeeb8:	eaffff93 	b	3eed0c <_ZN5World6RemoveER11SSegmentExt+0xb4>
  3eeebc:	e1a01009 	mov	r1, r9
  3eeec0:	e1a0000a 	mov	r0, sl
  3eeec4:	eb0086d3 	bl	410a18 <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EE28_M_reserve_elements_at_frontEj>
  3eeec8:	e1a03009 	mov	r3, r9
  3eeecc:	e59d900c 	ldr	r9, [sp, #12]
  3eeed0:	e28d001c 	add	r0, sp, #28	; 0x1c
  3eeed4:	e594c068 	ldr	ip, [r4, #104]
  3eeed8:	e28d102c 	add	r1, sp, #44	; 0x2c
  3eeedc:	e594e06c 	ldr	lr, [r4, #108]
  3eeee0:	e28d208c 	add	r2, sp, #140	; 0x8c
  3eeee4:	e5945070 	ldr	r5, [r4, #112]
  3eeee8:	e594b074 	ldr	fp, [r4, #116]
  3eeeec:	e58d901c 	str	r9, [sp, #28]
  3eeef0:	e59d9010 	ldr	r9, [sp, #16]
  3eeef4:	e58dc02c 	str	ip, [sp, #44]
  3eeef8:	e58de030 	str	lr, [sp, #48]
  3eeefc:	e58d9020 	str	r9, [sp, #32]
  3eef00:	e59d9014 	ldr	r9, [sp, #20]
  3eef04:	e58d5034 	str	r5, [sp, #52]
  3eef08:	e58db038 	str	fp, [sp, #56]
  3eef0c:	e58d9024 	str	r9, [sp, #36]
  3eef10:	e59d9018 	ldr	r9, [sp, #24]
  3eef14:	e58d9028 	str	r9, [sp, #40]
  3eef18:	eb008708 	bl	410b40 <_ZSt22__uninitialized_fill_aISt15_Deque_iteratorIP11SSegmentExtRS2_PS2_ES2_13GameAllocatorIS2_EEvT_S8_RKT0_RT1_>
  3eef1c:	e89a000f 	ldm	sl, {r0, r1, r2, r3}
  3eef20:	e888000f 	stm	r8, {r0, r1, r2, r3}
  3eef24:	eaffffa9 	b	3eedd0 <_ZN5World6RemoveER11SSegmentExt+0x178>
