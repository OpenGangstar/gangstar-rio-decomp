/* _ZN4Data12PlayerUnlock4readEP11IStreamBase
 * Data::PlayerUnlock::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3251
 * Address: 0x005f636c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerUnlock
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3251
 * Status: analysis listing
 */

005f636c <_ZN4Data12PlayerUnlock4readEP11IStreamBase>:
  5f636c:	e92d4070 	push	{r4, r5, r6, lr}
  5f6370:	e2806004 	add	r6, r0, #4	; 0x4
  5f6374:	e1a04001 	mov	r4, r1
  5f6378:	e591c000 	ldr	ip, [r1]
  5f637c:	e3a02004 	mov	r2, #4	; 0x4
  5f6380:	e3a03000 	mov	r3, #0	; 0x0
  5f6384:	e1a05000 	mov	r5, r0
  5f6388:	e1a00001 	mov	r0, r1
  5f638c:	e1a01006 	mov	r1, r6
  5f6390:	e2855008 	add	r5, r5, #8	; 0x8
  5f6394:	e1a0e00f 	mov	lr, pc
  5f6398:	e59cf014 	ldr	pc, [ip, #20]
  5f639c:	e1a00006 	mov	r0, r6
  5f63a0:	ebfd4708 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f63a4:	e1a00004 	mov	r0, r4
  5f63a8:	e594c000 	ldr	ip, [r4]
  5f63ac:	e1a01005 	mov	r1, r5
  5f63b0:	e3a02004 	mov	r2, #4	; 0x4
  5f63b4:	e3a03000 	mov	r3, #0	; 0x0
  5f63b8:	e1a0e00f 	mov	lr, pc
  5f63bc:	e59cf014 	ldr	pc, [ip, #20]
  5f63c0:	e1a00005 	mov	r0, r5
  5f63c4:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f63c8:	eafd46fe 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
