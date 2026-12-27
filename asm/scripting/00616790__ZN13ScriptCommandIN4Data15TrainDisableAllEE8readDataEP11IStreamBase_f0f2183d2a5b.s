/* _ZN13ScriptCommandIN4Data15TrainDisableAllEE8readDataEP11IStreamBase
 * ScriptCommand<Data::TrainDisableAll>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29160
 * Address: 0x00616790  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29160
 * Status: analysis listing
 */

00616790 <_ZN13ScriptCommandIN4Data15TrainDisableAllEE8readDataEP11IStreamBase>:
  616790:	e1a03001 	mov	r3, r1
  616794:	e3a02004 	mov	r2, #4	; 0x4
  616798:	e92d4010 	push	{r4, lr}
  61679c:	e280400c 	add	r4, r0, #12	; 0xc
  6167a0:	e593c000 	ldr	ip, [r3]
  6167a4:	e1a00001 	mov	r0, r1
  6167a8:	e3a03000 	mov	r3, #0	; 0x0
  6167ac:	e1a01004 	mov	r1, r4
  6167b0:	e1a0e00f 	mov	lr, pc
  6167b4:	e59cf014 	ldr	pc, [ip, #20]
  6167b8:	e1a00004 	mov	r0, r4
  6167bc:	e8bd4010 	pop	{r4, lr}
  6167c0:	eafcc600 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
