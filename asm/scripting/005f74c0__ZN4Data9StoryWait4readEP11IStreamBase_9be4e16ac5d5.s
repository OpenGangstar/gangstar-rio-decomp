/* _ZN4Data9StoryWait4readEP11IStreamBase
 * Data::StoryWait::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36229
 * Address: 0x005f74c0  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWait
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36229
 * Status: analysis listing
 */

005f74c0 <_ZN4Data9StoryWait4readEP11IStreamBase>:
  5f74c0:	e92d4070 	push	{r4, r5, r6, lr}
  5f74c4:	e2806004 	add	r6, r0, #4	; 0x4
  5f74c8:	e1a04001 	mov	r4, r1
  5f74cc:	e591c000 	ldr	ip, [r1]
  5f74d0:	e3a02004 	mov	r2, #4	; 0x4
  5f74d4:	e3a03000 	mov	r3, #0	; 0x0
  5f74d8:	e1a05000 	mov	r5, r0
  5f74dc:	e1a00001 	mov	r0, r1
  5f74e0:	e1a01006 	mov	r1, r6
  5f74e4:	e2855008 	add	r5, r5, #8	; 0x8
  5f74e8:	e1a0e00f 	mov	lr, pc
  5f74ec:	e59cf014 	ldr	pc, [ip, #20]
  5f74f0:	e1a00006 	mov	r0, r6
  5f74f4:	ebfd42b3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f74f8:	e1a00004 	mov	r0, r4
  5f74fc:	e594c000 	ldr	ip, [r4]
  5f7500:	e1a01005 	mov	r1, r5
  5f7504:	e3a02004 	mov	r2, #4	; 0x4
  5f7508:	e3a03000 	mov	r3, #0	; 0x0
  5f750c:	e1a0e00f 	mov	lr, pc
  5f7510:	e59cf014 	ldr	pc, [ip, #20]
  5f7514:	e1a00005 	mov	r0, r5
  5f7518:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f751c:	eafd42a9 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
