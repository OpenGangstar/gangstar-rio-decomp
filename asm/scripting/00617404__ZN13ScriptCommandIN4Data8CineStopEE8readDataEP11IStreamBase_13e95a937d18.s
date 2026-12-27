/* _ZN13ScriptCommandIN4Data8CineStopEE8readDataEP11IStreamBase
 * ScriptCommand<Data::CineStop>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23613
 * Address: 0x00617404  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23613
 * Status: analysis listing
 */

00617404 <_ZN13ScriptCommandIN4Data8CineStopEE8readDataEP11IStreamBase>:
  617404:	e1a03001 	mov	r3, r1
  617408:	e3a02004 	mov	r2, #4	; 0x4
  61740c:	e92d4010 	push	{r4, lr}
  617410:	e280400c 	add	r4, r0, #12	; 0xc
  617414:	e593c000 	ldr	ip, [r3]
  617418:	e1a00001 	mov	r0, r1
  61741c:	e3a03000 	mov	r3, #0	; 0x0
  617420:	e1a01004 	mov	r1, r4
  617424:	e1a0e00f 	mov	lr, pc
  617428:	e59cf014 	ldr	pc, [ip, #20]
  61742c:	e1a00004 	mov	r0, r4
  617430:	e8bd4010 	pop	{r4, lr}
  617434:	eafcc2e3 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
