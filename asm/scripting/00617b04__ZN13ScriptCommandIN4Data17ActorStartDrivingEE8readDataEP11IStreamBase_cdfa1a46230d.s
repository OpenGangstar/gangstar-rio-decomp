/* _ZN13ScriptCommandIN4Data17ActorStartDrivingEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorStartDriving>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35692
 * Address: 0x00617b04  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35692
 * Status: analysis listing
 */

00617b04 <_ZN13ScriptCommandIN4Data17ActorStartDrivingEE8readDataEP11IStreamBase>:
  617b04:	e1a03001 	mov	r3, r1
  617b08:	e3a02004 	mov	r2, #4	; 0x4
  617b0c:	e92d4010 	push	{r4, lr}
  617b10:	e280400c 	add	r4, r0, #12	; 0xc
  617b14:	e593c000 	ldr	ip, [r3]
  617b18:	e1a00001 	mov	r0, r1
  617b1c:	e3a03000 	mov	r3, #0	; 0x0
  617b20:	e1a01004 	mov	r1, r4
  617b24:	e1a0e00f 	mov	lr, pc
  617b28:	e59cf014 	ldr	pc, [ip, #20]
  617b2c:	e1a00004 	mov	r0, r4
  617b30:	e8bd4010 	pop	{r4, lr}
  617b34:	eafcc123 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
