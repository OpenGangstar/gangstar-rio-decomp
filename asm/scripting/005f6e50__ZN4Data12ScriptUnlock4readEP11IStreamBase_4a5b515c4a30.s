/* _ZN4Data12ScriptUnlock4readEP11IStreamBase
 * Data::ScriptUnlock::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22044
 * Address: 0x005f6e50  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ScriptUnlock
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22044
 * Status: analysis listing
 */

005f6e50 <_ZN4Data12ScriptUnlock4readEP11IStreamBase>:
  5f6e50:	e92d4070 	push	{r4, r5, r6, lr}
  5f6e54:	e2806004 	add	r6, r0, #4	; 0x4
  5f6e58:	e1a04001 	mov	r4, r1
  5f6e5c:	e591c000 	ldr	ip, [r1]
  5f6e60:	e3a02004 	mov	r2, #4	; 0x4
  5f6e64:	e3a03000 	mov	r3, #0	; 0x0
  5f6e68:	e1a05000 	mov	r5, r0
  5f6e6c:	e1a00001 	mov	r0, r1
  5f6e70:	e1a01006 	mov	r1, r6
  5f6e74:	e2855008 	add	r5, r5, #8	; 0x8
  5f6e78:	e1a0e00f 	mov	lr, pc
  5f6e7c:	e59cf014 	ldr	pc, [ip, #20]
  5f6e80:	e1a00006 	mov	r0, r6
  5f6e84:	ebfd444f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f6e88:	e1a00004 	mov	r0, r4
  5f6e8c:	e594c000 	ldr	ip, [r4]
  5f6e90:	e1a01005 	mov	r1, r5
  5f6e94:	e3a02004 	mov	r2, #4	; 0x4
  5f6e98:	e3a03000 	mov	r3, #0	; 0x0
  5f6e9c:	e1a0e00f 	mov	lr, pc
  5f6ea0:	e59cf014 	ldr	pc, [ip, #20]
  5f6ea4:	e1a00005 	mov	r0, r5
  5f6ea8:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f6eac:	eafd4445 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
