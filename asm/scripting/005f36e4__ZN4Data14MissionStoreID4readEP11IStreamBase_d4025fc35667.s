/* _ZN4Data14MissionStoreID4readEP11IStreamBase
 * Data::MissionStoreID::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9450
 * Address: 0x005f36e4  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::MissionStoreID
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9450
 * Status: analysis listing
 */

005f36e4 <_ZN4Data14MissionStoreID4readEP11IStreamBase>:
  5f36e4:	e92d4070 	push	{r4, r5, r6, lr}
  5f36e8:	e2806004 	add	r6, r0, #4	; 0x4
  5f36ec:	e1a04001 	mov	r4, r1
  5f36f0:	e591c000 	ldr	ip, [r1]
  5f36f4:	e3a02004 	mov	r2, #4	; 0x4
  5f36f8:	e3a03000 	mov	r3, #0	; 0x0
  5f36fc:	e1a05000 	mov	r5, r0
  5f3700:	e1a00001 	mov	r0, r1
  5f3704:	e1a01006 	mov	r1, r6
  5f3708:	e2855008 	add	r5, r5, #8	; 0x8
  5f370c:	e1a0e00f 	mov	lr, pc
  5f3710:	e59cf014 	ldr	pc, [ip, #20]
  5f3714:	e1a00006 	mov	r0, r6
  5f3718:	ebfd522a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f371c:	e1a00004 	mov	r0, r4
  5f3720:	e594c000 	ldr	ip, [r4]
  5f3724:	e1a01005 	mov	r1, r5
  5f3728:	e3a02004 	mov	r2, #4	; 0x4
  5f372c:	e3a03000 	mov	r3, #0	; 0x0
  5f3730:	e1a0e00f 	mov	lr, pc
  5f3734:	e59cf014 	ldr	pc, [ip, #20]
  5f3738:	e1a00005 	mov	r0, r5
  5f373c:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f3740:	eafd5220 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
