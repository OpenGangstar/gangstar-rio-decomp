/* _ZN13ScriptCommandIN4Data15StoryRemAllFailEE8readDataEP11IStreamBase
 * ScriptCommand<Data::StoryRemAllFail>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16559
 * Address: 0x00616c80  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16559
 * Status: analysis listing
 */

00616c80 <_ZN13ScriptCommandIN4Data15StoryRemAllFailEE8readDataEP11IStreamBase>:
  616c80:	e1a03001 	mov	r3, r1
  616c84:	e3a02004 	mov	r2, #4	; 0x4
  616c88:	e92d4010 	push	{r4, lr}
  616c8c:	e280400c 	add	r4, r0, #12	; 0xc
  616c90:	e593c000 	ldr	ip, [r3]
  616c94:	e1a00001 	mov	r0, r1
  616c98:	e3a03000 	mov	r3, #0	; 0x0
  616c9c:	e1a01004 	mov	r1, r4
  616ca0:	e1a0e00f 	mov	lr, pc
  616ca4:	e59cf014 	ldr	pc, [ip, #20]
  616ca8:	e1a00004 	mov	r0, r4
  616cac:	e8bd4010 	pop	{r4, lr}
  616cb0:	eafcc4c4 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
