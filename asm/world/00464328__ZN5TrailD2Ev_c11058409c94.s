/* _ZN5TrailD2Ev
 * Trail::~Trail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28924
 * Address: 0x00464328  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 28924
 * Status: analysis listing
 */

00464328 <_ZN5TrailD2Ev>:
  464328:	e59f3070 	ldr	r3, [pc, #112]	; 4643a0 <_ZN5TrailD2Ev+0x78>
  46432c:	e59f2070 	ldr	r2, [pc, #112]	; 4643a4 <_ZN5TrailD2Ev+0x7c>
  464330:	e08f3003 	add	r3, pc, r3
  464334:	e92d4010 	push	{r4, lr}
  464338:	e7932002 	ldr	r2, [r3, r2]
  46433c:	e1a04000 	mov	r4, r0
  464340:	e2822008 	add	r2, r2, #8	; 0x8
  464344:	e5802000 	str	r2, [r0]
  464348:	eb00038a 	bl	465178 <_ZN5Trail7CleanUpEv>
  46434c:	e5943054 	ldr	r3, [r4, #84]
  464350:	e3530000 	cmp	r3, #0	; 0x0
  464354:	0a000003 	beq	464368 <_ZN5TrailD2Ev+0x40>
  464358:	e5932000 	ldr	r2, [r3]
  46435c:	e512000c 	ldr	r0, [r2, #-12]
  464360:	e0830000 	add	r0, r3, r0
  464364:	ebfc949c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464368:	e5940050 	ldr	r0, [r4, #80]
  46436c:	e3500000 	cmp	r0, #0	; 0x0
  464370:	0a000000 	beq	464378 <_ZN5TrailD2Ev+0x50>
  464374:	ebfc9498 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464378:	e594004c 	ldr	r0, [r4, #76]
  46437c:	e3500000 	cmp	r0, #0	; 0x0
  464380:	0a000000 	beq	464388 <_ZN5TrailD2Ev+0x60>
  464384:	ebfc9494 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464388:	e5940048 	ldr	r0, [r4, #72]
  46438c:	e3500000 	cmp	r0, #0	; 0x0
  464390:	0a000000 	beq	464398 <_ZN5TrailD2Ev+0x70>
  464394:	ebfeea62 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  464398:	e1a00004 	mov	r0, r4
  46439c:	e8bd8010 	pop	{r4, pc}
  4643a0:	00a21174 	.word	0x00a21174
  4643a4:	00001ed8 	.word	0x00001ed8
