/* _ZN4Data11PlayerEquip4readEP11IStreamBase
 * Data::PlayerEquip::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13188
 * Address: 0x005f5d34  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerEquip
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13188
 * Status: analysis listing
 */

005f5d34 <_ZN4Data11PlayerEquip4readEP11IStreamBase>:
  5f5d34:	e92d4070 	push	{r4, r5, r6, lr}
  5f5d38:	e2806004 	add	r6, r0, #4	; 0x4
  5f5d3c:	e1a04001 	mov	r4, r1
  5f5d40:	e591c000 	ldr	ip, [r1]
  5f5d44:	e3a02004 	mov	r2, #4	; 0x4
  5f5d48:	e3a03000 	mov	r3, #0	; 0x0
  5f5d4c:	e1a05000 	mov	r5, r0
  5f5d50:	e1a00001 	mov	r0, r1
  5f5d54:	e1a01006 	mov	r1, r6
  5f5d58:	e2855008 	add	r5, r5, #8	; 0x8
  5f5d5c:	e1a0e00f 	mov	lr, pc
  5f5d60:	e59cf014 	ldr	pc, [ip, #20]
  5f5d64:	e1a00006 	mov	r0, r6
  5f5d68:	ebfd4896 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5d6c:	e1a00004 	mov	r0, r4
  5f5d70:	e594c000 	ldr	ip, [r4]
  5f5d74:	e1a01005 	mov	r1, r5
  5f5d78:	e3a02004 	mov	r2, #4	; 0x4
  5f5d7c:	e3a03000 	mov	r3, #0	; 0x0
  5f5d80:	e1a0e00f 	mov	lr, pc
  5f5d84:	e59cf014 	ldr	pc, [ip, #20]
  5f5d88:	e1a00005 	mov	r0, r5
  5f5d8c:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f5d90:	eafd488c 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
