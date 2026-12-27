/* _ZN4Data24PlayerRecordFakePosition4readEP11IStreamBase
 * Data::PlayerRecordFakePosition::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19635
 * Address: 0x005f5ea0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerRecordFakePosition
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19635
 * Status: analysis listing
 */

005f5ea0 <_ZN4Data24PlayerRecordFakePosition4readEP11IStreamBase>:
  5f5ea0:	e1a03001 	mov	r3, r1
  5f5ea4:	e3a02004 	mov	r2, #4	; 0x4
  5f5ea8:	e92d4010 	push	{r4, lr}
  5f5eac:	e2804004 	add	r4, r0, #4	; 0x4
  5f5eb0:	e593c000 	ldr	ip, [r3]
  5f5eb4:	e1a00001 	mov	r0, r1
  5f5eb8:	e3a03000 	mov	r3, #0	; 0x0
  5f5ebc:	e1a01004 	mov	r1, r4
  5f5ec0:	e1a0e00f 	mov	lr, pc
  5f5ec4:	e59cf014 	ldr	pc, [ip, #20]
  5f5ec8:	e1a00004 	mov	r0, r4
  5f5ecc:	e8bd4010 	pop	{r4, lr}
  5f5ed0:	eafd483c 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
