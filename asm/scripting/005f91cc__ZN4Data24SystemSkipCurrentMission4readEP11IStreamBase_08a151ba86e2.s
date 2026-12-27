/* _ZN4Data24SystemSkipCurrentMission4readEP11IStreamBase
 * Data::SystemSkipCurrentMission::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35561
 * Address: 0x005f91cc  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemSkipCurrentMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35561
 * Status: analysis listing
 */

005f91cc <_ZN4Data24SystemSkipCurrentMission4readEP11IStreamBase>:
  5f91cc:	e1a03001 	mov	r3, r1
  5f91d0:	e3a02004 	mov	r2, #4	; 0x4
  5f91d4:	e92d4010 	push	{r4, lr}
  5f91d8:	e2804004 	add	r4, r0, #4	; 0x4
  5f91dc:	e593c000 	ldr	ip, [r3]
  5f91e0:	e1a00001 	mov	r0, r1
  5f91e4:	e3a03000 	mov	r3, #0	; 0x0
  5f91e8:	e1a01004 	mov	r1, r4
  5f91ec:	e1a0e00f 	mov	lr, pc
  5f91f0:	e59cf014 	ldr	pc, [ip, #20]
  5f91f4:	e1a00004 	mov	r0, r4
  5f91f8:	e8bd4010 	pop	{r4, lr}
  5f91fc:	eafd3b71 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
