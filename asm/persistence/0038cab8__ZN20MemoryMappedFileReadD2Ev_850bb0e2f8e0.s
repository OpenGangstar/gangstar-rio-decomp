/* _ZN20MemoryMappedFileReadD2Ev
 * MemoryMappedFileRead::~MemoryMappedFileRead()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34398
 * Address: 0x0038cab8  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFileRead
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34398
 * Status: analysis listing
 */

0038cab8 <_ZN20MemoryMappedFileReadD2Ev>:
  38cab8:	e92d4010 	push	{r4, lr}
  38cabc:	e1a04000 	mov	r4, r0
  38cac0:	eb00003d 	bl	38cbbc <_ZN20MemoryMappedFileRead5closeEv>
  38cac4:	e5940008 	ldr	r0, [r4, #8]
  38cac8:	e3500000 	cmp	r0, #0	; 0x0
  38cacc:	0a000000 	beq	38cad4 <_ZN20MemoryMappedFileReadD2Ev+0x1c>
  38cad0:	ebfff2c1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  38cad4:	e1a00004 	mov	r0, r4
  38cad8:	e8bd8010 	pop	{r4, pc}
