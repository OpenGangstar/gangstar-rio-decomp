/* _ZNK9Character17getShootAnimationEv
 * Character::getShootAnimation() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32833
 * Address: 0x0057a0b8  Size: 0x164
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 32833
 * Status: analysis listing
 */

0057a0b8 <_ZNK9Character17getShootAnimationEv>:
  57a0b8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  57a0bc:	e5903884 	ldr	r3, [r0, #2180]
  57a0c0:	e1a04000 	mov	r4, r0
  57a0c4:	e3530000 	cmp	r3, #0	; 0x0
  57a0c8:	0a000039 	beq	57a1b4 <_ZNK9Character17getShootAnimationEv+0xfc>
  57a0cc:	e30058b8 	movw	r5, #2232	; 0x8b8
  57a0d0:	e3a08c01 	mov	r8, #256	; 0x100
  57a0d4:	e3a09000 	mov	r9, #0	; 0x0
  57a0d8:	e18020d5 	ldrd	r2, [r0, r5]
  57a0dc:	e0026008 	and	r6, r2, r8
  57a0e0:	e0037009 	and	r7, r3, r9
  57a0e4:	e3560c01 	cmp	r6, #256	; 0x100
  57a0e8:	0a000023 	beq	57a17c <_ZNK9Character17getShootAnimationEv+0xc4>
  57a0ec:	e3a04001 	mov	r4, #1	; 0x1
  57a0f0:	e3a05000 	mov	r5, #0	; 0x0
  57a0f4:	e0020004 	and	r0, r2, r4
  57a0f8:	e0031005 	and	r1, r3, r5
  57a0fc:	e3500001 	cmp	r0, #1	; 0x1
  57a100:	0a000001 	beq	57a10c <_ZNK9Character17getShootAnimationEv+0x54>
  57a104:	e3a00099 	mov	r0, #153	; 0x99
  57a108:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  57a10c:	e3510000 	cmp	r1, #0	; 0x0
  57a110:	1afffffb 	bne	57a104 <_ZNK9Character17getShootAnimationEv+0x4c>
  57a114:	e3a04501 	mov	r4, #4194304	; 0x400000
  57a118:	e3a05000 	mov	r5, #0	; 0x0
  57a11c:	e0020004 	and	r0, r2, r4
  57a120:	e0031005 	and	r1, r3, r5
  57a124:	e3500501 	cmp	r0, #4194304	; 0x400000
  57a128:	0a00002f 	beq	57a1ec <_ZNK9Character17getShootAnimationEv+0x134>
  57a12c:	e3a04602 	mov	r4, #2097152	; 0x200000
  57a130:	e3a05000 	mov	r5, #0	; 0x0
  57a134:	e0020004 	and	r0, r2, r4
  57a138:	e0031005 	and	r1, r3, r5
  57a13c:	e3500602 	cmp	r0, #2097152	; 0x200000
  57a140:	0a00001e 	beq	57a1c0 <_ZNK9Character17getShootAnimationEv+0x108>
  57a144:	e3a04702 	mov	r4, #524288	; 0x80000
  57a148:	e3a05000 	mov	r5, #0	; 0x0
  57a14c:	e0020004 	and	r0, r2, r4
  57a150:	e0031005 	and	r1, r3, r5
  57a154:	e3500702 	cmp	r0, #524288	; 0x80000
  57a158:	0a000027 	beq	57a1fc <_ZNK9Character17getShootAnimationEv+0x144>
  57a15c:	e3a04601 	mov	r4, #1048576	; 0x100000
  57a160:	e3a05000 	mov	r5, #0	; 0x0
  57a164:	e0020004 	and	r0, r2, r4
  57a168:	e0031005 	and	r1, r3, r5
  57a16c:	e3500601 	cmp	r0, #1048576	; 0x100000
  57a170:	0a000025 	beq	57a20c <_ZNK9Character17getShootAnimationEv+0x154>
  57a174:	e3e00000 	mvn	r0, #0	; 0x0
  57a178:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  57a17c:	e3570000 	cmp	r7, #0	; 0x0
  57a180:	1affffd9 	bne	57a0ec <_ZNK9Character17getShootAnimationEv+0x34>
  57a184:	eb006050 	bl	5922cc <_ZNK9Character10isInTurretEv>
  57a188:	e3500000 	cmp	r0, #0	; 0x0
  57a18c:	1a000006 	bne	57a1ac <_ZNK9Character17getShootAnimationEv+0xf4>
  57a190:	e18400d5 	ldrd	r0, [r4, r5]
  57a194:	e0002008 	and	r2, r0, r8
  57a198:	e0013009 	and	r3, r1, r9
  57a19c:	e3520c01 	cmp	r2, #256	; 0x100
  57a1a0:	0a00000a 	beq	57a1d0 <_ZNK9Character17getShootAnimationEv+0x118>
  57a1a4:	e3a000cd 	mov	r0, #205	; 0xcd
  57a1a8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  57a1ac:	e18420d5 	ldrd	r2, [r4, r5]
  57a1b0:	eaffffcd 	b	57a0ec <_ZNK9Character17getShootAnimationEv+0x34>
  57a1b4:	e30038b8 	movw	r3, #2232	; 0x8b8
  57a1b8:	e18320d0 	ldrd	r2, [r3, r0]
  57a1bc:	eaffffca 	b	57a0ec <_ZNK9Character17getShootAnimationEv+0x34>
  57a1c0:	e3510000 	cmp	r1, #0	; 0x0
  57a1c4:	03a00098 	moveq	r0, #152	; 0x98
  57a1c8:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  57a1cc:	eaffffdc 	b	57a144 <_ZNK9Character17getShootAnimationEv+0x8c>
  57a1d0:	e3530000 	cmp	r3, #0	; 0x0
  57a1d4:	1afffff2 	bne	57a1a4 <_ZNK9Character17getShootAnimationEv+0xec>
  57a1d8:	e5943708 	ldr	r3, [r4, #1800]
  57a1dc:	e3530000 	cmp	r3, #0	; 0x0
  57a1e0:	03a000b2 	moveq	r0, #178	; 0xb2
  57a1e4:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  57a1e8:	eaffffed 	b	57a1a4 <_ZNK9Character17getShootAnimationEv+0xec>
  57a1ec:	e3510000 	cmp	r1, #0	; 0x0
  57a1f0:	03a00097 	moveq	r0, #151	; 0x97
  57a1f4:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  57a1f8:	eaffffcb 	b	57a12c <_ZNK9Character17getShootAnimationEv+0x74>
  57a1fc:	e3510000 	cmp	r1, #0	; 0x0
  57a200:	03a0009d 	moveq	r0, #157	; 0x9d
  57a204:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  57a208:	eaffffd3 	b	57a15c <_ZNK9Character17getShootAnimationEv+0xa4>
  57a20c:	e3510000 	cmp	r1, #0	; 0x0
  57a210:	03a0009a 	moveq	r0, #154	; 0x9a
  57a214:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  57a218:	eaffffd5 	b	57a174 <_ZNK9Character17getShootAnimationEv+0xbc>
