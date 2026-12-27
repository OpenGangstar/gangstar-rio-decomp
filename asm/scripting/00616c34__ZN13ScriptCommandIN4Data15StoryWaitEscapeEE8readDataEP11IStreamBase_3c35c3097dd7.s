/* _ZN13ScriptCommandIN4Data15StoryWaitEscapeEE8readDataEP11IStreamBase
 * ScriptCommand<Data::StoryWaitEscape>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28516
 * Address: 0x00616c34  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28516
 * Status: analysis listing
 */

00616c34 <_ZN13ScriptCommandIN4Data15StoryWaitEscapeEE8readDataEP11IStreamBase>:
  616c34:	e1a03001 	mov	r3, r1
  616c38:	e3a02004 	mov	r2, #4	; 0x4
  616c3c:	e92d4010 	push	{r4, lr}
  616c40:	e280400c 	add	r4, r0, #12	; 0xc
  616c44:	e593c000 	ldr	ip, [r3]
  616c48:	e1a00001 	mov	r0, r1
  616c4c:	e3a03000 	mov	r3, #0	; 0x0
  616c50:	e1a01004 	mov	r1, r4
  616c54:	e1a0e00f 	mov	lr, pc
  616c58:	e59cf014 	ldr	pc, [ip, #20]
  616c5c:	e1a00004 	mov	r0, r4
  616c60:	e8bd4010 	pop	{r4, lr}
  616c64:	eafcc4d7 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
