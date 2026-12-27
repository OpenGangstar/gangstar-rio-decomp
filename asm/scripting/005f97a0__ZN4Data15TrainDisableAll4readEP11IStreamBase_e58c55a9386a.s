/* _ZN4Data15TrainDisableAll4readEP11IStreamBase
 * Data::TrainDisableAll::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 654
 * Address: 0x005f97a0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::TrainDisableAll
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 654
 * Status: analysis listing
 */

005f97a0 <_ZN4Data15TrainDisableAll4readEP11IStreamBase>:
  5f97a0:	e1a03001 	mov	r3, r1
  5f97a4:	e3a02004 	mov	r2, #4	; 0x4
  5f97a8:	e92d4010 	push	{r4, lr}
  5f97ac:	e2804004 	add	r4, r0, #4	; 0x4
  5f97b0:	e593c000 	ldr	ip, [r3]
  5f97b4:	e1a00001 	mov	r0, r1
  5f97b8:	e3a03000 	mov	r3, #0	; 0x0
  5f97bc:	e1a01004 	mov	r1, r4
  5f97c0:	e1a0e00f 	mov	lr, pc
  5f97c4:	e59cf014 	ldr	pc, [ip, #20]
  5f97c8:	e1a00004 	mov	r0, r4
  5f97cc:	e8bd4010 	pop	{r4, lr}
  5f97d0:	eafd39fc 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
