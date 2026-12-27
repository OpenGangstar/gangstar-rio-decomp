/* _ZN4Data20WaitForPlayerLanding4readEP11IStreamBase
 * Data::WaitForPlayerLanding::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29932
 * Address: 0x005fa480  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::WaitForPlayerLanding
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29932
 * Status: analysis listing
 */

005fa480 <_ZN4Data20WaitForPlayerLanding4readEP11IStreamBase>:
  5fa480:	e1a03001 	mov	r3, r1
  5fa484:	e3a02004 	mov	r2, #4	; 0x4
  5fa488:	e92d4010 	push	{r4, lr}
  5fa48c:	e2804004 	add	r4, r0, #4	; 0x4
  5fa490:	e593c000 	ldr	ip, [r3]
  5fa494:	e1a00001 	mov	r0, r1
  5fa498:	e3a03000 	mov	r3, #0	; 0x0
  5fa49c:	e1a01004 	mov	r1, r4
  5fa4a0:	e1a0e00f 	mov	lr, pc
  5fa4a4:	e59cf014 	ldr	pc, [ip, #20]
  5fa4a8:	e1a00004 	mov	r0, r4
  5fa4ac:	e8bd4010 	pop	{r4, lr}
  5fa4b0:	eafd36c4 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
