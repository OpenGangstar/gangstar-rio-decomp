/* _ZN5Trail7CleanUpEv
 * Trail::CleanUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26993
 * Address: 0x00465178  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 26993
 * Status: analysis listing
 */

00465178 <_ZN5Trail7CleanUpEv>:
  465178:	e92d4010 	push	{r4, lr}
  46517c:	e5903054 	ldr	r3, [r0, #84]
  465180:	e1a04000 	mov	r4, r0
  465184:	e3530000 	cmp	r3, #0	; 0x0
  465188:	0a000003 	beq	46519c <_ZN5Trail7CleanUpEv+0x24>
  46518c:	e1a00003 	mov	r0, r3
  465190:	e5933000 	ldr	r3, [r3]
  465194:	e1a0e00f 	mov	lr, pc
  465198:	e593f07c 	ldr	pc, [r3, #124]
  46519c:	e5940050 	ldr	r0, [r4, #80]
  4651a0:	e3500000 	cmp	r0, #0	; 0x0
  4651a4:	0a000002 	beq	4651b4 <_ZN5Trail7CleanUpEv+0x3c>
  4651a8:	e3a03000 	mov	r3, #0	; 0x0
  4651ac:	e5843050 	str	r3, [r4, #80]
  4651b0:	ebfc9109 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4651b4:	e3001000 	movw	r1, #0	; 0x0
  4651b8:	e3a03f96 	mov	r3, #600	; 0x258
  4651bc:	e1a00004 	mov	r0, r4
  4651c0:	e5843004 	str	r3, [r4, #4]
  4651c4:	e34411c8 	movt	r1, #16840	; 0x41c8
  4651c8:	ebfffcda 	bl	464538 <_ZN5Trail15SetSegmentWidthEf>
  4651cc:	e5940024 	ldr	r0, [r4, #36]
  4651d0:	e3a03000 	mov	r3, #0	; 0x0
  4651d4:	e584302c 	str	r3, [r4, #44]
  4651d8:	e1500003 	cmp	r0, r3
  4651dc:	e5843010 	str	r3, [r4, #16]
  4651e0:	e5843014 	str	r3, [r4, #20]
  4651e4:	e5843018 	str	r3, [r4, #24]
  4651e8:	e584301c 	str	r3, [r4, #28]
  4651ec:	e5843020 	str	r3, [r4, #32]
  4651f0:	e5843028 	str	r3, [r4, #40]
  4651f4:	0a000000 	beq	4651fc <_ZN5Trail7CleanUpEv+0x84>
  4651f8:	ebfc9d1b 	bl	38c66c <_ZdaPv>
  4651fc:	e3a03000 	mov	r3, #0	; 0x0
  465200:	e5c43044 	strb	r3, [r4, #68]
  465204:	e5843024 	str	r3, [r4, #36]
  465208:	e8bd8010 	pop	{r4, pc}
