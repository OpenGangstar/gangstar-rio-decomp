/* _ZN10MyIoStreamD1Ev
 * MyIoStream::~MyIoStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10497
 * Address: 0x005b783c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MyIoStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10497
 * Status: analysis listing
 */

005b783c <_ZN10MyIoStreamD1Ev>:
  5b783c:	e92d4070 	push	{r4, r5, r6, lr}
  5b7840:	e59f5044 	ldr	r5, [pc, #68]	; 5b788c <_ZN10MyIoStreamD1Ev+0x50>
  5b7844:	e59f3044 	ldr	r3, [pc, #68]	; 5b7890 <_ZN10MyIoStreamD1Ev+0x54>
  5b7848:	e1a04000 	mov	r4, r0
  5b784c:	e08f5005 	add	r5, pc, r5
  5b7850:	e5900020 	ldr	r0, [r0, #32]
  5b7854:	e7953003 	ldr	r3, [r5, r3]
  5b7858:	e3500000 	cmp	r0, #0	; 0x0
  5b785c:	e2833008 	add	r3, r3, #8	; 0x8
  5b7860:	e5843000 	str	r3, [r4]
  5b7864:	0a000000 	beq	5b786c <_ZN10MyIoStreamD1Ev+0x30>
  5b7868:	ebf7475b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5b786c:	e59f3020 	ldr	r3, [pc, #32]	; 5b7894 <_ZN10MyIoStreamD1Ev+0x58>
  5b7870:	e1a00004 	mov	r0, r4
  5b7874:	e7953003 	ldr	r3, [r5, r3]
  5b7878:	e2833008 	add	r3, r3, #8	; 0x8
  5b787c:	e5843000 	str	r3, [r4]
  5b7880:	eb0d4898 	bl	909ae8 <_ZN3glf6StreamD2Ev>
  5b7884:	e1a00004 	mov	r0, r4
  5b7888:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b788c:	008cdc58 	.word	0x008cdc58
  5b7890:	00003210 	.word	0x00003210
  5b7894:	00004430 	.word	0x00004430
