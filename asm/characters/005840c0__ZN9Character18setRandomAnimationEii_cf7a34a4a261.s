/* _ZN9Character18setRandomAnimationEii
 * Character::setRandomAnimation(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12230
 * Address: 0x005840c0  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 12230
 * Status: analysis listing
 */

005840c0 <_ZN9Character18setRandomAnimationEii>:
  5840c0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5840c4:	e1a04000 	mov	r4, r0
  5840c8:	e1a06002 	mov	r6, r2
  5840cc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5840d0:	e1a05001 	mov	r5, r1
  5840d4:	ebffffcf 	bl	584018 <_ZN9Character21removeRandomAnimationEv>
  5840d8:	e5947aa8 	ldr	r7, [r4, #2728]
  5840dc:	ebf7b501 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5840e0:	e1a01006 	mov	r1, r6
  5840e4:	ebf7f548 	bl	38160c <__aeabi_idivmod>
  5840e8:	e0811005 	add	r1, r1, r5
  5840ec:	e5841aa8 	str	r1, [r4, #2728]
  5840f0:	e1570001 	cmp	r7, r1
  5840f4:	1a00000b 	bne	584128 <_ZN9Character18setRandomAnimationEii+0x68>
  5840f8:	ebf7b4fa 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5840fc:	e1a01006 	mov	r1, r6
  584100:	ebf7f541 	bl	38160c <__aeabi_idivmod>
  584104:	e0811005 	add	r1, r1, r5
  584108:	e5841aa8 	str	r1, [r4, #2728]
  58410c:	e1570001 	cmp	r7, r1
  584110:	1a000004 	bne	584128 <_ZN9Character18setRandomAnimationEii+0x68>
  584114:	ebf7b4f3 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  584118:	e1a01006 	mov	r1, r6
  58411c:	ebf7f53a 	bl	38160c <__aeabi_idivmod>
  584120:	e0811005 	add	r1, r1, r5
  584124:	e5841aa8 	str	r1, [r4, #2728]
  584128:	e59fc02c 	ldr	ip, [pc, #44]	; 58415c <_ZN9Character18setRandomAnimationEii+0x9c>
  58412c:	e1a00004 	mov	r0, r4
  584130:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  584134:	e3a03f4b 	mov	r3, #300	; 0x12c
  584138:	e79fc00c 	ldr	ip, [pc, ip]
  58413c:	e58dc000 	str	ip, [sp]
  584140:	e3a0c000 	mov	ip, #0	; 0x0
  584144:	e58dc004 	str	ip, [sp, #4]
  584148:	ebffcc4c 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  58414c:	e5846aa4 	str	r6, [r4, #2724]
  584150:	e5845aa0 	str	r5, [r4, #2720]
  584154:	e28dd00c 	add	sp, sp, #12	; 0xc
  584158:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  58415c:	009036ac 	.word	0x009036ac
