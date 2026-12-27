/* _ZN4Data17SystemSpawnEnable4readEP11IStreamBase
 * Data::SystemSpawnEnable::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35001
 * Address: 0x005f9200  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemSpawnEnable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35001
 * Status: analysis listing
 */

005f9200 <_ZN4Data17SystemSpawnEnable4readEP11IStreamBase>:
  5f9200:	e92d4070 	push	{r4, r5, r6, lr}
  5f9204:	e2806004 	add	r6, r0, #4	; 0x4
  5f9208:	e1a04001 	mov	r4, r1
  5f920c:	e591c000 	ldr	ip, [r1]
  5f9210:	e1a05000 	mov	r5, r0
  5f9214:	e3a02004 	mov	r2, #4	; 0x4
  5f9218:	e3a03000 	mov	r3, #0	; 0x0
  5f921c:	e1a00001 	mov	r0, r1
  5f9220:	e1a01006 	mov	r1, r6
  5f9224:	e1a0e00f 	mov	lr, pc
  5f9228:	e59cf014 	ldr	pc, [ip, #20]
  5f922c:	e1a00006 	mov	r0, r6
  5f9230:	ebfd3b64 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9234:	e1a00004 	mov	r0, r4
  5f9238:	e2851008 	add	r1, r5, #8	; 0x8
  5f923c:	e594c000 	ldr	ip, [r4]
  5f9240:	e3a02001 	mov	r2, #1	; 0x1
  5f9244:	e3a03000 	mov	r3, #0	; 0x0
  5f9248:	e1a0e00f 	mov	lr, pc
  5f924c:	e59cf014 	ldr	pc, [ip, #20]
  5f9250:	e8bd8070 	pop	{r4, r5, r6, pc}
