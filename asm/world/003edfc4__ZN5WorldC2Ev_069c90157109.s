/* _ZN5WorldC2Ev
 * World::World()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14628
 * Address: 0x003edfc4  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 14628
 * Status: analysis listing
 */

003edfc4 <_ZN5WorldC2Ev>:
  3edfc4:	e59f3074 	ldr	r3, [pc, #116]	; 3ee040 <_ZN5WorldC2Ev+0x7c>
  3edfc8:	e59f2074 	ldr	r2, [pc, #116]	; 3ee044 <_ZN5WorldC2Ev+0x80>
  3edfcc:	e08f3003 	add	r3, pc, r3
  3edfd0:	e92d4070 	push	{r4, r5, r6, lr}
  3edfd4:	e7932002 	ldr	r2, [r3, r2]
  3edfd8:	e1a04000 	mov	r4, r0
  3edfdc:	e3a05000 	mov	r5, #0	; 0x0
  3edfe0:	e2822008 	add	r2, r2, #8	; 0x8
  3edfe4:	e5805008 	str	r5, [r0, #8]
  3edfe8:	e580500c 	str	r5, [r0, #12]
  3edfec:	e1a01005 	mov	r1, r5
  3edff0:	e5842000 	str	r2, [r4]
  3edff4:	e2800030 	add	r0, r0, #48	; 0x30
  3edff8:	e5845010 	str	r5, [r4, #16]
  3edffc:	e5c45014 	strb	r5, [r4, #20]
  3ee000:	e5845024 	str	r5, [r4, #36]
  3ee004:	e5845028 	str	r5, [r4, #40]
  3ee008:	e584502c 	str	r5, [r4, #44]
  3ee00c:	eb143467 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  3ee010:	e2840060 	add	r0, r4, #96	; 0x60
  3ee014:	eb005a73 	bl	4049e8 <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EEC1Ev>
  3ee018:	e2840088 	add	r0, r4, #136	; 0x88
  3ee01c:	eb005a71 	bl	4049e8 <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EEC1Ev>
  3ee020:	e5c450c1 	strb	r5, [r4, #193]
  3ee024:	e58450b0 	str	r5, [r4, #176]
  3ee028:	e1a00004 	mov	r0, r4
  3ee02c:	e58450b4 	str	r5, [r4, #180]
  3ee030:	e58450b8 	str	r5, [r4, #184]
  3ee034:	e58450bc 	str	r5, [r4, #188]
  3ee038:	e5c450c0 	strb	r5, [r4, #192]
  3ee03c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3ee040:	00a974d8 	.word	0x00a974d8
  3ee044:	00000c9c 	.word	0x00000c9c
