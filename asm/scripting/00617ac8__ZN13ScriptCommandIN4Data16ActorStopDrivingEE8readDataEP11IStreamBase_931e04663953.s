/* _ZN13ScriptCommandIN4Data16ActorStopDrivingEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorStopDriving>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19869
 * Address: 0x00617ac8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19869
 * Status: analysis listing
 */

00617ac8 <_ZN13ScriptCommandIN4Data16ActorStopDrivingEE8readDataEP11IStreamBase>:
  617ac8:	e1a03001 	mov	r3, r1
  617acc:	e3a02004 	mov	r2, #4	; 0x4
  617ad0:	e92d4010 	push	{r4, lr}
  617ad4:	e280400c 	add	r4, r0, #12	; 0xc
  617ad8:	e593c000 	ldr	ip, [r3]
  617adc:	e1a00001 	mov	r0, r1
  617ae0:	e3a03000 	mov	r3, #0	; 0x0
  617ae4:	e1a01004 	mov	r1, r4
  617ae8:	e1a0e00f 	mov	lr, pc
  617aec:	e59cf014 	ldr	pc, [ip, #20]
  617af0:	e1a00004 	mov	r0, r4
  617af4:	e8bd4010 	pop	{r4, lr}
  617af8:	eafcc132 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
