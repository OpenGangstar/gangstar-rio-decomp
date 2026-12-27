/* _ZN13ScriptCommandIN4Data3BerEE8readDataEP11IStreamBase
 * ScriptCommand<Data::Ber>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14564
 * Address: 0x0061663c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14564
 * Status: analysis listing
 */

0061663c <_ZN13ScriptCommandIN4Data3BerEE8readDataEP11IStreamBase>:
  61663c:	e1a03001 	mov	r3, r1
  616640:	e3a02004 	mov	r2, #4	; 0x4
  616644:	e92d4010 	push	{r4, lr}
  616648:	e280400c 	add	r4, r0, #12	; 0xc
  61664c:	e593c000 	ldr	ip, [r3]
  616650:	e1a00001 	mov	r0, r1
  616654:	e3a03000 	mov	r3, #0	; 0x0
  616658:	e1a01004 	mov	r1, r4
  61665c:	e1a0e00f 	mov	lr, pc
  616660:	e59cf014 	ldr	pc, [ip, #20]
  616664:	e1a00004 	mov	r0, r4
  616668:	e8bd4010 	pop	{r4, lr}
  61666c:	eafcc655 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
