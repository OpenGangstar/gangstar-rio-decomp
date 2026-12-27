/* _ZN4Data10PlayerLock4readEP11IStreamBase
 * Data::PlayerLock::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3609
 * Address: 0x005f5e40  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerLock
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3609
 * Status: analysis listing
 */

005f5e40 <_ZN4Data10PlayerLock4readEP11IStreamBase>:
  5f5e40:	e92d4070 	push	{r4, r5, r6, lr}
  5f5e44:	e2806004 	add	r6, r0, #4	; 0x4
  5f5e48:	e1a04001 	mov	r4, r1
  5f5e4c:	e591c000 	ldr	ip, [r1]
  5f5e50:	e3a02004 	mov	r2, #4	; 0x4
  5f5e54:	e3a03000 	mov	r3, #0	; 0x0
  5f5e58:	e1a05000 	mov	r5, r0
  5f5e5c:	e1a00001 	mov	r0, r1
  5f5e60:	e1a01006 	mov	r1, r6
  5f5e64:	e2855008 	add	r5, r5, #8	; 0x8
  5f5e68:	e1a0e00f 	mov	lr, pc
  5f5e6c:	e59cf014 	ldr	pc, [ip, #20]
  5f5e70:	e1a00006 	mov	r0, r6
  5f5e74:	ebfd4853 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5e78:	e1a00004 	mov	r0, r4
  5f5e7c:	e594c000 	ldr	ip, [r4]
  5f5e80:	e1a01005 	mov	r1, r5
  5f5e84:	e3a02004 	mov	r2, #4	; 0x4
  5f5e88:	e3a03000 	mov	r3, #0	; 0x0
  5f5e8c:	e1a0e00f 	mov	lr, pc
  5f5e90:	e59cf014 	ldr	pc, [ip, #20]
  5f5e94:	e1a00005 	mov	r0, r5
  5f5e98:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f5e9c:	eafd4849 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
