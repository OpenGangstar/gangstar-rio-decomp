/* _ZNK9Character15getAimAnimationEv
 * Character::getAimAnimation() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15472
 * Address: 0x00579ee4  Size: 0x1d4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 15472
 * Status: analysis listing
 */

00579ee4 <_ZNK9Character15getAimAnimationEv>:
  579ee4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  579ee8:	e5903884 	ldr	r3, [r0, #2180]
  579eec:	e1a04000 	mov	r4, r0
  579ef0:	e3530000 	cmp	r3, #0	; 0x0
  579ef4:	0a00004d 	beq	57a030 <_ZNK9Character15getAimAnimationEv+0x14c>
  579ef8:	e30058b8 	movw	r5, #2232	; 0x8b8
  579efc:	e3a06c01 	mov	r6, #256	; 0x100
  579f00:	e3a07000 	mov	r7, #0	; 0x0
  579f04:	e18020d5 	ldrd	r2, [r0, r5]
  579f08:	e0028006 	and	r8, r2, r6
  579f0c:	e0039007 	and	r9, r3, r7
  579f10:	e3580c01 	cmp	r8, #256	; 0x100
  579f14:	0a00002f 	beq	579fd8 <_ZNK9Character15getAimAnimationEv+0xf4>
  579f18:	e3a06001 	mov	r6, #1	; 0x1
  579f1c:	e3a07000 	mov	r7, #0	; 0x0
  579f20:	e0020006 	and	r0, r2, r6
  579f24:	e0031007 	and	r1, r3, r7
  579f28:	e3500001 	cmp	r0, #1	; 0x1
  579f2c:	0a00000c 	beq	579f64 <_ZNK9Character15getAimAnimationEv+0x80>
  579f30:	e3a05004 	mov	r5, #4	; 0x4
  579f34:	e59f3174 	ldr	r3, [pc, #372]	; 57a0b0 <_ZNK9Character15getAimAnimationEv+0x1cc>
  579f38:	e79f6003 	ldr	r6, [pc, r3]
  579f3c:	e5960000 	ldr	r0, [r6]
  579f40:	e3500000 	cmp	r0, #0	; 0x0
  579f44:	0a000040 	beq	57a04c <_ZNK9Character15getAimAnimationEv+0x168>
  579f48:	e2841070 	add	r1, r4, #112	; 0x70
  579f4c:	e1a02005 	mov	r2, r5
  579f50:	eb01b3bf 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  579f54:	e3500000 	cmp	r0, #0	; 0x0
  579f58:	ba00001b 	blt	579fcc <_ZNK9Character15getAimAnimationEv+0xe8>
  579f5c:	e1a00005 	mov	r0, r5
  579f60:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  579f64:	e3510000 	cmp	r1, #0	; 0x0
  579f68:	1afffff0 	bne	579f30 <_ZNK9Character15getAimAnimationEv+0x4c>
  579f6c:	e3a06501 	mov	r6, #4194304	; 0x400000
  579f70:	e3a07000 	mov	r7, #0	; 0x0
  579f74:	e0020006 	and	r0, r2, r6
  579f78:	e0031007 	and	r1, r3, r7
  579f7c:	e3500501 	cmp	r0, #4194304	; 0x400000
  579f80:	0a00003e 	beq	57a080 <_ZNK9Character15getAimAnimationEv+0x19c>
  579f84:	e3a06602 	mov	r6, #2097152	; 0x200000
  579f88:	e3a07000 	mov	r7, #0	; 0x0
  579f8c:	e0020006 	and	r0, r2, r6
  579f90:	e0031007 	and	r1, r3, r7
  579f94:	e3500602 	cmp	r0, #2097152	; 0x200000
  579f98:	0a00003c 	beq	57a090 <_ZNK9Character15getAimAnimationEv+0x1ac>
  579f9c:	e3a06702 	mov	r6, #524288	; 0x80000
  579fa0:	e3a07000 	mov	r7, #0	; 0x0
  579fa4:	e0020006 	and	r0, r2, r6
  579fa8:	e0031007 	and	r1, r3, r7
  579fac:	e3500702 	cmp	r0, #524288	; 0x80000
  579fb0:	0a00003a 	beq	57a0a0 <_ZNK9Character15getAimAnimationEv+0x1bc>
  579fb4:	e3a06601 	mov	r6, #1048576	; 0x100000
  579fb8:	e3a07000 	mov	r7, #0	; 0x0
  579fbc:	e0020006 	and	r0, r2, r6
  579fc0:	e0031007 	and	r1, r3, r7
  579fc4:	e3500601 	cmp	r0, #1048576	; 0x100000
  579fc8:	0a00001b 	beq	57a03c <_ZNK9Character15getAimAnimationEv+0x158>
  579fcc:	e3a05001 	mov	r5, #1	; 0x1
  579fd0:	e1a00005 	mov	r0, r5
  579fd4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  579fd8:	e3590000 	cmp	r9, #0	; 0x0
  579fdc:	1affffcd 	bne	579f18 <_ZNK9Character15getAimAnimationEv+0x34>
  579fe0:	eb0060b9 	bl	5922cc <_ZNK9Character10isInTurretEv>
  579fe4:	e3500000 	cmp	r0, #0	; 0x0
  579fe8:	13a05004 	movne	r5, #4	; 0x4
  579fec:	1affffda 	bne	579f5c <_ZNK9Character15getAimAnimationEv+0x78>
  579ff0:	e18400d5 	ldrd	r0, [r4, r5]
  579ff4:	e0002006 	and	r2, r0, r6
  579ff8:	e0013007 	and	r3, r1, r7
  579ffc:	e3520c01 	cmp	r2, #256	; 0x100
  57a000:	0a000002 	beq	57a010 <_ZNK9Character15getAimAnimationEv+0x12c>
  57a004:	e3a050cd 	mov	r5, #205	; 0xcd
  57a008:	e1a00005 	mov	r0, r5
  57a00c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  57a010:	e3530000 	cmp	r3, #0	; 0x0
  57a014:	1afffffa 	bne	57a004 <_ZNK9Character15getAimAnimationEv+0x120>
  57a018:	e5943708 	ldr	r3, [r4, #1800]
  57a01c:	e3530000 	cmp	r3, #0	; 0x0
  57a020:	03a050b2 	moveq	r5, #178	; 0xb2
  57a024:	0affffcc 	beq	579f5c <_ZNK9Character15getAimAnimationEv+0x78>
  57a028:	e3a050cd 	mov	r5, #205	; 0xcd
  57a02c:	eafffff5 	b	57a008 <_ZNK9Character15getAimAnimationEv+0x124>
  57a030:	e30038b8 	movw	r3, #2232	; 0x8b8
  57a034:	e18320d0 	ldrd	r2, [r3, r0]
  57a038:	eaffffb6 	b	579f18 <_ZNK9Character15getAimAnimationEv+0x34>
  57a03c:	e3510000 	cmp	r1, #0	; 0x0
  57a040:	1affffe1 	bne	579fcc <_ZNK9Character15getAimAnimationEv+0xe8>
  57a044:	e3a05005 	mov	r5, #5	; 0x5
  57a048:	eaffffb9 	b	579f34 <_ZNK9Character15getAimAnimationEv+0x50>
  57a04c:	e59f1060 	ldr	r1, [pc, #96]	; 57a0b4 <_ZNK9Character15getAimAnimationEv+0x1d0>
  57a050:	e3a020c0 	mov	r2, #192	; 0xc0
  57a054:	e3a03001 	mov	r3, #1	; 0x1
  57a058:	e3a0004c 	mov	r0, #76	; 0x4c
  57a05c:	e08f1001 	add	r1, pc, r1
  57a060:	ebf84891 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57a064:	e1a07000 	mov	r7, r0
  57a068:	eb01ae12 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57a06c:	e1a00007 	mov	r0, r7
  57a070:	e5867000 	str	r7, [r6]
  57a074:	eb01ae60 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57a078:	e5960000 	ldr	r0, [r6]
  57a07c:	eaffffb1 	b	579f48 <_ZNK9Character15getAimAnimationEv+0x64>
  57a080:	e3510000 	cmp	r1, #0	; 0x0
  57a084:	03a05002 	moveq	r5, #2	; 0x2
  57a088:	0affffa9 	beq	579f34 <_ZNK9Character15getAimAnimationEv+0x50>
  57a08c:	eaffffbc 	b	579f84 <_ZNK9Character15getAimAnimationEv+0xa0>
  57a090:	e3510000 	cmp	r1, #0	; 0x0
  57a094:	03a05003 	moveq	r5, #3	; 0x3
  57a098:	0affffa5 	beq	579f34 <_ZNK9Character15getAimAnimationEv+0x50>
  57a09c:	eaffffbe 	b	579f9c <_ZNK9Character15getAimAnimationEv+0xb8>
  57a0a0:	e3510000 	cmp	r1, #0	; 0x0
  57a0a4:	03a05006 	moveq	r5, #6	; 0x6
  57a0a8:	0affffa1 	beq	579f34 <_ZNK9Character15getAimAnimationEv+0x50>
  57a0ac:	eaffffc0 	b	579fb4 <_ZNK9Character15getAimAnimationEv+0xd0>
  57a0b0:	0090fba4 	.word	0x0090fba4
  57a0b4:	007bc99c 	.word	0x007bc99c
