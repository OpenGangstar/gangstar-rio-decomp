/* _ZN4Data15ActorTurnToward4readEP11IStreamBase
 * Data::ActorTurnToward::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25463
 * Address: 0x005f16ac  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorTurnToward
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25463
 * Status: analysis listing
 */

005f16ac <_ZN4Data15ActorTurnToward4readEP11IStreamBase>:
  5f16ac:	e92d4070 	push	{r4, r5, r6, lr}
  5f16b0:	e2806004 	add	r6, r0, #4	; 0x4
  5f16b4:	e1a04001 	mov	r4, r1
  5f16b8:	e591c000 	ldr	ip, [r1]
  5f16bc:	e3a02004 	mov	r2, #4	; 0x4
  5f16c0:	e3a03000 	mov	r3, #0	; 0x0
  5f16c4:	e1a05000 	mov	r5, r0
  5f16c8:	e1a00001 	mov	r0, r1
  5f16cc:	e1a01006 	mov	r1, r6
  5f16d0:	e2855008 	add	r5, r5, #8	; 0x8
  5f16d4:	e1a0e00f 	mov	lr, pc
  5f16d8:	e59cf014 	ldr	pc, [ip, #20]
  5f16dc:	e1a00006 	mov	r0, r6
  5f16e0:	ebfd5a38 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f16e4:	e1a00004 	mov	r0, r4
  5f16e8:	e594c000 	ldr	ip, [r4]
  5f16ec:	e1a01005 	mov	r1, r5
  5f16f0:	e3a02004 	mov	r2, #4	; 0x4
  5f16f4:	e3a03000 	mov	r3, #0	; 0x0
  5f16f8:	e1a0e00f 	mov	lr, pc
  5f16fc:	e59cf014 	ldr	pc, [ip, #20]
  5f1700:	e1a00005 	mov	r0, r5
  5f1704:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f1708:	eafd5a2e 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
