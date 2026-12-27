/* _ZN4Data17SystemActivateHud4readEP11IStreamBase
 * Data::SystemActivateHud::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7383
 * Address: 0x005f8708  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemActivateHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7383
 * Status: analysis listing
 */

005f8708 <_ZN4Data17SystemActivateHud4readEP11IStreamBase>:
  5f8708:	e92d4070 	push	{r4, r5, r6, lr}
  5f870c:	e2806004 	add	r6, r0, #4	; 0x4
  5f8710:	e1a04001 	mov	r4, r1
  5f8714:	e591c000 	ldr	ip, [r1]
  5f8718:	e1a05000 	mov	r5, r0
  5f871c:	e3a02004 	mov	r2, #4	; 0x4
  5f8720:	e3a03000 	mov	r3, #0	; 0x0
  5f8724:	e1a00001 	mov	r0, r1
  5f8728:	e1a01006 	mov	r1, r6
  5f872c:	e1a0e00f 	mov	lr, pc
  5f8730:	e59cf014 	ldr	pc, [ip, #20]
  5f8734:	e1a00006 	mov	r0, r6
  5f8738:	ebfd3e22 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f873c:	e1a00004 	mov	r0, r4
  5f8740:	e2851008 	add	r1, r5, #8	; 0x8
  5f8744:	e594c000 	ldr	ip, [r4]
  5f8748:	e3a02001 	mov	r2, #1	; 0x1
  5f874c:	e3a03000 	mov	r3, #0	; 0x0
  5f8750:	e1a0e00f 	mov	lr, pc
  5f8754:	e59cf014 	ldr	pc, [ip, #20]
  5f8758:	e8bd8070 	pop	{r4, r5, r6, pc}
