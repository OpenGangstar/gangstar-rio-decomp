/* _ZN13ScriptCommandIN4Data17ActorRequestTokenEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorRequestToken>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21218
 * Address: 0x0061758c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21218
 * Status: analysis listing
 */

0061758c <_ZN13ScriptCommandIN4Data17ActorRequestTokenEE8readDataEP11IStreamBase>:
  61758c:	e1a03001 	mov	r3, r1
  617590:	e3a02004 	mov	r2, #4	; 0x4
  617594:	e92d4010 	push	{r4, lr}
  617598:	e280400c 	add	r4, r0, #12	; 0xc
  61759c:	e593c000 	ldr	ip, [r3]
  6175a0:	e1a00001 	mov	r0, r1
  6175a4:	e3a03000 	mov	r3, #0	; 0x0
  6175a8:	e1a01004 	mov	r1, r4
  6175ac:	e1a0e00f 	mov	lr, pc
  6175b0:	e59cf014 	ldr	pc, [ip, #20]
  6175b4:	e1a00004 	mov	r0, r4
  6175b8:	e8bd4010 	pop	{r4, lr}
  6175bc:	eafcc281 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
