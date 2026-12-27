/* _ZN4Data16ScriptRewindStop4readEP11IStreamBase
 * Data::ScriptRewindStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23968
 * Address: 0x005f6e1c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ScriptRewindStop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23968
 * Status: analysis listing
 */

005f6e1c <_ZN4Data16ScriptRewindStop4readEP11IStreamBase>:
  5f6e1c:	e1a03001 	mov	r3, r1
  5f6e20:	e3a02004 	mov	r2, #4	; 0x4
  5f6e24:	e92d4010 	push	{r4, lr}
  5f6e28:	e2804004 	add	r4, r0, #4	; 0x4
  5f6e2c:	e593c000 	ldr	ip, [r3]
  5f6e30:	e1a00001 	mov	r0, r1
  5f6e34:	e3a03000 	mov	r3, #0	; 0x0
  5f6e38:	e1a01004 	mov	r1, r4
  5f6e3c:	e1a0e00f 	mov	lr, pc
  5f6e40:	e59cf014 	ldr	pc, [ip, #20]
  5f6e44:	e1a00004 	mov	r0, r4
  5f6e48:	e8bd4010 	pop	{r4, lr}
  5f6e4c:	eafd445d 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
