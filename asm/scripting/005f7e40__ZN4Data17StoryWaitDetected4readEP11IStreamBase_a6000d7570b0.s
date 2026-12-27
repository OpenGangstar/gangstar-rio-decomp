/* _ZN4Data17StoryWaitDetected4readEP11IStreamBase
 * Data::StoryWaitDetected::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31790
 * Address: 0x005f7e40  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitDetected
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31790
 * Status: analysis listing
 */

005f7e40 <_ZN4Data17StoryWaitDetected4readEP11IStreamBase>:
  5f7e40:	e1a03001 	mov	r3, r1
  5f7e44:	e3a02004 	mov	r2, #4	; 0x4
  5f7e48:	e92d4010 	push	{r4, lr}
  5f7e4c:	e2804004 	add	r4, r0, #4	; 0x4
  5f7e50:	e593c000 	ldr	ip, [r3]
  5f7e54:	e1a00001 	mov	r0, r1
  5f7e58:	e3a03000 	mov	r3, #0	; 0x0
  5f7e5c:	e1a01004 	mov	r1, r4
  5f7e60:	e1a0e00f 	mov	lr, pc
  5f7e64:	e59cf014 	ldr	pc, [ip, #20]
  5f7e68:	e1a00004 	mov	r0, r4
  5f7e6c:	e8bd4010 	pop	{r4, lr}
  5f7e70:	eafd4054 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
