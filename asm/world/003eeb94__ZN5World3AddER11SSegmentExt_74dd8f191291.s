/* _ZN5World3AddER11SSegmentExt
 * World::Add(SSegmentExt&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12253
 * Address: 0x003eeb94  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 12253
 * Status: analysis listing
 */

003eeb94 <_ZN5World3AddER11SSegmentExt>:
  3eeb94:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3eeb98:	e2805030 	add	r5, r0, #48	; 0x30
  3eeb9c:	e24dd044 	sub	sp, sp, #68	; 0x44
  3eeba0:	e1a04000 	mov	r4, r0
  3eeba4:	e1a00005 	mov	r0, r5
  3eeba8:	e1a0b001 	mov	fp, r1
  3eebac:	eb1431a4 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3eebb0:	e2841068 	add	r1, r4, #104	; 0x68
  3eebb4:	e2840078 	add	r0, r4, #120	; 0x78
  3eebb8:	eb006c89 	bl	409de4 <_ZStmiIP11SSegmentExtRS1_PS1_ENSt15_Deque_iteratorIT_T0_T1_E15difference_typeERKS8_SB_>
  3eebbc:	e59430a0 	ldr	r3, [r4, #160]
  3eebc0:	e5947094 	ldr	r7, [r4, #148]
  3eebc4:	e28d2008 	add	r2, sp, #8	; 0x8
  3eebc8:	e5946098 	ldr	r6, [r4, #152]
  3eebcc:	e28d0028 	add	r0, sp, #40	; 0x28
  3eebd0:	e594e09c 	ldr	lr, [r4, #156]
  3eebd4:	e28d1018 	add	r1, sp, #24	; 0x18
  3eebd8:	e58d3004 	str	r3, [sp, #4]
  3eebdc:	e28d303c 	add	r3, sp, #60	; 0x3c
  3eebe0:	e594c090 	ldr	ip, [r4, #144]
  3eebe4:	e59480a4 	ldr	r8, [r4, #164]
  3eebe8:	e594a0a8 	ldr	sl, [r4, #168]
  3eebec:	e59490ac 	ldr	r9, [r4, #172]
  3eebf0:	e58dc018 	str	ip, [sp, #24]
  3eebf4:	e59dc004 	ldr	ip, [sp, #4]
  3eebf8:	e58d701c 	str	r7, [sp, #28]
  3eebfc:	e58d6020 	str	r6, [sp, #32]
  3eec00:	e58de024 	str	lr, [sp, #36]
  3eec04:	e58dc008 	str	ip, [sp, #8]
  3eec08:	e58d800c 	str	r8, [sp, #12]
  3eec0c:	e58da010 	str	sl, [sp, #16]
  3eec10:	e58d9014 	str	r9, [sp, #20]
  3eec14:	e58db03c 	str	fp, [sp, #60]
  3eec18:	eb0056a6 	bl	4046b8 <_ZSt4findISt15_Deque_iteratorIP11SSegmentExtRS2_PS2_ES2_ET_S6_S6_RKT0_>
  3eec1c:	e59420a0 	ldr	r2, [r4, #160]
  3eec20:	e59d3028 	ldr	r3, [sp, #40]
  3eec24:	e1520003 	cmp	r2, r3
  3eec28:	0a000003 	beq	3eec3c <_ZN5World3AddER11SSegmentExt+0xa8>
  3eec2c:	e1a00005 	mov	r0, r5
  3eec30:	eb14318b 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3eec34:	e28dd044 	add	sp, sp, #68	; 0x44
  3eec38:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3eec3c:	e28d1040 	add	r1, sp, #64	; 0x40
  3eec40:	e2840060 	add	r0, r4, #96	; 0x60
  3eec44:	e521b008 	str	fp, [r1, #-8]!
  3eec48:	eb0057a1 	bl	404ad4 <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EE9push_backERKS1_>
  3eec4c:	e1a00005 	mov	r0, r5
  3eec50:	eb143183 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3eec54:	eafffff6 	b	3eec34 <_ZN5World3AddER11SSegmentExt+0xa0>
