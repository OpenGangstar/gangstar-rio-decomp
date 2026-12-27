/* _ZN13ScriptCommandIN4Data16ScriptRewindStopEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ScriptRewindStop>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10405
 * Address: 0x00616d4c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10405
 * Status: analysis listing
 */

00616d4c <_ZN13ScriptCommandIN4Data16ScriptRewindStopEE8readDataEP11IStreamBase>:
  616d4c:	e1a03001 	mov	r3, r1
  616d50:	e3a02004 	mov	r2, #4	; 0x4
  616d54:	e92d4010 	push	{r4, lr}
  616d58:	e280400c 	add	r4, r0, #12	; 0xc
  616d5c:	e593c000 	ldr	ip, [r3]
  616d60:	e1a00001 	mov	r0, r1
  616d64:	e3a03000 	mov	r3, #0	; 0x0
  616d68:	e1a01004 	mov	r1, r4
  616d6c:	e1a0e00f 	mov	lr, pc
  616d70:	e59cf014 	ldr	pc, [ip, #20]
  616d74:	e1a00004 	mov	r0, r4
  616d78:	e8bd4010 	pop	{r4, lr}
  616d7c:	eafcc491 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
