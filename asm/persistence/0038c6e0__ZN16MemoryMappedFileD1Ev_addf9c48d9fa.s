/* _ZN16MemoryMappedFileD1Ev
 * MemoryMappedFile::~MemoryMappedFile()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28481
 * Address: 0x0038c6e0  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28481
 * Status: analysis listing
 */

0038c6e0 <_ZN16MemoryMappedFileD1Ev>:
  38c6e0:	e92d4010 	push	{r4, lr}
  38c6e4:	e1a04000 	mov	r4, r0
  38c6e8:	eb000005 	bl	38c704 <_ZN16MemoryMappedFile5closeEv>
  38c6ec:	e5940014 	ldr	r0, [r4, #20]
  38c6f0:	e3500000 	cmp	r0, #0	; 0x0
  38c6f4:	0a000000 	beq	38c6fc <_ZN16MemoryMappedFileD1Ev+0x1c>
  38c6f8:	ebfff3b7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  38c6fc:	e1a00004 	mov	r0, r4
  38c700:	e8bd8010 	pop	{r4, pc}
