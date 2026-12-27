/* _ZN4Data8CineStop4readEP11IStreamBase
 * Data::CineStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26520
 * Address: 0x005f2a1c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::CineStop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26520
 * Status: analysis listing
 */

005f2a1c <_ZN4Data8CineStop4readEP11IStreamBase>:
  5f2a1c:	e1a03001 	mov	r3, r1
  5f2a20:	e3a02004 	mov	r2, #4	; 0x4
  5f2a24:	e92d4010 	push	{r4, lr}
  5f2a28:	e2804004 	add	r4, r0, #4	; 0x4
  5f2a2c:	e593c000 	ldr	ip, [r3]
  5f2a30:	e1a00001 	mov	r0, r1
  5f2a34:	e3a03000 	mov	r3, #0	; 0x0
  5f2a38:	e1a01004 	mov	r1, r4
  5f2a3c:	e1a0e00f 	mov	lr, pc
  5f2a40:	e59cf014 	ldr	pc, [ip, #20]
  5f2a44:	e1a00004 	mov	r0, r4
  5f2a48:	e8bd4010 	pop	{r4, lr}
  5f2a4c:	eafd555d 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
