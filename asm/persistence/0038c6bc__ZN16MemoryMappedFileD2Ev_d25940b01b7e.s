/* _ZN16MemoryMappedFileD2Ev
 * MemoryMappedFile::~MemoryMappedFile()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11366
 * Address: 0x0038c6bc  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11366
 * Status: analysis listing
 */

0038c6bc <_ZN16MemoryMappedFileD2Ev>:
  38c6bc:	e92d4010 	push	{r4, lr}
  38c6c0:	e1a04000 	mov	r4, r0
  38c6c4:	eb00000e 	bl	38c704 <_ZN16MemoryMappedFile5closeEv>
  38c6c8:	e5940014 	ldr	r0, [r4, #20]
  38c6cc:	e3500000 	cmp	r0, #0	; 0x0
  38c6d0:	0a000000 	beq	38c6d8 <_ZN16MemoryMappedFileD2Ev+0x1c>
  38c6d4:	ebfff3c0 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  38c6d8:	e1a00004 	mov	r0, r4
  38c6dc:	e8bd8010 	pop	{r4, pc}
