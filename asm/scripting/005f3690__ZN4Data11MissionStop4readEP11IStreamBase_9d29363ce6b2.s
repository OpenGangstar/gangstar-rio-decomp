/* _ZN4Data11MissionStop4readEP11IStreamBase
 * Data::MissionStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26479
 * Address: 0x005f3690  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::MissionStop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26479
 * Status: analysis listing
 */

005f3690 <_ZN4Data11MissionStop4readEP11IStreamBase>:
  5f3690:	e92d4070 	push	{r4, r5, r6, lr}
  5f3694:	e2806004 	add	r6, r0, #4	; 0x4
  5f3698:	e1a04001 	mov	r4, r1
  5f369c:	e591c000 	ldr	ip, [r1]
  5f36a0:	e1a05000 	mov	r5, r0
  5f36a4:	e3a02004 	mov	r2, #4	; 0x4
  5f36a8:	e3a03000 	mov	r3, #0	; 0x0
  5f36ac:	e1a00001 	mov	r0, r1
  5f36b0:	e1a01006 	mov	r1, r6
  5f36b4:	e1a0e00f 	mov	lr, pc
  5f36b8:	e59cf014 	ldr	pc, [ip, #20]
  5f36bc:	e1a00006 	mov	r0, r6
  5f36c0:	ebfd5240 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f36c4:	e1a00004 	mov	r0, r4
  5f36c8:	e2851008 	add	r1, r5, #8	; 0x8
  5f36cc:	e594c000 	ldr	ip, [r4]
  5f36d0:	e3a02001 	mov	r2, #1	; 0x1
  5f36d4:	e3a03000 	mov	r3, #0	; 0x0
  5f36d8:	e1a0e00f 	mov	lr, pc
  5f36dc:	e59cf014 	ldr	pc, [ip, #20]
  5f36e0:	e8bd8070 	pop	{r4, r5, r6, pc}
