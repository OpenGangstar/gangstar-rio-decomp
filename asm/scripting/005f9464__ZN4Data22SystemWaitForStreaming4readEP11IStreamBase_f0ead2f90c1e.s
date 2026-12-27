/* _ZN4Data22SystemWaitForStreaming4readEP11IStreamBase
 * Data::SystemWaitForStreaming::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15813
 * Address: 0x005f9464  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemWaitForStreaming
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15813
 * Status: analysis listing
 */

005f9464 <_ZN4Data22SystemWaitForStreaming4readEP11IStreamBase>:
  5f9464:	e92d4070 	push	{r4, r5, r6, lr}
  5f9468:	e2806004 	add	r6, r0, #4	; 0x4
  5f946c:	e1a04001 	mov	r4, r1
  5f9470:	e591c000 	ldr	ip, [r1]
  5f9474:	e1a05000 	mov	r5, r0
  5f9478:	e3a02004 	mov	r2, #4	; 0x4
  5f947c:	e3a03000 	mov	r3, #0	; 0x0
  5f9480:	e1a00001 	mov	r0, r1
  5f9484:	e1a01006 	mov	r1, r6
  5f9488:	e1a0e00f 	mov	lr, pc
  5f948c:	e59cf014 	ldr	pc, [ip, #20]
  5f9490:	e1a00006 	mov	r0, r6
  5f9494:	ebfd3acb 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9498:	e1a00004 	mov	r0, r4
  5f949c:	e2851008 	add	r1, r5, #8	; 0x8
  5f94a0:	e594c000 	ldr	ip, [r4]
  5f94a4:	e3a02001 	mov	r2, #1	; 0x1
  5f94a8:	e3a03000 	mov	r3, #0	; 0x0
  5f94ac:	e1a0e00f 	mov	lr, pc
  5f94b0:	e59cf014 	ldr	pc, [ip, #20]
  5f94b4:	e8bd8070 	pop	{r4, r5, r6, pc}
