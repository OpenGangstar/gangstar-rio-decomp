/* _ZN4Data13RaceWaitEnded4readEP11IStreamBase
 * Data::RaceWaitEnded::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32987
 * Address: 0x005f6a34  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::RaceWaitEnded
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32987
 * Status: analysis listing
 */

005f6a34 <_ZN4Data13RaceWaitEnded4readEP11IStreamBase>:
  5f6a34:	e1a03001 	mov	r3, r1
  5f6a38:	e3a02004 	mov	r2, #4	; 0x4
  5f6a3c:	e92d4010 	push	{r4, lr}
  5f6a40:	e2804004 	add	r4, r0, #4	; 0x4
  5f6a44:	e593c000 	ldr	ip, [r3]
  5f6a48:	e1a00001 	mov	r0, r1
  5f6a4c:	e3a03000 	mov	r3, #0	; 0x0
  5f6a50:	e1a01004 	mov	r1, r4
  5f6a54:	e1a0e00f 	mov	lr, pc
  5f6a58:	e59cf014 	ldr	pc, [ip, #20]
  5f6a5c:	e1a00004 	mov	r0, r4
  5f6a60:	e8bd4010 	pop	{r4, lr}
  5f6a64:	eafd4557 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
