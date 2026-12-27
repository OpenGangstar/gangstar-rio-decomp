/* _ZN16MemoryMappedFile5writeEPKvj
 * MemoryMappedFile::write(void const*, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2782
 * Address: 0x0038c7cc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2782
 * Status: analysis listing
 */

0038c7cc <_ZN16MemoryMappedFile5writeEPKvj>:
  38c7cc:	e92d4070 	push	{r4, r5, r6, lr}
  38c7d0:	e5903000 	ldr	r3, [r0]
  38c7d4:	e1a04000 	mov	r4, r0
  38c7d8:	e590000c 	ldr	r0, [r0, #12]
  38c7dc:	e082c003 	add	ip, r2, r3
  38c7e0:	e1a05002 	mov	r5, r2
  38c7e4:	e15c0000 	cmp	ip, r0
  38c7e8:	83a00000 	movhi	r0, #0	; 0x0
  38c7ec:	88bd8070 	pophi	{r4, r5, r6, pc}
  38c7f0:	e5940008 	ldr	r0, [r4, #8]
  38c7f4:	e0800003 	add	r0, r0, r3
  38c7f8:	ebff91ed 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  38c7fc:	e5943000 	ldr	r3, [r4]
  38c800:	e3a00001 	mov	r0, #1	; 0x1
  38c804:	e0835005 	add	r5, r3, r5
  38c808:	e5845000 	str	r5, [r4]
  38c80c:	e8bd8070 	pop	{r4, r5, r6, pc}
