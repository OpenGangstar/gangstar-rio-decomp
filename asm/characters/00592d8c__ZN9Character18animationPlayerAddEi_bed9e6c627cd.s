/* _ZN9Character18animationPlayerAddEi
 * Character::animationPlayerAdd(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 526
 * Address: 0x00592d8c  Size: 0x1ec
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 526
 * Status: analysis listing
 */

00592d8c <_ZN9Character18animationPlayerAddEi>:
  592d8c:	e59f31c8 	ldr	r3, [pc, #456]	; 592f5c <_ZN9Character18animationPlayerAddEi+0x1d0>
  592d90:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  592d94:	e79f6003 	ldr	r6, [pc, r3]
  592d98:	e1a04000 	mov	r4, r0
  592d9c:	e1a05001 	mov	r5, r1
  592da0:	e5960000 	ldr	r0, [r6]
  592da4:	e3500000 	cmp	r0, #0	; 0x0
  592da8:	0a000059 	beq	592f14 <_ZN9Character18animationPlayerAddEi+0x188>
  592dac:	e2841070 	add	r1, r4, #112	; 0x70
  592db0:	e1a02005 	mov	r2, r5
  592db4:	eb015026 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  592db8:	e3500000 	cmp	r0, #0	; 0x0
  592dbc:	ba00000f 	blt	592e00 <_ZN9Character18animationPlayerAddEi+0x74>
  592dc0:	e5946ad8 	ldr	r6, [r4, #2776]
  592dc4:	e5943adc 	ldr	r3, [r4, #2780]
  592dc8:	e1560003 	cmp	r6, r3
  592dcc:	0a000012 	beq	592e1c <_ZN9Character18animationPlayerAddEi+0x90>
  592dd0:	e3560000 	cmp	r6, #0	; 0x0
  592dd4:	15865000 	strne	r5, [r6]
  592dd8:	15946ad8 	ldrne	r6, [r4, #2776]
  592ddc:	e2866004 	add	r6, r6, #4	; 0x4
  592de0:	e5846ad8 	str	r6, [r4, #2776]
  592de4:	e59f0174 	ldr	r0, [pc, #372]	; 592f60 <_ZN9Character18animationPlayerAddEi+0x1d4>
  592de8:	e08f0000 	add	r0, pc, r0
  592dec:	eb0dc845 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  592df0:	e59f016c 	ldr	r0, [pc, #364]	; 592f64 <_ZN9Character18animationPlayerAddEi+0x1d8>
  592df4:	e08f0000 	add	r0, pc, r0
  592df8:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  592dfc:	ea0dc841 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  592e00:	e59f0160 	ldr	r0, [pc, #352]	; 592f68 <_ZN9Character18animationPlayerAddEi+0x1dc>
  592e04:	e08f0000 	add	r0, pc, r0
  592e08:	eb0dc83e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  592e0c:	e59f0158 	ldr	r0, [pc, #344]	; 592f6c <_ZN9Character18animationPlayerAddEi+0x1e0>
  592e10:	e08f0000 	add	r0, pc, r0
  592e14:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  592e18:	ea0dc83a 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  592e1c:	e59f214c 	ldr	r2, [pc, #332]	; 592f70 <_ZN9Character18animationPlayerAddEi+0x1e4>
  592e20:	e2840ead 	add	r0, r4, #2768	; 0xad0
  592e24:	e2800004 	add	r0, r0, #4	; 0x4
  592e28:	e3a01001 	mov	r1, #1	; 0x1
  592e2c:	e08f2002 	add	r2, pc, r2
  592e30:	ebf9de15 	bl	40a68c <_ZNKSt6vectorIi13GameAllocatorIiEE12_M_check_lenEjPKc>
  592e34:	e594aad4 	ldr	sl, [r4, #2772]
  592e38:	e06aa006 	rsb	sl, sl, r6
  592e3c:	e1a0a14a 	asr	sl, sl, #2
  592e40:	e3500000 	cmp	r0, #0	; 0x0
  592e44:	01a08000 	moveq	r8, r0
  592e48:	01a07008 	moveq	r7, r8
  592e4c:	1a00003d 	bne	592f48 <_ZN9Character18animationPlayerAddEi+0x1bc>
  592e50:	e087310a 	add	r3, r7, sl, lsl #2
  592e54:	e3530000 	cmp	r3, #0	; 0x0
  592e58:	1787510a 	strne	r5, [r7, sl, lsl #2]
  592e5c:	e5941ad4 	ldr	r1, [r4, #2772]
  592e60:	e1560001 	cmp	r6, r1
  592e64:	01a03007 	moveq	r3, r7
  592e68:	0a00000d 	beq	592ea4 <_ZN9Character18animationPlayerAddEi+0x118>
  592e6c:	e2810004 	add	r0, r1, #4	; 0x4
  592e70:	e3a03000 	mov	r3, #0	; 0x0
  592e74:	e0600006 	rsb	r0, r0, r6
  592e78:	e3c00003 	bic	r0, r0, #3	; 0x3
  592e7c:	e2800004 	add	r0, r0, #4	; 0x4
  592e80:	e0872003 	add	r2, r7, r3
  592e84:	e3520000 	cmp	r2, #0	; 0x0
  592e88:	17912003 	ldrne	r2, [r1, r3]
  592e8c:	17872003 	strne	r2, [r7, r3]
  592e90:	e2833004 	add	r3, r3, #4	; 0x4
  592e94:	e1530000 	cmp	r3, r0
  592e98:	1afffff8 	bne	592e80 <_ZN9Character18animationPlayerAddEi+0xf4>
  592e9c:	e0816003 	add	r6, r1, r3
  592ea0:	e0873003 	add	r3, r7, r3
  592ea4:	e5940ad8 	ldr	r0, [r4, #2776]
  592ea8:	e2835004 	add	r5, r3, #4	; 0x4
  592eac:	e1500006 	cmp	r0, r6
  592eb0:	0a00000d 	beq	592eec <_ZN9Character18animationPlayerAddEi+0x160>
  592eb4:	e1a02006 	mov	r2, r6
  592eb8:	e1a03005 	mov	r3, r5
  592ebc:	e3530000 	cmp	r3, #0	; 0x0
  592ec0:	15921000 	ldrne	r1, [r2]
  592ec4:	e2822004 	add	r2, r2, #4	; 0x4
  592ec8:	15831000 	strne	r1, [r3]
  592ecc:	e1500002 	cmp	r0, r2
  592ed0:	e2833004 	add	r3, r3, #4	; 0x4
  592ed4:	1afffff8 	bne	592ebc <_ZN9Character18animationPlayerAddEi+0x130>
  592ed8:	e2863004 	add	r3, r6, #4	; 0x4
  592edc:	e0633000 	rsb	r3, r3, r0
  592ee0:	e3c33003 	bic	r3, r3, #3	; 0x3
  592ee4:	e2833004 	add	r3, r3, #4	; 0x4
  592ee8:	e0855003 	add	r5, r5, r3
  592eec:	e5940ad4 	ldr	r0, [r4, #2772]
  592ef0:	e3500000 	cmp	r0, #0	; 0x0
  592ef4:	0a000001 	beq	592f00 <_ZN9Character18animationPlayerAddEi+0x174>
  592ef8:	e3a01000 	mov	r1, #0	; 0x0
  592efc:	ebf7e51f 	bl	38c380 <_Z10CustomFreePvi>
  592f00:	e0878008 	add	r8, r7, r8
  592f04:	e5845ad8 	str	r5, [r4, #2776]
  592f08:	e5848adc 	str	r8, [r4, #2780]
  592f0c:	e5847ad4 	str	r7, [r4, #2772]
  592f10:	eaffffb3 	b	592de4 <_ZN9Character18animationPlayerAddEi+0x58>
  592f14:	e59f1058 	ldr	r1, [pc, #88]	; 592f74 <_ZN9Character18animationPlayerAddEi+0x1e8>
  592f18:	e3a020c0 	mov	r2, #192	; 0xc0
  592f1c:	e3a03001 	mov	r3, #1	; 0x1
  592f20:	e3a0004c 	mov	r0, #76	; 0x4c
  592f24:	e08f1001 	add	r1, pc, r1
  592f28:	ebf7e4df 	bl	38c2ac <_Z11CustomAllocjPKcii>
  592f2c:	e1a07000 	mov	r7, r0
  592f30:	eb014a60 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  592f34:	e1a00007 	mov	r0, r7
  592f38:	e5867000 	str	r7, [r6]
  592f3c:	eb014aae 	bl	5e59fc <_ZN16AnimationManager4initEv>
  592f40:	e5960000 	ldr	r0, [r6]
  592f44:	eaffff98 	b	592dac <_ZN9Character18animationPlayerAddEi+0x20>
  592f48:	e1a08100 	lsl	r8, r0, #2
  592f4c:	e1a00008 	mov	r0, r8
  592f50:	ebf7e504 	bl	38c368 <_Z11CustomAllocj>
  592f54:	e1a07000 	mov	r7, r0
  592f58:	eaffffbc 	b	592e50 <_ZN9Character18animationPlayerAddEi+0xc4>
  592f5c:	008f6d48 	.word	0x008f6d48
  592f60:	007bc8dc 	.word	0x007bc8dc
  592f64:	00802f10 	.word	0x00802f10
  592f68:	007bc8c8 	.word	0x007bc8c8
  592f6c:	00802ef4 	.word	0x00802ef4
  592f70:	00797070 	.word	0x00797070
  592f74:	007a3ad4 	.word	0x007a3ad4
