/* _ZN4Data3Ber4readEP11IStreamBase
 * Data::Ber::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19579
 * Address: 0x005f2230  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::Ber
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19579
 * Status: analysis listing
 */

005f2230 <_ZN4Data3Ber4readEP11IStreamBase>:
  5f2230:	e1a03001 	mov	r3, r1
  5f2234:	e3a02004 	mov	r2, #4	; 0x4
  5f2238:	e92d4010 	push	{r4, lr}
  5f223c:	e2804004 	add	r4, r0, #4	; 0x4
  5f2240:	e593c000 	ldr	ip, [r3]
  5f2244:	e1a00001 	mov	r0, r1
  5f2248:	e3a03000 	mov	r3, #0	; 0x0
  5f224c:	e1a01004 	mov	r1, r4
  5f2250:	e1a0e00f 	mov	lr, pc
  5f2254:	e59cf014 	ldr	pc, [ip, #20]
  5f2258:	e1a00004 	mov	r0, r4
  5f225c:	e8bd4010 	pop	{r4, lr}
  5f2260:	eafd5758 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
