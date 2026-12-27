/* _Z13GlitchReallocPvjN6glitch6memory13E_MEMORY_HINTE
 * GlitchRealloc(void*, unsigned int, glitch::memory::E_MEMORY_HINT)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7530
 * Address: 0x0038c478  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlitchRealloc
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7530
 * Status: analysis listing
 */

0038c478 <_Z13GlitchReallocPvjN6glitch6memory13E_MEMORY_HINTE>:
  38c478:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  38c47c:	e59fc01c 	ldr	ip, [pc, #28]	; 38c4a0 <_Z13GlitchReallocPvjN6glitch6memory13E_MEMORY_HINTE+0x28>
  38c480:	e24dd00c 	sub	sp, sp, #12	; 0xc
  38c484:	e3a03000 	mov	r3, #0	; 0x0
  38c488:	e300e536 	movw	lr, #1334	; 0x536
  38c48c:	e08fc00c 	add	ip, pc, ip
  38c490:	e88d5000 	stm	sp, {ip, lr}
  38c494:	ebfffff5 	bl	38c470 <_Z13GlitchReallocPvjN6glitch6memory13E_MEMORY_HINTEiPKci>
  38c498:	e28dd00c 	add	sp, sp, #12	; 0xc
  38c49c:	e8bd8000 	pop	{pc}
  38c4a0:	0099d984 	.word	0x0099d984
