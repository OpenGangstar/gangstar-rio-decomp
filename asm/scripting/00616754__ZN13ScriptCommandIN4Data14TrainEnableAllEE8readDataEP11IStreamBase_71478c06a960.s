/* _ZN13ScriptCommandIN4Data14TrainEnableAllEE8readDataEP11IStreamBase
 * ScriptCommand<Data::TrainEnableAll>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29288
 * Address: 0x00616754  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29288
 * Status: analysis listing
 */

00616754 <_ZN13ScriptCommandIN4Data14TrainEnableAllEE8readDataEP11IStreamBase>:
  616754:	e1a03001 	mov	r3, r1
  616758:	e3a02004 	mov	r2, #4	; 0x4
  61675c:	e92d4010 	push	{r4, lr}
  616760:	e280400c 	add	r4, r0, #12	; 0xc
  616764:	e593c000 	ldr	ip, [r3]
  616768:	e1a00001 	mov	r0, r1
  61676c:	e3a03000 	mov	r3, #0	; 0x0
  616770:	e1a01004 	mov	r1, r4
  616774:	e1a0e00f 	mov	lr, pc
  616778:	e59cf014 	ldr	pc, [ip, #20]
  61677c:	e1a00004 	mov	r0, r4
  616780:	e8bd4010 	pop	{r4, lr}
  616784:	eafcc60f 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
