/* _ZN4Data13ItemRemoveAll4readEP11IStreamBase
 * Data::ItemRemoveAll::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18422
 * Address: 0x005f32f8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ItemRemoveAll
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18422
 * Status: analysis listing
 */

005f32f8 <_ZN4Data13ItemRemoveAll4readEP11IStreamBase>:
  5f32f8:	e1a03001 	mov	r3, r1
  5f32fc:	e3a02004 	mov	r2, #4	; 0x4
  5f3300:	e92d4010 	push	{r4, lr}
  5f3304:	e2804004 	add	r4, r0, #4	; 0x4
  5f3308:	e593c000 	ldr	ip, [r3]
  5f330c:	e1a00001 	mov	r0, r1
  5f3310:	e3a03000 	mov	r3, #0	; 0x0
  5f3314:	e1a01004 	mov	r1, r4
  5f3318:	e1a0e00f 	mov	lr, pc
  5f331c:	e59cf014 	ldr	pc, [ip, #20]
  5f3320:	e1a00004 	mov	r0, r4
  5f3324:	e8bd4010 	pop	{r4, lr}
  5f3328:	eafd5326 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
