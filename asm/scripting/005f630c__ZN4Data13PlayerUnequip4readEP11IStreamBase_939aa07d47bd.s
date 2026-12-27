/* _ZN4Data13PlayerUnequip4readEP11IStreamBase
 * Data::PlayerUnequip::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6129
 * Address: 0x005f630c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerUnequip
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6129
 * Status: analysis listing
 */

005f630c <_ZN4Data13PlayerUnequip4readEP11IStreamBase>:
  5f630c:	e92d4070 	push	{r4, r5, r6, lr}
  5f6310:	e2806004 	add	r6, r0, #4	; 0x4
  5f6314:	e1a04001 	mov	r4, r1
  5f6318:	e591c000 	ldr	ip, [r1]
  5f631c:	e3a02004 	mov	r2, #4	; 0x4
  5f6320:	e3a03000 	mov	r3, #0	; 0x0
  5f6324:	e1a05000 	mov	r5, r0
  5f6328:	e1a00001 	mov	r0, r1
  5f632c:	e1a01006 	mov	r1, r6
  5f6330:	e2855008 	add	r5, r5, #8	; 0x8
  5f6334:	e1a0e00f 	mov	lr, pc
  5f6338:	e59cf014 	ldr	pc, [ip, #20]
  5f633c:	e1a00006 	mov	r0, r6
  5f6340:	ebfd4720 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f6344:	e1a00004 	mov	r0, r4
  5f6348:	e594c000 	ldr	ip, [r4]
  5f634c:	e1a01005 	mov	r1, r5
  5f6350:	e3a02004 	mov	r2, #4	; 0x4
  5f6354:	e3a03000 	mov	r3, #0	; 0x0
  5f6358:	e1a0e00f 	mov	lr, pc
  5f635c:	e59cf014 	ldr	pc, [ip, #20]
  5f6360:	e1a00005 	mov	r0, r5
  5f6364:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f6368:	eafd4716 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
