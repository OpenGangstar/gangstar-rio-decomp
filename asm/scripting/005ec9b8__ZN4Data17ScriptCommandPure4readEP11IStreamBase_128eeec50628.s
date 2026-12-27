/* _ZN4Data17ScriptCommandPure4readEP11IStreamBase
 * Data::ScriptCommandPure::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5955
 * Address: 0x005ec9b8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::ScriptCommandPure
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5955
 * Status: analysis listing
 */

005ec9b8 <_ZN4Data17ScriptCommandPure4readEP11IStreamBase>:
  5ec9b8:	e1a03001 	mov	r3, r1
  5ec9bc:	e3a02004 	mov	r2, #4	; 0x4
  5ec9c0:	e92d4010 	push	{r4, lr}
  5ec9c4:	e2804004 	add	r4, r0, #4	; 0x4
  5ec9c8:	e593c000 	ldr	ip, [r3]
  5ec9cc:	e1a00001 	mov	r0, r1
  5ec9d0:	e3a03000 	mov	r3, #0	; 0x0
  5ec9d4:	e1a01004 	mov	r1, r4
  5ec9d8:	e1a0e00f 	mov	lr, pc
  5ec9dc:	e59cf014 	ldr	pc, [ip, #20]
  5ec9e0:	e1a00004 	mov	r0, r4
  5ec9e4:	e8bd4010 	pop	{r4, lr}
  5ec9e8:	eafd6d76 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
