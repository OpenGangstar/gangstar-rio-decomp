/* _ZN13ScriptCommandIN4Data12TutorialHideEE8readDataEP11IStreamBase
 * ScriptCommand<Data::TutorialHide>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33769
 * Address: 0x006166f8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33769
 * Status: analysis listing
 */

006166f8 <_ZN13ScriptCommandIN4Data12TutorialHideEE8readDataEP11IStreamBase>:
  6166f8:	e1a03001 	mov	r3, r1
  6166fc:	e3a02004 	mov	r2, #4	; 0x4
  616700:	e92d4010 	push	{r4, lr}
  616704:	e280400c 	add	r4, r0, #12	; 0xc
  616708:	e593c000 	ldr	ip, [r3]
  61670c:	e1a00001 	mov	r0, r1
  616710:	e3a03000 	mov	r3, #0	; 0x0
  616714:	e1a01004 	mov	r1, r4
  616718:	e1a0e00f 	mov	lr, pc
  61671c:	e59cf014 	ldr	pc, [ip, #20]
  616720:	e1a00004 	mov	r0, r4
  616724:	e8bd4010 	pop	{r4, lr}
  616728:	eafcc626 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
