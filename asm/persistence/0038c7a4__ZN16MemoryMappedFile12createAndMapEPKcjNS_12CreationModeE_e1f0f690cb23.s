/* _ZN16MemoryMappedFile12createAndMapEPKcjNS_12CreationModeE
 * MemoryMappedFile::createAndMap(char const*, unsigned int, MemoryMappedFile::CreationMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14434
 * Address: 0x0038c7a4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14434
 * Status: analysis listing
 */

0038c7a4 <_ZN16MemoryMappedFile12createAndMapEPKcjNS_12CreationModeE>:
  38c7a4:	e92d4010 	push	{r4, lr}
  38c7a8:	e1a04000 	mov	r4, r0
  38c7ac:	e1a00001 	mov	r0, r1
  38c7b0:	e284100c 	add	r1, r4, #12	; 0xc
  38c7b4:	eb06a611 	bl	536000 <_ZN10FileStream4LoadEPKcPi>
  38c7b8:	e1a03000 	mov	r3, r0
  38c7bc:	e2500000 	subs	r0, r0, #0	; 0x0
  38c7c0:	13a00001 	movne	r0, #1	; 0x1
  38c7c4:	e5843008 	str	r3, [r4, #8]
  38c7c8:	e8bd8010 	pop	{r4, pc}
