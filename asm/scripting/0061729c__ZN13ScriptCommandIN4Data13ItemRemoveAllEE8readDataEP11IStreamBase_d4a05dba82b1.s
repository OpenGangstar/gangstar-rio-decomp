/* _ZN13ScriptCommandIN4Data13ItemRemoveAllEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ItemRemoveAll>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28850
 * Address: 0x0061729c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28850
 * Status: analysis listing
 */

0061729c <_ZN13ScriptCommandIN4Data13ItemRemoveAllEE8readDataEP11IStreamBase>:
  61729c:	e1a03001 	mov	r3, r1
  6172a0:	e3a02004 	mov	r2, #4	; 0x4
  6172a4:	e92d4010 	push	{r4, lr}
  6172a8:	e280400c 	add	r4, r0, #12	; 0xc
  6172ac:	e593c000 	ldr	ip, [r3]
  6172b0:	e1a00001 	mov	r0, r1
  6172b4:	e3a03000 	mov	r3, #0	; 0x0
  6172b8:	e1a01004 	mov	r1, r4
  6172bc:	e1a0e00f 	mov	lr, pc
  6172c0:	e59cf014 	ldr	pc, [ip, #20]
  6172c4:	e1a00004 	mov	r0, r4
  6172c8:	e8bd4010 	pop	{r4, lr}
  6172cc:	eafcc33d 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
