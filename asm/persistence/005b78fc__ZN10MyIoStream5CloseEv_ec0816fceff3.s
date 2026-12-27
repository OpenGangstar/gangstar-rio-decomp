/* _ZN10MyIoStream5CloseEv
 * MyIoStream::Close()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24344
 * Address: 0x005b78fc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MyIoStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24344
 * Status: analysis listing
 */

005b78fc <_ZN10MyIoStream5CloseEv>:
  5b78fc:	e5903020 	ldr	r3, [r0, #32]
  5b7900:	e3a02000 	mov	r2, #0	; 0x0
  5b7904:	e5802020 	str	r2, [r0, #32]
  5b7908:	e1530002 	cmp	r3, r2
  5b790c:	012fff1e 	bxeq	lr
  5b7910:	e1a00003 	mov	r0, r3
  5b7914:	eaf74730 	b	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
