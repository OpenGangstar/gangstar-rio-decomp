/* _ZN4Data16ActorStopDriving4readEP11IStreamBase
 * Data::ActorStopDriving::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33321
 * Address: 0x005f139c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorStopDriving
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33321
 * Status: analysis listing
 */

005f139c <_ZN4Data16ActorStopDriving4readEP11IStreamBase>:
  5f139c:	e1a03001 	mov	r3, r1
  5f13a0:	e3a02004 	mov	r2, #4	; 0x4
  5f13a4:	e92d4010 	push	{r4, lr}
  5f13a8:	e2804004 	add	r4, r0, #4	; 0x4
  5f13ac:	e593c000 	ldr	ip, [r3]
  5f13b0:	e1a00001 	mov	r0, r1
  5f13b4:	e3a03000 	mov	r3, #0	; 0x0
  5f13b8:	e1a01004 	mov	r1, r4
  5f13bc:	e1a0e00f 	mov	lr, pc
  5f13c0:	e59cf014 	ldr	pc, [ip, #20]
  5f13c4:	e1a00004 	mov	r0, r4
  5f13c8:	e8bd4010 	pop	{r4, lr}
  5f13cc:	eafd5afd 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
