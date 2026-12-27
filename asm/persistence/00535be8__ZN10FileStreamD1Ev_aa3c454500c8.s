/* _ZN10FileStreamD1Ev
 * FileStream::~FileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30977
 * Address: 0x00535be8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30977
 * Status: analysis listing
 */

00535be8 <_ZN10FileStreamD1Ev>:
  535be8:	e59f303c 	ldr	r3, [pc, #60]	; 535c2c <_ZN10FileStreamD1Ev+0x44>
  535bec:	e59f203c 	ldr	r2, [pc, #60]	; 535c30 <_ZN10FileStreamD1Ev+0x48>
  535bf0:	e08f3003 	add	r3, pc, r3
  535bf4:	e92d4010 	push	{r4, lr}
  535bf8:	e7932002 	ldr	r2, [r3, r2]
  535bfc:	e1a04000 	mov	r4, r0
  535c00:	e2822008 	add	r2, r2, #8	; 0x8
  535c04:	e5802000 	str	r2, [r0]
  535c08:	eb000062 	bl	535d98 <_ZN10FileStream5CloseEv>
  535c0c:	e5940578 	ldr	r0, [r4, #1400]
  535c10:	e3500000 	cmp	r0, #0	; 0x0
  535c14:	0a000000 	beq	535c1c <_ZN10FileStreamD1Ev+0x34>
  535c18:	ebf94e6f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  535c1c:	e2840008 	add	r0, r4, #8	; 0x8
  535c20:	eb0f5ddd 	bl	90d39c <_ZN3glf10FileStreamD1Ev>
  535c24:	e1a00004 	mov	r0, r4
  535c28:	e8bd8010 	pop	{r4, pc}
  535c2c:	0094f8b4 	.word	0x0094f8b4
  535c30:	00004374 	.word	0x00004374
