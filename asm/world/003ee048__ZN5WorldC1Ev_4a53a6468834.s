/* _ZN5WorldC1Ev
 * World::World()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21312
 * Address: 0x003ee048  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 21312
 * Status: analysis listing
 */

003ee048 <_ZN5WorldC1Ev>:
  3ee048:	e59f3074 	ldr	r3, [pc, #116]	; 3ee0c4 <_ZN5WorldC1Ev+0x7c>
  3ee04c:	e59f2074 	ldr	r2, [pc, #116]	; 3ee0c8 <_ZN5WorldC1Ev+0x80>
  3ee050:	e08f3003 	add	r3, pc, r3
  3ee054:	e92d4070 	push	{r4, r5, r6, lr}
  3ee058:	e7932002 	ldr	r2, [r3, r2]
  3ee05c:	e1a04000 	mov	r4, r0
  3ee060:	e3a05000 	mov	r5, #0	; 0x0
  3ee064:	e2822008 	add	r2, r2, #8	; 0x8
  3ee068:	e5805008 	str	r5, [r0, #8]
  3ee06c:	e580500c 	str	r5, [r0, #12]
  3ee070:	e1a01005 	mov	r1, r5
  3ee074:	e5842000 	str	r2, [r4]
  3ee078:	e2800030 	add	r0, r0, #48	; 0x30
  3ee07c:	e5845010 	str	r5, [r4, #16]
  3ee080:	e5c45014 	strb	r5, [r4, #20]
  3ee084:	e5845024 	str	r5, [r4, #36]
  3ee088:	e5845028 	str	r5, [r4, #40]
  3ee08c:	e584502c 	str	r5, [r4, #44]
  3ee090:	eb143446 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  3ee094:	e2840060 	add	r0, r4, #96	; 0x60
  3ee098:	eb005a52 	bl	4049e8 <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EEC1Ev>
  3ee09c:	e2840088 	add	r0, r4, #136	; 0x88
  3ee0a0:	eb005a50 	bl	4049e8 <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EEC1Ev>
  3ee0a4:	e5c450c1 	strb	r5, [r4, #193]
  3ee0a8:	e58450b0 	str	r5, [r4, #176]
  3ee0ac:	e1a00004 	mov	r0, r4
  3ee0b0:	e58450b4 	str	r5, [r4, #180]
  3ee0b4:	e58450b8 	str	r5, [r4, #184]
  3ee0b8:	e58450bc 	str	r5, [r4, #188]
  3ee0bc:	e5c450c0 	strb	r5, [r4, #192]
  3ee0c0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3ee0c4:	00a97454 	.word	0x00a97454
  3ee0c8:	00000c9c 	.word	0x00000c9c
