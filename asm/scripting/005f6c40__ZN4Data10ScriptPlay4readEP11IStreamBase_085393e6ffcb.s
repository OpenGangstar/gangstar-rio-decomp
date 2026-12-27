/* _ZN4Data10ScriptPlay4readEP11IStreamBase
 * Data::ScriptPlay::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21667
 * Address: 0x005f6c40  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ScriptPlay
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21667
 * Status: analysis listing
 */

005f6c40 <_ZN4Data10ScriptPlay4readEP11IStreamBase>:
  5f6c40:	e92d4070 	push	{r4, r5, r6, lr}
  5f6c44:	e2806004 	add	r6, r0, #4	; 0x4
  5f6c48:	e1a04001 	mov	r4, r1
  5f6c4c:	e591c000 	ldr	ip, [r1]
  5f6c50:	e3a02004 	mov	r2, #4	; 0x4
  5f6c54:	e3a03000 	mov	r3, #0	; 0x0
  5f6c58:	e1a05000 	mov	r5, r0
  5f6c5c:	e1a00001 	mov	r0, r1
  5f6c60:	e1a01006 	mov	r1, r6
  5f6c64:	e2855008 	add	r5, r5, #8	; 0x8
  5f6c68:	e1a0e00f 	mov	lr, pc
  5f6c6c:	e59cf014 	ldr	pc, [ip, #20]
  5f6c70:	e1a00006 	mov	r0, r6
  5f6c74:	ebfd44d3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f6c78:	e1a00004 	mov	r0, r4
  5f6c7c:	e594c000 	ldr	ip, [r4]
  5f6c80:	e1a01005 	mov	r1, r5
  5f6c84:	e3a02004 	mov	r2, #4	; 0x4
  5f6c88:	e3a03000 	mov	r3, #0	; 0x0
  5f6c8c:	e1a0e00f 	mov	lr, pc
  5f6c90:	e59cf014 	ldr	pc, [ip, #20]
  5f6c94:	e1a00005 	mov	r0, r5
  5f6c98:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f6c9c:	eafd44c9 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
