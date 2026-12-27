/* _ZN4Data21PlayerRestorePosition4readEP11IStreamBase
 * Data::PlayerRestorePosition::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30129
 * Address: 0x005f5ed4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerRestorePosition
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30129
 * Status: analysis listing
 */

005f5ed4 <_ZN4Data21PlayerRestorePosition4readEP11IStreamBase>:
  5f5ed4:	e1a03001 	mov	r3, r1
  5f5ed8:	e3a02004 	mov	r2, #4	; 0x4
  5f5edc:	e92d4010 	push	{r4, lr}
  5f5ee0:	e2804004 	add	r4, r0, #4	; 0x4
  5f5ee4:	e593c000 	ldr	ip, [r3]
  5f5ee8:	e1a00001 	mov	r0, r1
  5f5eec:	e3a03000 	mov	r3, #0	; 0x0
  5f5ef0:	e1a01004 	mov	r1, r4
  5f5ef4:	e1a0e00f 	mov	lr, pc
  5f5ef8:	e59cf014 	ldr	pc, [ip, #20]
  5f5efc:	e1a00004 	mov	r0, r4
  5f5f00:	e8bd4010 	pop	{r4, lr}
  5f5f04:	eafd482f 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
