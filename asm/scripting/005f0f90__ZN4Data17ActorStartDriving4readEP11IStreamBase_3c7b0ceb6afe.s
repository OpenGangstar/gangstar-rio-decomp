/* _ZN4Data17ActorStartDriving4readEP11IStreamBase
 * Data::ActorStartDriving::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33295
 * Address: 0x005f0f90  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorStartDriving
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33295
 * Status: analysis listing
 */

005f0f90 <_ZN4Data17ActorStartDriving4readEP11IStreamBase>:
  5f0f90:	e1a03001 	mov	r3, r1
  5f0f94:	e3a02004 	mov	r2, #4	; 0x4
  5f0f98:	e92d4010 	push	{r4, lr}
  5f0f9c:	e2804004 	add	r4, r0, #4	; 0x4
  5f0fa0:	e593c000 	ldr	ip, [r3]
  5f0fa4:	e1a00001 	mov	r0, r1
  5f0fa8:	e3a03000 	mov	r3, #0	; 0x0
  5f0fac:	e1a01004 	mov	r1, r4
  5f0fb0:	e1a0e00f 	mov	lr, pc
  5f0fb4:	e59cf014 	ldr	pc, [ip, #20]
  5f0fb8:	e1a00004 	mov	r0, r4
  5f0fbc:	e8bd4010 	pop	{r4, lr}
  5f0fc0:	eafd5c00 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
