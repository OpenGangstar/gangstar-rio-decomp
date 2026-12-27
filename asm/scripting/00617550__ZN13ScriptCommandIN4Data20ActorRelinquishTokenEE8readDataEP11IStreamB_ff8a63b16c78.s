/* _ZN13ScriptCommandIN4Data20ActorRelinquishTokenEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorRelinquishToken>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28062
 * Address: 0x00617550  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28062
 * Status: analysis listing
 */

00617550 <_ZN13ScriptCommandIN4Data20ActorRelinquishTokenEE8readDataEP11IStreamBase>:
  617550:	e1a03001 	mov	r3, r1
  617554:	e3a02004 	mov	r2, #4	; 0x4
  617558:	e92d4010 	push	{r4, lr}
  61755c:	e280400c 	add	r4, r0, #12	; 0xc
  617560:	e593c000 	ldr	ip, [r3]
  617564:	e1a00001 	mov	r0, r1
  617568:	e3a03000 	mov	r3, #0	; 0x0
  61756c:	e1a01004 	mov	r1, r4
  617570:	e1a0e00f 	mov	lr, pc
  617574:	e59cf014 	ldr	pc, [ip, #20]
  617578:	e1a00004 	mov	r0, r4
  61757c:	e8bd4010 	pop	{r4, lr}
  617580:	eafcc290 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
