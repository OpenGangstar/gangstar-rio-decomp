/* _ZN4Data12TutorialHide4readEP11IStreamBase
 * Data::TutorialHide::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6824
 * Address: 0x005f9980  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::TutorialHide
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6824
 * Status: analysis listing
 */

005f9980 <_ZN4Data12TutorialHide4readEP11IStreamBase>:
  5f9980:	e1a03001 	mov	r3, r1
  5f9984:	e3a02004 	mov	r2, #4	; 0x4
  5f9988:	e92d4010 	push	{r4, lr}
  5f998c:	e2804004 	add	r4, r0, #4	; 0x4
  5f9990:	e593c000 	ldr	ip, [r3]
  5f9994:	e1a00001 	mov	r0, r1
  5f9998:	e3a03000 	mov	r3, #0	; 0x0
  5f999c:	e1a01004 	mov	r1, r4
  5f99a0:	e1a0e00f 	mov	lr, pc
  5f99a4:	e59cf014 	ldr	pc, [ip, #20]
  5f99a8:	e1a00004 	mov	r0, r4
  5f99ac:	e8bd4010 	pop	{r4, lr}
  5f99b0:	eafd3984 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
