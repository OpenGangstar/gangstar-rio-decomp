/* _ZN4Data18VehicleEnableRadio4readEP11IStreamBase
 * Data::VehicleEnableRadio::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23820
 * Address: 0x005fa0cc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::VehicleEnableRadio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23820
 * Status: analysis listing
 */

005fa0cc <_ZN4Data18VehicleEnableRadio4readEP11IStreamBase>:
  5fa0cc:	e92d4070 	push	{r4, r5, r6, lr}
  5fa0d0:	e2806004 	add	r6, r0, #4	; 0x4
  5fa0d4:	e1a04001 	mov	r4, r1
  5fa0d8:	e591c000 	ldr	ip, [r1]
  5fa0dc:	e1a05000 	mov	r5, r0
  5fa0e0:	e3a02004 	mov	r2, #4	; 0x4
  5fa0e4:	e3a03000 	mov	r3, #0	; 0x0
  5fa0e8:	e1a00001 	mov	r0, r1
  5fa0ec:	e1a01006 	mov	r1, r6
  5fa0f0:	e1a0e00f 	mov	lr, pc
  5fa0f4:	e59cf014 	ldr	pc, [ip, #20]
  5fa0f8:	e1a00006 	mov	r0, r6
  5fa0fc:	ebfd37b1 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5fa100:	e1a00004 	mov	r0, r4
  5fa104:	e2851008 	add	r1, r5, #8	; 0x8
  5fa108:	e594c000 	ldr	ip, [r4]
  5fa10c:	e3a02001 	mov	r2, #1	; 0x1
  5fa110:	e3a03000 	mov	r3, #0	; 0x0
  5fa114:	e1a0e00f 	mov	lr, pc
  5fa118:	e59cf014 	ldr	pc, [ip, #20]
  5fa11c:	e8bd8070 	pop	{r4, r5, r6, pc}
