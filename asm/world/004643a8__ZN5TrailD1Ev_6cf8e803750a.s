/* _ZN5TrailD1Ev
 * Trail::~Trail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15989
 * Address: 0x004643a8  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 15989
 * Status: analysis listing
 */

004643a8 <_ZN5TrailD1Ev>:
  4643a8:	e59f3070 	ldr	r3, [pc, #112]	; 464420 <_ZN5TrailD1Ev+0x78>
  4643ac:	e59f2070 	ldr	r2, [pc, #112]	; 464424 <_ZN5TrailD1Ev+0x7c>
  4643b0:	e08f3003 	add	r3, pc, r3
  4643b4:	e92d4010 	push	{r4, lr}
  4643b8:	e7932002 	ldr	r2, [r3, r2]
  4643bc:	e1a04000 	mov	r4, r0
  4643c0:	e2822008 	add	r2, r2, #8	; 0x8
  4643c4:	e5802000 	str	r2, [r0]
  4643c8:	eb00036a 	bl	465178 <_ZN5Trail7CleanUpEv>
  4643cc:	e5943054 	ldr	r3, [r4, #84]
  4643d0:	e3530000 	cmp	r3, #0	; 0x0
  4643d4:	0a000003 	beq	4643e8 <_ZN5TrailD1Ev+0x40>
  4643d8:	e5932000 	ldr	r2, [r3]
  4643dc:	e512000c 	ldr	r0, [r2, #-12]
  4643e0:	e0830000 	add	r0, r3, r0
  4643e4:	ebfc947c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4643e8:	e5940050 	ldr	r0, [r4, #80]
  4643ec:	e3500000 	cmp	r0, #0	; 0x0
  4643f0:	0a000000 	beq	4643f8 <_ZN5TrailD1Ev+0x50>
  4643f4:	ebfc9478 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4643f8:	e594004c 	ldr	r0, [r4, #76]
  4643fc:	e3500000 	cmp	r0, #0	; 0x0
  464400:	0a000000 	beq	464408 <_ZN5TrailD1Ev+0x60>
  464404:	ebfc9474 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464408:	e5940048 	ldr	r0, [r4, #72]
  46440c:	e3500000 	cmp	r0, #0	; 0x0
  464410:	0a000000 	beq	464418 <_ZN5TrailD1Ev+0x70>
  464414:	ebfeea42 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  464418:	e1a00004 	mov	r0, r4
  46441c:	e8bd8010 	pop	{r4, pc}
  464420:	00a210f4 	.word	0x00a210f4
  464424:	00001ed8 	.word	0x00001ed8
