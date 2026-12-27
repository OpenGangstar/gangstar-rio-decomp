/* _Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci
 * MyGlitchAlloc(unsigned int, glitch::memory::E_MEMORY_HINT, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22870
 * Address: 0x0038c438  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyGlitchAlloc
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22870
 * Status: analysis listing
 */

0038c438 <_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci>:
  38c438:	e59f102c 	ldr	r1, [pc, #44]	; 38c46c <_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci+0x34>
  38c43c:	e79f1001 	ldr	r1, [pc, r1]
  38c440:	e5d1c000 	ldrb	ip, [r1]
  38c444:	e35c0000 	cmp	ip, #0	; 0x0
  38c448:	1a000003 	bne	38c45c <_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci+0x24>
  38c44c:	e1a01002 	mov	r1, r2
  38c450:	e1a02003 	mov	r2, r3
  38c454:	e1a0300c 	mov	r3, ip
  38c458:	eaffff93 	b	38c2ac <_Z11CustomAllocjPKcii>
  38c45c:	e1a01002 	mov	r1, r2
  38c460:	e1a02003 	mov	r2, r3
  38c464:	e3a03000 	mov	r3, #0	; 0x0
  38c468:	eaffff8f 	b	38c2ac <_Z11CustomAllocjPKcii>
  38c46c:	00afceac 	.word	0x00afceac
