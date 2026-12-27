/* _ZN4Data14ActorTakeCover4readEP11IStreamBase
 * Data::ActorTakeCover::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14538
 * Address: 0x005f1658  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorTakeCover
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14538
 * Status: analysis listing
 */

005f1658 <_ZN4Data14ActorTakeCover4readEP11IStreamBase>:
  5f1658:	e92d4070 	push	{r4, r5, r6, lr}
  5f165c:	e2806004 	add	r6, r0, #4	; 0x4
  5f1660:	e1a04001 	mov	r4, r1
  5f1664:	e591c000 	ldr	ip, [r1]
  5f1668:	e1a05000 	mov	r5, r0
  5f166c:	e3a02004 	mov	r2, #4	; 0x4
  5f1670:	e3a03000 	mov	r3, #0	; 0x0
  5f1674:	e1a00001 	mov	r0, r1
  5f1678:	e1a01006 	mov	r1, r6
  5f167c:	e1a0e00f 	mov	lr, pc
  5f1680:	e59cf014 	ldr	pc, [ip, #20]
  5f1684:	e1a00006 	mov	r0, r6
  5f1688:	ebfd5a4e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f168c:	e1a00004 	mov	r0, r4
  5f1690:	e2851008 	add	r1, r5, #8	; 0x8
  5f1694:	e594c000 	ldr	ip, [r4]
  5f1698:	e3a02001 	mov	r2, #1	; 0x1
  5f169c:	e3a03000 	mov	r3, #0	; 0x0
  5f16a0:	e1a0e00f 	mov	lr, pc
  5f16a4:	e59cf014 	ldr	pc, [ip, #20]
  5f16a8:	e8bd8070 	pop	{r4, r5, r6, pc}
