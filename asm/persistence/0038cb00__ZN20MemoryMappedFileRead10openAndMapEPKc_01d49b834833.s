/* _ZN20MemoryMappedFileRead10openAndMapEPKc
 * MemoryMappedFileRead::openAndMap(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19839
 * Address: 0x0038cb00  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFileRead
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19839
 * Status: analysis listing
 */

0038cb00 <_ZN20MemoryMappedFileRead10openAndMapEPKc>:
  38cb00:	e92d4010 	push	{r4, lr}
  38cb04:	e1a04000 	mov	r4, r0
  38cb08:	e1a00001 	mov	r0, r1
  38cb0c:	e2841004 	add	r1, r4, #4	; 0x4
  38cb10:	eb06a53a 	bl	536000 <_ZN10FileStream4LoadEPKcPi>
  38cb14:	e1a03000 	mov	r3, r0
  38cb18:	e2500000 	subs	r0, r0, #0	; 0x0
  38cb1c:	13a00001 	movne	r0, #1	; 0x1
  38cb20:	e5843000 	str	r3, [r4]
  38cb24:	e8bd8010 	pop	{r4, pc}
