/* _ZN4Data26StoryEnableWantedForActors4readEP11IStreamBase
 * Data::StoryEnableWantedForActors::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3758
 * Address: 0x005f7034  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryEnableWantedForActors
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3758
 * Status: analysis listing
 */

005f7034 <_ZN4Data26StoryEnableWantedForActors4readEP11IStreamBase>:
  5f7034:	e92d4070 	push	{r4, r5, r6, lr}
  5f7038:	e2806004 	add	r6, r0, #4	; 0x4
  5f703c:	e1a04001 	mov	r4, r1
  5f7040:	e591c000 	ldr	ip, [r1]
  5f7044:	e1a05000 	mov	r5, r0
  5f7048:	e3a02004 	mov	r2, #4	; 0x4
  5f704c:	e3a03000 	mov	r3, #0	; 0x0
  5f7050:	e1a00001 	mov	r0, r1
  5f7054:	e1a01006 	mov	r1, r6
  5f7058:	e1a0e00f 	mov	lr, pc
  5f705c:	e59cf014 	ldr	pc, [ip, #20]
  5f7060:	e1a00006 	mov	r0, r6
  5f7064:	ebfd43d7 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f7068:	e1a00004 	mov	r0, r4
  5f706c:	e2851008 	add	r1, r5, #8	; 0x8
  5f7070:	e594c000 	ldr	ip, [r4]
  5f7074:	e3a02001 	mov	r2, #1	; 0x1
  5f7078:	e3a03000 	mov	r3, #0	; 0x0
  5f707c:	e1a0e00f 	mov	lr, pc
  5f7080:	e59cf014 	ldr	pc, [ip, #20]
  5f7084:	e8bd8070 	pop	{r4, r5, r6, pc}
