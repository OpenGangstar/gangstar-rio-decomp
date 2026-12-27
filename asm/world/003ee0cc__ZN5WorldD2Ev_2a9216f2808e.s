/* _ZN5WorldD2Ev
 * World::~World()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33811
 * Address: 0x003ee0cc  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 33811
 * Status: analysis listing
 */

003ee0cc <_ZN5WorldD2Ev>:
  3ee0cc:	e59f3074 	ldr	r3, [pc, #116]	; 3ee148 <_ZN5WorldD2Ev+0x7c>
  3ee0d0:	e59f2074 	ldr	r2, [pc, #116]	; 3ee14c <_ZN5WorldD2Ev+0x80>
  3ee0d4:	e08f3003 	add	r3, pc, r3
  3ee0d8:	e92d4010 	push	{r4, lr}
  3ee0dc:	e7932002 	ldr	r2, [r3, r2]
  3ee0e0:	e1a04000 	mov	r4, r0
  3ee0e4:	e2822008 	add	r2, r2, #8	; 0x8
  3ee0e8:	e5802000 	str	r2, [r0]
  3ee0ec:	eb0006fa 	bl	3efcdc <_ZN5World6UnloadEv>
  3ee0f0:	e59430bc 	ldr	r3, [r4, #188]
  3ee0f4:	e3530000 	cmp	r3, #0	; 0x0
  3ee0f8:	0a000003 	beq	3ee10c <_ZN5WorldD2Ev+0x40>
  3ee0fc:	e5932000 	ldr	r2, [r3]
  3ee100:	e512000c 	ldr	r0, [r2, #-12]
  3ee104:	e0830000 	add	r0, r3, r0
  3ee108:	ebfe6d33 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3ee10c:	e59400b0 	ldr	r0, [r4, #176]
  3ee110:	e3500000 	cmp	r0, #0	; 0x0
  3ee114:	0a000001 	beq	3ee120 <_ZN5WorldD2Ev+0x54>
  3ee118:	e3a01000 	mov	r1, #0	; 0x0
  3ee11c:	ebfe7897 	bl	38c380 <_Z10CustomFreePvi>
  3ee120:	e2840088 	add	r0, r4, #136	; 0x88
  3ee124:	eb005a56 	bl	404a84 <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EED1Ev>
  3ee128:	e2840060 	add	r0, r4, #96	; 0x60
  3ee12c:	eb005a54 	bl	404a84 <_ZNSt5dequeIP11SSegmentExt13GameAllocatorIS1_EED1Ev>
  3ee130:	e2840030 	add	r0, r4, #48	; 0x30
  3ee134:	eb14343c 	bl	8fb22c <_ZN3glf5MutexD1Ev>
  3ee138:	e2840024 	add	r0, r4, #36	; 0x24
  3ee13c:	eb0059fd 	bl	404938 <_ZNSt6vectorIN7Structs8LocationE13GameAllocatorIS1_EED1Ev>
  3ee140:	e1a00004 	mov	r0, r4
  3ee144:	e8bd8010 	pop	{r4, pc}
  3ee148:	00a973d0 	.word	0x00a973d0
  3ee14c:	00000c9c 	.word	0x00000c9c
