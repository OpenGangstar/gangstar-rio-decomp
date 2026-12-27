/* _ZN20MemoryMappedFileReadD1Ev
 * MemoryMappedFileRead::~MemoryMappedFileRead()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32669
 * Address: 0x0038cadc  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFileRead
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32669
 * Status: analysis listing
 */

0038cadc <_ZN20MemoryMappedFileReadD1Ev>:
  38cadc:	e92d4010 	push	{r4, lr}
  38cae0:	e1a04000 	mov	r4, r0
  38cae4:	eb000034 	bl	38cbbc <_ZN20MemoryMappedFileRead5closeEv>
  38cae8:	e5940008 	ldr	r0, [r4, #8]
  38caec:	e3500000 	cmp	r0, #0	; 0x0
  38caf0:	0a000000 	beq	38caf8 <_ZN20MemoryMappedFileReadD1Ev+0x1c>
  38caf4:	ebfff2b8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  38caf8:	e1a00004 	mov	r0, r4
  38cafc:	e8bd8010 	pop	{r4, pc}
