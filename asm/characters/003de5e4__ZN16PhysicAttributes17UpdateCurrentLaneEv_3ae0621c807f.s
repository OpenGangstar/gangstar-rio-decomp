/* _ZN16PhysicAttributes17UpdateCurrentLaneEv
 * PhysicAttributes::UpdateCurrentLane()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12137
 * Address: 0x003de5e4  Size: 0x254
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 12137
 * Status: analysis listing
 */

003de5e4 <_ZN16PhysicAttributes17UpdateCurrentLaneEv>:
  3de5e4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3de5e8:	e5902058 	ldr	r2, [r0, #88]
  3de5ec:	e590305c 	ldr	r3, [r0, #92]
  3de5f0:	e24dd008 	sub	sp, sp, #8	; 0x8
  3de5f4:	e2422001 	sub	r2, r2, #1	; 0x1
  3de5f8:	e1a04000 	mov	r4, r0
  3de5fc:	e1530002 	cmp	r3, r2
  3de600:	aa00002b 	bge	3de6b4 <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0xd0>
  3de604:	e590203c 	ldr	r2, [r0, #60]
  3de608:	e7d26003 	ldrb	r6, [r2, r3]
  3de60c:	e3560002 	cmp	r6, #2	; 0x2
  3de610:	8a000027 	bhi	3de6b4 <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0xd0>
  3de614:	e5901030 	ldr	r1, [r0, #48]
  3de618:	e283c001 	add	ip, r3, #1	; 0x1
  3de61c:	e59f2210 	ldr	r2, [pc, #528]	; 3de834 <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x250>
  3de620:	e7913103 	ldr	r3, [r1, r3, lsl #2]
  3de624:	e79f7002 	ldr	r7, [pc, r2]
  3de628:	e597000c 	ldr	r0, [r7, #12]
  3de62c:	e58d3004 	str	r3, [sp, #4]
  3de630:	e1dd20b6 	ldrh	r2, [sp, #6]
  3de634:	e5dd3006 	ldrb	r3, [sp, #6]
  3de638:	e791c10c 	ldr	ip, [r1, ip, lsl #2]
  3de63c:	e1a021a2 	lsr	r2, r2, #3
  3de640:	e2033007 	and	r3, r3, #7	; 0x7
  3de644:	e0822182 	add	r2, r2, r2, lsl #3
  3de648:	e1a01283 	lsl	r1, r3, #5
  3de64c:	e58dc000 	str	ip, [sp]
  3de650:	e0802102 	add	r2, r0, r2, lsl #2
  3de654:	e0411103 	sub	r1, r1, r3, lsl #2
  3de658:	e5920008 	ldr	r0, [r2, #8]
  3de65c:	e080c001 	add	ip, r0, r1
  3de660:	e5dcc018 	ldrb	ip, [ip, #24]
  3de664:	e35c0000 	cmp	ip, #0	; 0x0
  3de668:	1a000014 	bne	3de6c0 <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0xdc>
  3de66c:	e5d22001 	ldrb	r2, [r2, #1]
  3de670:	e1530002 	cmp	r3, r2
  3de674:	03a05002 	moveq	r5, #2	; 0x2
  3de678:	0a000000 	beq	3de680 <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x9c>
  3de67c:	e3a05001 	mov	r5, #1	; 0x1
  3de680:	e5943094 	ldr	r3, [r4, #148]
  3de684:	e1d325ba 	ldrh	r2, [r3, #90]
  3de688:	e1550002 	cmp	r5, r2
  3de68c:	0a000008 	beq	3de6b4 <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0xd0>
  3de690:	e1c355ba 	strh	r5, [r3, #90]
  3de694:	e5944094 	ldr	r4, [r4, #148]
  3de698:	ebfe4b92 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  3de69c:	e1a01005 	mov	r1, r5
  3de6a0:	ebfe8bd9 	bl	38160c <__aeabi_idivmod>
  3de6a4:	e3a00001 	mov	r0, #1	; 0x1
  3de6a8:	e0811000 	add	r1, r1, r0
  3de6ac:	e1c415b8 	strh	r1, [r4, #88]
  3de6b0:	ea000000 	b	3de6b8 <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0xd4>
  3de6b4:	e3a00000 	mov	r0, #0	; 0x0
  3de6b8:	e28dd008 	add	sp, sp, #8	; 0x8
  3de6bc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3de6c0:	e28d8008 	add	r8, sp, #8	; 0x8
  3de6c4:	e7902001 	ldr	r2, [r0, r1]
  3de6c8:	e17830b4 	ldrh	r3, [r8, #-4]!
  3de6cc:	e1a00008 	mov	r0, r8
  3de6d0:	e1a030a3 	lsr	r3, r3, #1
  3de6d4:	e0823283 	add	r3, r2, r3, lsl #5
  3de6d8:	e5d35012 	ldrb	r5, [r3, #18]
  3de6dc:	ebff05c8 	bl	39fe04 <_ZNK11TriangleUID14isIntersectionEv>
  3de6e0:	e1a05325 	lsr	r5, r5, #6
  3de6e4:	e3500000 	cmp	r0, #0	; 0x0
  3de6e8:	1a000002 	bne	3de6f8 <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x114>
  3de6ec:	e3550000 	cmp	r5, #0	; 0x0
  3de6f0:	0affffe1 	beq	3de67c <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x98>
  3de6f4:	eaffffe1 	b	3de680 <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x9c>
  3de6f8:	e1a00008 	mov	r0, r8
  3de6fc:	ebff05da 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3de700:	e5d03000 	ldrb	r3, [r0]
  3de704:	e7e13253 	ubfx	r3, r3, #4, #2
  3de708:	e2433001 	sub	r3, r3, #1	; 0x1
  3de70c:	e1560003 	cmp	r6, r3
  3de710:	0a000038 	beq	3de7f8 <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x214>
  3de714:	e1a00008 	mov	r0, r8
  3de718:	ebff05d3 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3de71c:	e3053556 	movw	r3, #21846	; 0x5556
  3de720:	e3453555 	movt	r3, #21845	; 0x5555
  3de724:	e5d02000 	ldrb	r2, [r0]
  3de728:	e7e12252 	ubfx	r2, r2, #4, #2
  3de72c:	e0c31293 	smull	r1, r3, r3, r2
  3de730:	e1a01083 	lsl	r1, r3, #1
  3de734:	e0813003 	add	r3, r1, r3
  3de738:	e0632002 	rsb	r2, r3, r2
  3de73c:	e1560002 	cmp	r6, r2
  3de740:	0a000036 	beq	3de820 <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x23c>
  3de744:	e1dd20b2 	ldrh	r2, [sp, #2]
  3de748:	e5dd3002 	ldrb	r3, [sp, #2]
  3de74c:	e597100c 	ldr	r1, [r7, #12]
  3de750:	e1a021a2 	lsr	r2, r2, #3
  3de754:	e2033007 	and	r3, r3, #7	; 0x7
  3de758:	e0822182 	add	r2, r2, r2, lsl #3
  3de75c:	e1a00283 	lsl	r0, r3, #5
  3de760:	e0812102 	add	r2, r1, r2, lsl #2
  3de764:	e0403103 	sub	r3, r0, r3, lsl #2
  3de768:	e5922008 	ldr	r2, [r2, #8]
  3de76c:	e0823003 	add	r3, r2, r3
  3de770:	e5d33018 	ldrb	r3, [r3, #24]
  3de774:	e3530000 	cmp	r3, #0	; 0x0
  3de778:	0affffdb 	beq	3de6ec <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x108>
  3de77c:	e1dd30b6 	ldrh	r3, [sp, #6]
  3de780:	e5dd0006 	ldrb	r0, [sp, #6]
  3de784:	e1ddc0b4 	ldrh	ip, [sp, #4]
  3de788:	e1a031a3 	lsr	r3, r3, #3
  3de78c:	e2000007 	and	r0, r0, #7	; 0x7
  3de790:	e0833183 	add	r3, r3, r3, lsl #3
  3de794:	e1a0e280 	lsl	lr, r0, #5
  3de798:	e1a0c0ac 	lsr	ip, ip, #1
  3de79c:	e0812103 	add	r2, r1, r3, lsl #2
  3de7a0:	e04e0100 	sub	r0, lr, r0, lsl #2
  3de7a4:	e7d13103 	ldrb	r3, [r1, r3, lsl #2]
  3de7a8:	e5922008 	ldr	r2, [r2, #8]
  3de7ac:	e7922000 	ldr	r2, [r2, r0]
  3de7b0:	e082228c 	add	r2, r2, ip, lsl #5
  3de7b4:	e5d21002 	ldrb	r1, [r2, #2]
  3de7b8:	e2011007 	and	r1, r1, #7	; 0x7
  3de7bc:	e1510003 	cmp	r1, r3
  3de7c0:	0a000011 	beq	3de80c <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x228>
  3de7c4:	e5d21006 	ldrb	r1, [r2, #6]
  3de7c8:	e2011007 	and	r1, r1, #7	; 0x7
  3de7cc:	e1530001 	cmp	r3, r1
  3de7d0:	0a00000d 	beq	3de80c <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x228>
  3de7d4:	e5d2200a 	ldrb	r2, [r2, #10]
  3de7d8:	e2022007 	and	r2, r2, #7	; 0x7
  3de7dc:	e1530002 	cmp	r3, r2
  3de7e0:	0a000009 	beq	3de80c <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x228>
  3de7e4:	e1a0000d 	mov	r0, sp
  3de7e8:	ebff059f 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3de7ec:	e5d05000 	ldrb	r5, [r0]
  3de7f0:	e1a05325 	lsr	r5, r5, #6
  3de7f4:	eaffffbc 	b	3de6ec <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x108>
  3de7f8:	e1a00008 	mov	r0, r8
  3de7fc:	ebff059a 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3de800:	e5d05000 	ldrb	r5, [r0]
  3de804:	e7e15155 	ubfx	r5, r5, #2, #2
  3de808:	eaffffb7 	b	3de6ec <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x108>
  3de80c:	e1a0000d 	mov	r0, sp
  3de810:	ebff0595 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3de814:	e5d05000 	ldrb	r5, [r0]
  3de818:	e7e15155 	ubfx	r5, r5, #2, #2
  3de81c:	eaffffb2 	b	3de6ec <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x108>
  3de820:	e1a00008 	mov	r0, r8
  3de824:	ebff0590 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3de828:	e5d05000 	ldrb	r5, [r0]
  3de82c:	e1a05325 	lsr	r5, r5, #6
  3de830:	eaffffad 	b	3de6ec <_ZN16PhysicAttributes17UpdateCurrentLaneEv+0x108>
  3de834:	00aab500 	.word	0x00aab500
