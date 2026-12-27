/* _ZN13ScriptCommandIN4Data21PlayerRestorePositionEE8readDataEP11IStreamBase
 * ScriptCommand<Data::PlayerRestorePosition>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29380
 * Address: 0x00616f64  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29380
 * Status: analysis listing
 */

00616f64 <_ZN13ScriptCommandIN4Data21PlayerRestorePositionEE8readDataEP11IStreamBase>:
  616f64:	e1a03001 	mov	r3, r1
  616f68:	e3a02004 	mov	r2, #4	; 0x4
  616f6c:	e92d4010 	push	{r4, lr}
  616f70:	e280400c 	add	r4, r0, #12	; 0xc
  616f74:	e593c000 	ldr	ip, [r3]
  616f78:	e1a00001 	mov	r0, r1
  616f7c:	e3a03000 	mov	r3, #0	; 0x0
  616f80:	e1a01004 	mov	r1, r4
  616f84:	e1a0e00f 	mov	lr, pc
  616f88:	e59cf014 	ldr	pc, [ip, #20]
  616f8c:	e1a00004 	mov	r0, r4
  616f90:	e8bd4010 	pop	{r4, lr}
  616f94:	eafcc40b 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
