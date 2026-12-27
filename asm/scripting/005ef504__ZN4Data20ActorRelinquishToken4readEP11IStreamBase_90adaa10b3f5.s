/* _ZN4Data20ActorRelinquishToken4readEP11IStreamBase
 * Data::ActorRelinquishToken::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26107
 * Address: 0x005ef504  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorRelinquishToken
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26107
 * Status: analysis listing
 */

005ef504 <_ZN4Data20ActorRelinquishToken4readEP11IStreamBase>:
  5ef504:	e1a03001 	mov	r3, r1
  5ef508:	e3a02004 	mov	r2, #4	; 0x4
  5ef50c:	e92d4010 	push	{r4, lr}
  5ef510:	e2804004 	add	r4, r0, #4	; 0x4
  5ef514:	e593c000 	ldr	ip, [r3]
  5ef518:	e1a00001 	mov	r0, r1
  5ef51c:	e3a03000 	mov	r3, #0	; 0x0
  5ef520:	e1a01004 	mov	r1, r4
  5ef524:	e1a0e00f 	mov	lr, pc
  5ef528:	e59cf014 	ldr	pc, [ip, #20]
  5ef52c:	e1a00004 	mov	r0, r4
  5ef530:	e8bd4010 	pop	{r4, lr}
  5ef534:	eafd62a3 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
