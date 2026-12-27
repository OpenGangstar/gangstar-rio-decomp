/* _ZN4Data11PlayerUnbuy4readEP11IStreamBase
 * Data::PlayerUnbuy::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9004
 * Address: 0x005f62ac  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerUnbuy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9004
 * Status: analysis listing
 */

005f62ac <_ZN4Data11PlayerUnbuy4readEP11IStreamBase>:
  5f62ac:	e92d4070 	push	{r4, r5, r6, lr}
  5f62b0:	e2806004 	add	r6, r0, #4	; 0x4
  5f62b4:	e1a04001 	mov	r4, r1
  5f62b8:	e591c000 	ldr	ip, [r1]
  5f62bc:	e3a02004 	mov	r2, #4	; 0x4
  5f62c0:	e3a03000 	mov	r3, #0	; 0x0
  5f62c4:	e1a05000 	mov	r5, r0
  5f62c8:	e1a00001 	mov	r0, r1
  5f62cc:	e1a01006 	mov	r1, r6
  5f62d0:	e2855008 	add	r5, r5, #8	; 0x8
  5f62d4:	e1a0e00f 	mov	lr, pc
  5f62d8:	e59cf014 	ldr	pc, [ip, #20]
  5f62dc:	e1a00006 	mov	r0, r6
  5f62e0:	ebfd4738 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f62e4:	e1a00004 	mov	r0, r4
  5f62e8:	e594c000 	ldr	ip, [r4]
  5f62ec:	e1a01005 	mov	r1, r5
  5f62f0:	e3a02004 	mov	r2, #4	; 0x4
  5f62f4:	e3a03000 	mov	r3, #0	; 0x0
  5f62f8:	e1a0e00f 	mov	lr, pc
  5f62fc:	e59cf014 	ldr	pc, [ip, #20]
  5f6300:	e1a00005 	mov	r0, r5
  5f6304:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f6308:	eafd472e 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
