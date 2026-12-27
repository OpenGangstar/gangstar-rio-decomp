/* _ZN4Data15StoryWaitScript4readEP11IStreamBase
 * Data::StoryWaitScript::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6628
 * Address: 0x005f84ec  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitScript
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6628
 * Status: analysis listing
 */

005f84ec <_ZN4Data15StoryWaitScript4readEP11IStreamBase>:
  5f84ec:	e92d4070 	push	{r4, r5, r6, lr}
  5f84f0:	e2806004 	add	r6, r0, #4	; 0x4
  5f84f4:	e1a04001 	mov	r4, r1
  5f84f8:	e591c000 	ldr	ip, [r1]
  5f84fc:	e3a02004 	mov	r2, #4	; 0x4
  5f8500:	e3a03000 	mov	r3, #0	; 0x0
  5f8504:	e1a05000 	mov	r5, r0
  5f8508:	e1a00001 	mov	r0, r1
  5f850c:	e1a01006 	mov	r1, r6
  5f8510:	e2855008 	add	r5, r5, #8	; 0x8
  5f8514:	e1a0e00f 	mov	lr, pc
  5f8518:	e59cf014 	ldr	pc, [ip, #20]
  5f851c:	e1a00006 	mov	r0, r6
  5f8520:	ebfd3ea8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f8524:	e1a00004 	mov	r0, r4
  5f8528:	e594c000 	ldr	ip, [r4]
  5f852c:	e1a01005 	mov	r1, r5
  5f8530:	e3a02004 	mov	r2, #4	; 0x4
  5f8534:	e3a03000 	mov	r3, #0	; 0x0
  5f8538:	e1a0e00f 	mov	lr, pc
  5f853c:	e59cf014 	ldr	pc, [ip, #20]
  5f8540:	e1a00005 	mov	r0, r5
  5f8544:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f8548:	eafd3e9e 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
