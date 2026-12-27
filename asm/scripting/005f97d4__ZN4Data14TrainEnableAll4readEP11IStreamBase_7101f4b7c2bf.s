/* _ZN4Data14TrainEnableAll4readEP11IStreamBase
 * Data::TrainEnableAll::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2972
 * Address: 0x005f97d4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::TrainEnableAll
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2972
 * Status: analysis listing
 */

005f97d4 <_ZN4Data14TrainEnableAll4readEP11IStreamBase>:
  5f97d4:	e1a03001 	mov	r3, r1
  5f97d8:	e3a02004 	mov	r2, #4	; 0x4
  5f97dc:	e92d4010 	push	{r4, lr}
  5f97e0:	e2804004 	add	r4, r0, #4	; 0x4
  5f97e4:	e593c000 	ldr	ip, [r3]
  5f97e8:	e1a00001 	mov	r0, r1
  5f97ec:	e3a03000 	mov	r3, #0	; 0x0
  5f97f0:	e1a01004 	mov	r1, r4
  5f97f4:	e1a0e00f 	mov	lr, pc
  5f97f8:	e59cf014 	ldr	pc, [ip, #20]
  5f97fc:	e1a00004 	mov	r0, r4
  5f9800:	e8bd4010 	pop	{r4, lr}
  5f9804:	eafd39ef 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
