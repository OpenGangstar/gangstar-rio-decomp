/* _ZN3CarD1Ev
 * Car::~Car()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23626
 * Address: 0x004dd62c  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 23626
 * Status: analysis listing
 */

004dd62c <_ZN3CarD1Ev>:
  4dd62c:	e59f20ac 	ldr	r2, [pc, #172]	; 4dd6e0 <_ZN3CarD1Ev+0xb4>
  4dd630:	e59f30ac 	ldr	r3, [pc, #172]	; 4dd6e4 <_ZN3CarD1Ev+0xb8>
  4dd634:	e08f2002 	add	r2, pc, r2
  4dd638:	e92d4010 	push	{r4, lr}
  4dd63c:	e7923003 	ldr	r3, [r2, r3]
  4dd640:	e1a04000 	mov	r4, r0
  4dd644:	e2800e83 	add	r0, r0, #2096	; 0x830
  4dd648:	e2832e1e 	add	r2, r3, #480	; 0x1e0
  4dd64c:	e2800008 	add	r0, r0, #8	; 0x8
  4dd650:	e2833008 	add	r3, r3, #8	; 0x8
  4dd654:	e5842004 	str	r2, [r4, #4]
  4dd658:	e5843000 	str	r3, [r4]
  4dd65c:	eb10ec65 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4dd660:	e594382c 	ldr	r3, [r4, #2092]
  4dd664:	e3530000 	cmp	r3, #0	; 0x0
  4dd668:	0a000003 	beq	4dd67c <_ZN3CarD1Ev+0x50>
  4dd66c:	e5932000 	ldr	r2, [r3]
  4dd670:	e512000c 	ldr	r0, [r2, #-12]
  4dd674:	e0830000 	add	r0, r3, r0
  4dd678:	ebfaafd7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4dd67c:	e5943828 	ldr	r3, [r4, #2088]
  4dd680:	e3530000 	cmp	r3, #0	; 0x0
  4dd684:	0a000003 	beq	4dd698 <_ZN3CarD1Ev+0x6c>
  4dd688:	e5932000 	ldr	r2, [r3]
  4dd68c:	e512000c 	ldr	r0, [r2, #-12]
  4dd690:	e0830000 	add	r0, r3, r0
  4dd694:	ebfaafd0 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4dd698:	e5943824 	ldr	r3, [r4, #2084]
  4dd69c:	e3530000 	cmp	r3, #0	; 0x0
  4dd6a0:	0a000003 	beq	4dd6b4 <_ZN3CarD1Ev+0x88>
  4dd6a4:	e5932000 	ldr	r2, [r3]
  4dd6a8:	e512000c 	ldr	r0, [r2, #-12]
  4dd6ac:	e0830000 	add	r0, r3, r0
  4dd6b0:	ebfaafc9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4dd6b4:	e5943820 	ldr	r3, [r4, #2080]
  4dd6b8:	e3530000 	cmp	r3, #0	; 0x0
  4dd6bc:	0a000003 	beq	4dd6d0 <_ZN3CarD1Ev+0xa4>
  4dd6c0:	e5932000 	ldr	r2, [r3]
  4dd6c4:	e512000c 	ldr	r0, [r2, #-12]
  4dd6c8:	e0830000 	add	r0, r3, r0
  4dd6cc:	ebfaafc2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4dd6d0:	e1a00004 	mov	r0, r4
  4dd6d4:	ebff1cc7 	bl	4a49f8 <_ZN7VehicleD2Ev>
  4dd6d8:	e1a00004 	mov	r0, r4
  4dd6dc:	e8bd8010 	pop	{r4, pc}
  4dd6e0:	009a7e70 	.word	0x009a7e70
  4dd6e4:	00001ee8 	.word	0x00001ee8
