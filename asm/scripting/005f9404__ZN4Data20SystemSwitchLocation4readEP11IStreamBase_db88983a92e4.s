/* _ZN4Data20SystemSwitchLocation4readEP11IStreamBase
 * Data::SystemSwitchLocation::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33015
 * Address: 0x005f9404  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemSwitchLocation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33015
 * Status: analysis listing
 */

005f9404 <_ZN4Data20SystemSwitchLocation4readEP11IStreamBase>:
  5f9404:	e92d4070 	push	{r4, r5, r6, lr}
  5f9408:	e2806004 	add	r6, r0, #4	; 0x4
  5f940c:	e1a04001 	mov	r4, r1
  5f9410:	e591c000 	ldr	ip, [r1]
  5f9414:	e3a02004 	mov	r2, #4	; 0x4
  5f9418:	e3a03000 	mov	r3, #0	; 0x0
  5f941c:	e1a05000 	mov	r5, r0
  5f9420:	e1a00001 	mov	r0, r1
  5f9424:	e1a01006 	mov	r1, r6
  5f9428:	e2855008 	add	r5, r5, #8	; 0x8
  5f942c:	e1a0e00f 	mov	lr, pc
  5f9430:	e59cf014 	ldr	pc, [ip, #20]
  5f9434:	e1a00006 	mov	r0, r6
  5f9438:	ebfd3ae2 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f943c:	e1a00004 	mov	r0, r4
  5f9440:	e594c000 	ldr	ip, [r4]
  5f9444:	e1a01005 	mov	r1, r5
  5f9448:	e3a02004 	mov	r2, #4	; 0x4
  5f944c:	e3a03000 	mov	r3, #0	; 0x0
  5f9450:	e1a0e00f 	mov	lr, pc
  5f9454:	e59cf014 	ldr	pc, [ip, #20]
  5f9458:	e1a00005 	mov	r0, r5
  5f945c:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f9460:	eafd3ad8 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
