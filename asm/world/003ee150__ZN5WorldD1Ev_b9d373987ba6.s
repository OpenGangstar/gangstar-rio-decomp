/* _ZN5WorldD1Ev
 * World::~World()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18407
 * Address: 0x003ee150  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 18407
 * Status: analysis listing
 */

003ee150 <_ZN5WorldD1Ev>:
  3ee150:	e59f3074 	ldr	r3, [pc, #116]	; 3ee1cc <_ZN5WorldD1Ev+0x7c>
  3ee154:	e59f2074 	ldr	r2, [pc, #116]	; 3ee1d0 <_ZN5WorldD1Ev+0x80>
  3ee158:	e08f3003 	add	r3, pc, r3
  3ee15c:	e92d4010 	push	{r4, lr}
  3ee160:	e7932002 	ldr	r2, [r3, r2]
  3ee164:	e1a04000 	mov	r4, r0
  3ee168:	e2822008 	add	r2, r2, #8	; 0x8
  3ee16c:	e5802000 	str	r2, [r0]
  3ee170:	eb0006d9 	bl	3efcdc <_ZN5World6UnloadEv>
  3ee174:	e59430bc 	ldr	r3, [r4, #188]
  3ee178:	e3530000 	cmp	r3, #0	; 0x0
  3ee17c:	0a000003 	beq	3ee190 <_ZN5WorldD1Ev+0x40>
  3ee180:	e5932000 	ldr	r2, [r3]
  3ee184:	e512000c 	ldr	r0, [r2, #-12]
  3ee188:	e0830000 	add	r0, r3, r0
  3ee18c:	ebfe6d12 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3ee190:	e59400b0 	ldr	r0, [r4, #176]
  3ee194:	e3500000 	cmp	r0, #0	; 0x0
  3ee198:	0a000001 	beq	3ee1a4 <_ZN5WorldD1Ev+0x54>
  3ee19c:	e3a01000 	mov	r1, #0	; 0x0
  3ee1a0:	ebfe7876 	bl	38c380 <_Z10CustomFreePvi>
  3ee1a4:	e2840088 	add	r0, r4, #136	; 0x88
  3ee1a8:	eb005a35 	bl	404a84 <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EED1Ev>
  3ee1ac:	e2840060 	add	r0, r4, #96	; 0x60
  3ee1b0:	eb005a33 	bl	404a84 <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EED1Ev>
  3ee1b4:	e2840030 	add	r0, r4, #48	; 0x30
  3ee1b8:	eb14341b 	bl	8fb22c <_ZN3glf5MutexD1Ev>
  3ee1bc:	e2840024 	add	r0, r4, #36	; 0x24
  3ee1c0:	eb0059dc 	bl	404938 <_ZNSt6vectorIN7Structs8LocationE13GameAllocatorIS1_EED1Ev>
  3ee1c4:	e1a00004 	mov	r0, r4
  3ee1c8:	e8bd8010 	pop	{r4, pc}
  3ee1cc:	00a9734c 	.word	0x00a9734c
  3ee1d0:	00000c9c 	.word	0x00000c9c
