/* _ZN4Data15StoryRemAllFail4readEP11IStreamBase
 * Data::StoryRemAllFail::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26241
 * Address: 0x005f7284  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryRemAllFail
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26241
 * Status: analysis listing
 */

005f7284 <_ZN4Data15StoryRemAllFail4readEP11IStreamBase>:
  5f7284:	e1a03001 	mov	r3, r1
  5f7288:	e3a02004 	mov	r2, #4	; 0x4
  5f728c:	e92d4010 	push	{r4, lr}
  5f7290:	e2804004 	add	r4, r0, #4	; 0x4
  5f7294:	e593c000 	ldr	ip, [r3]
  5f7298:	e1a00001 	mov	r0, r1
  5f729c:	e3a03000 	mov	r3, #0	; 0x0
  5f72a0:	e1a01004 	mov	r1, r4
  5f72a4:	e1a0e00f 	mov	lr, pc
  5f72a8:	e59cf014 	ldr	pc, [ip, #20]
  5f72ac:	e1a00004 	mov	r0, r4
  5f72b0:	e8bd4010 	pop	{r4, lr}
  5f72b4:	eafd4343 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
