/* _ZN13ScriptCommandIN4Data19PlayerStorePositionEE8readDataEP11IStreamBase
 * ScriptCommand<Data::PlayerStorePosition>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14006
 * Address: 0x00616fa0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14006
 * Status: analysis listing
 */

00616fa0 <_ZN13ScriptCommandIN4Data19PlayerStorePositionEE8readDataEP11IStreamBase>:
  616fa0:	e1a03001 	mov	r3, r1
  616fa4:	e3a02004 	mov	r2, #4	; 0x4
  616fa8:	e92d4010 	push	{r4, lr}
  616fac:	e280400c 	add	r4, r0, #12	; 0xc
  616fb0:	e593c000 	ldr	ip, [r3]
  616fb4:	e1a00001 	mov	r0, r1
  616fb8:	e3a03000 	mov	r3, #0	; 0x0
  616fbc:	e1a01004 	mov	r1, r4
  616fc0:	e1a0e00f 	mov	lr, pc
  616fc4:	e59cf014 	ldr	pc, [ip, #20]
  616fc8:	e1a00004 	mov	r0, r4
  616fcc:	e8bd4010 	pop	{r4, lr}
  616fd0:	eafcc3fc 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
