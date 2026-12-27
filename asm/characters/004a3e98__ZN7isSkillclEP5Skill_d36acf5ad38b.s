/* _ZN7isSkillclEP5Skill
 * isSkill::operator()(Skill*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12238
 * Address: 0x004a3e98  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:isSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12238
 * Status: analysis listing
 */

004a3e98 <_ZN7isSkillclEP5Skill>:
  4a3e98:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4a3e9c:	e5917020 	ldr	r7, [r1, #32]
  4a3ea0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4a3ea4:	e1a05000 	mov	r5, r0
  4a3ea8:	e247700c 	sub	r7, r7, #12	; 0xc
  4a3eac:	e5973008 	ldr	r3, [r7, #8]
  4a3eb0:	e3530000 	cmp	r3, #0	; 0x0
  4a3eb4:	ba000018 	blt	4a3f1c <_ZN7isSkillclEP5Skill+0x84>
  4a3eb8:	e59f30b0 	ldr	r3, [pc, #176]	; 4a3f70 <_ZN7isSkillclEP5Skill+0xd8>
  4a3ebc:	e79f4003 	ldr	r4, [pc, r3]
  4a3ec0:	e1570004 	cmp	r7, r4
  4a3ec4:	1a00001c 	bne	4a3f3c <_ZN7isSkillclEP5Skill+0xa4>
  4a3ec8:	e287700c 	add	r7, r7, #12	; 0xc
  4a3ecc:	e5953000 	ldr	r3, [r5]
  4a3ed0:	e1a00007 	mov	r0, r7
  4a3ed4:	e517600c 	ldr	r6, [r7, #-12]
  4a3ed8:	e247700c 	sub	r7, r7, #12	; 0xc
  4a3edc:	e5933000 	ldr	r3, [r3]
  4a3ee0:	e1a01003 	mov	r1, r3
  4a3ee4:	e513500c 	ldr	r5, [r3, #-12]
  4a3ee8:	e1550006 	cmp	r5, r6
  4a3eec:	31a02005 	movcc	r2, r5
  4a3ef0:	21a02006 	movcs	r2, r6
  4a3ef4:	ebfb3386 	bl	370d14 <memcmp@plt>
  4a3ef8:	e3500000 	cmp	r0, #0	; 0x0
  4a3efc:	00650006 	rsbeq	r0, r5, r6
  4a3f00:	e2705001 	rsbs	r5, r0, #1	; 0x1
  4a3f04:	33a05000 	movcc	r5, #0	; 0x0
  4a3f08:	e1570004 	cmp	r7, r4
  4a3f0c:	1a00000e 	bne	4a3f4c <_ZN7isSkillclEP5Skill+0xb4>
  4a3f10:	e1a00005 	mov	r0, r5
  4a3f14:	e28dd00c 	add	sp, sp, #12	; 0xc
  4a3f18:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4a3f1c:	e1a00007 	mov	r0, r7
  4a3f20:	e28d1004 	add	r1, sp, #4	; 0x4
  4a3f24:	e3a02000 	mov	r2, #0	; 0x0
  4a3f28:	ebfd99a4 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4a3f2c:	e59f3040 	ldr	r3, [pc, #64]	; 4a3f74 <_ZN7isSkillclEP5Skill+0xdc>
  4a3f30:	e79f4003 	ldr	r4, [pc, r3]
  4a3f34:	e1a07000 	mov	r7, r0
  4a3f38:	eaffffe3 	b	4a3ecc <_ZN7isSkillclEP5Skill+0x34>
  4a3f3c:	e2870008 	add	r0, r7, #8	; 0x8
  4a3f40:	e3a01001 	mov	r1, #1	; 0x1
  4a3f44:	eb1f802e 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4a3f48:	eaffffde 	b	4a3ec8 <_ZN7isSkillclEP5Skill+0x30>
  4a3f4c:	e2870008 	add	r0, r7, #8	; 0x8
  4a3f50:	e3e01000 	mvn	r1, #0	; 0x0
  4a3f54:	eb1f7fe1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4a3f58:	e3500000 	cmp	r0, #0	; 0x0
  4a3f5c:	caffffeb 	bgt	4a3f10 <_ZN7isSkillclEP5Skill+0x78>
  4a3f60:	e1a00007 	mov	r0, r7
  4a3f64:	e3a01000 	mov	r1, #0	; 0x0
  4a3f68:	ebfba104 	bl	38c380 <_Z10CustomFreePvi>
  4a3f6c:	eaffffe7 	b	4a3f10 <_ZN7isSkillclEP5Skill+0x78>
  4a3f70:	009e57a0 	.word	0x009e57a0
  4a3f74:	009e572c 	.word	0x009e572c
