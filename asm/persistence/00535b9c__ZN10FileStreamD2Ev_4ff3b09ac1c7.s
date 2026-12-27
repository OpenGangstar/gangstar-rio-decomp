/* _ZN10FileStreamD2Ev
 * FileStream::~FileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 965
 * Address: 0x00535b9c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 965
 * Status: analysis listing
 */

00535b9c <_ZN10FileStreamD2Ev>:
  535b9c:	e59f303c 	ldr	r3, [pc, #60]	; 535be0 <_ZN10FileStreamD2Ev+0x44>
  535ba0:	e59f203c 	ldr	r2, [pc, #60]	; 535be4 <_ZN10FileStreamD2Ev+0x48>
  535ba4:	e08f3003 	add	r3, pc, r3
  535ba8:	e92d4010 	push	{r4, lr}
  535bac:	e7932002 	ldr	r2, [r3, r2]
  535bb0:	e1a04000 	mov	r4, r0
  535bb4:	e2822008 	add	r2, r2, #8	; 0x8
  535bb8:	e5802000 	str	r2, [r0]
  535bbc:	eb000075 	bl	535d98 <_ZN10FileStream5CloseEv>
  535bc0:	e5940578 	ldr	r0, [r4, #1400]
  535bc4:	e3500000 	cmp	r0, #0	; 0x0
  535bc8:	0a000000 	beq	535bd0 <_ZN10FileStreamD2Ev+0x34>
  535bcc:	ebf94e82 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  535bd0:	e2840008 	add	r0, r4, #8	; 0x8
  535bd4:	eb0f5df0 	bl	90d39c <_ZN3glf10FileStreamD1Ev>
  535bd8:	e1a00004 	mov	r0, r4
  535bdc:	e8bd8010 	pop	{r4, pc}
  535be0:	0094f900 	.word	0x0094f900
  535be4:	00004374 	.word	0x00004374
