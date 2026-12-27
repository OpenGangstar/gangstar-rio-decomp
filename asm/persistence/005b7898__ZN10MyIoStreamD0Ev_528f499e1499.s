/* _ZN10MyIoStreamD0Ev
 * MyIoStream::~MyIoStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20982
 * Address: 0x005b7898  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MyIoStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20982
 * Status: analysis listing
 */

005b7898 <_ZN10MyIoStreamD0Ev>:
  5b7898:	e92d4070 	push	{r4, r5, r6, lr}
  5b789c:	e59f504c 	ldr	r5, [pc, #76]	; 5b78f0 <_ZN10MyIoStreamD0Ev+0x58>
  5b78a0:	e59f304c 	ldr	r3, [pc, #76]	; 5b78f4 <_ZN10MyIoStreamD0Ev+0x5c>
  5b78a4:	e1a04000 	mov	r4, r0
  5b78a8:	e08f5005 	add	r5, pc, r5
  5b78ac:	e5900020 	ldr	r0, [r0, #32]
  5b78b0:	e7953003 	ldr	r3, [r5, r3]
  5b78b4:	e3500000 	cmp	r0, #0	; 0x0
  5b78b8:	e2833008 	add	r3, r3, #8	; 0x8
  5b78bc:	e5843000 	str	r3, [r4]
  5b78c0:	0a000000 	beq	5b78c8 <_ZN10MyIoStreamD0Ev+0x30>
  5b78c4:	ebf74744 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5b78c8:	e59f3028 	ldr	r3, [pc, #40]	; 5b78f8 <_ZN10MyIoStreamD0Ev+0x60>
  5b78cc:	e1a00004 	mov	r0, r4
  5b78d0:	e7953003 	ldr	r3, [r5, r3]
  5b78d4:	e2833008 	add	r3, r3, #8	; 0x8
  5b78d8:	e5843000 	str	r3, [r4]
  5b78dc:	eb0d4881 	bl	909ae8 <_ZN3glf6StreamD2Ev>
  5b78e0:	e1a00004 	mov	r0, r4
  5b78e4:	ebf7535e 	bl	38c664 <_ZdlPv>
  5b78e8:	e1a00004 	mov	r0, r4
  5b78ec:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b78f0:	008cdbfc 	.word	0x008cdbfc
  5b78f4:	00003210 	.word	0x00003210
  5b78f8:	00004430 	.word	0x00004430
