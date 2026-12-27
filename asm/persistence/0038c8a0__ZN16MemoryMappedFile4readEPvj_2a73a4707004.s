/* _ZN16MemoryMappedFile4readEPvj
 * MemoryMappedFile::read(void*, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13244
 * Address: 0x0038c8a0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13244
 * Status: analysis listing
 */

0038c8a0 <_ZN16MemoryMappedFile4readEPvj>:
  38c8a0:	e92d4070 	push	{r4, r5, r6, lr}
  38c8a4:	e5903004 	ldr	r3, [r0, #4]
  38c8a8:	e590c00c 	ldr	ip, [r0, #12]
  38c8ac:	e1a04000 	mov	r4, r0
  38c8b0:	e0826003 	add	r6, r2, r3
  38c8b4:	e1a05002 	mov	r5, r2
  38c8b8:	e156000c 	cmp	r6, ip
  38c8bc:	83a00000 	movhi	r0, #0	; 0x0
  38c8c0:	88bd8070 	pophi	{r4, r5, r6, pc}
  38c8c4:	e594c008 	ldr	ip, [r4, #8]
  38c8c8:	e1a00001 	mov	r0, r1
  38c8cc:	e08c1003 	add	r1, ip, r3
  38c8d0:	ebff91b7 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  38c8d4:	e5943004 	ldr	r3, [r4, #4]
  38c8d8:	e3a00001 	mov	r0, #1	; 0x1
  38c8dc:	e0835005 	add	r5, r3, r5
  38c8e0:	e5845004 	str	r5, [r4, #4]
  38c8e4:	e8bd8070 	pop	{r4, r5, r6, pc}
