/* _Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE
 * GlitchAlloc(unsigned int, glitch::memory::E_MEMORY_HINT)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18656
 * Address: 0x0038c4b0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlitchAlloc
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18656
 * Status: analysis listing
 */

0038c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>:
  38c4b0:	e3510b01 	cmp	r1, #1024	; 0x400
  38c4b4:	0a000009 	beq	38c4e0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE+0x30>
  38c4b8:	e3510b03 	cmp	r1, #3072	; 0xc00
  38c4bc:	0a000003 	beq	38c4d0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE+0x20>
  38c4c0:	e59f2028 	ldr	r2, [pc, #40]	; 38c4f0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE+0x40>
  38c4c4:	e3a03000 	mov	r3, #0	; 0x0
  38c4c8:	e08f2002 	add	r2, pc, r2
  38c4cc:	eaffffd9 	b	38c438 <_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci>
  38c4d0:	e59f201c 	ldr	r2, [pc, #28]	; 38c4f4 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE+0x44>
  38c4d4:	e3a03000 	mov	r3, #0	; 0x0
  38c4d8:	e08f2002 	add	r2, pc, r2
  38c4dc:	eaffffd5 	b	38c438 <_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci>
  38c4e0:	e59f2010 	ldr	r2, [pc, #16]	; 38c4f8 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE+0x48>
  38c4e4:	e3a03000 	mov	r3, #0	; 0x0
  38c4e8:	e08f2002 	add	r2, pc, r2
  38c4ec:	eaffffd1 	b	38c438 <_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci>
  38c4f0:	0099d9b0 	.word	0x0099d9b0
  38c4f4:	0099d98c 	.word	0x0099d98c
  38c4f8:	0099d96c 	.word	0x0099d96c
