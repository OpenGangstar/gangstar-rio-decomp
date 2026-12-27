/* _ZNK7Mission21isCurrentExtraMissionEv
 * Mission::isCurrentExtraMission() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21371
 * Address: 0x005ccfec  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 21371
 * Status: analysis listing
 */

005ccfec <_ZNK7Mission21isCurrentExtraMissionEv>:
  5ccfec:	e5903014 	ldr	r3, [r0, #20]
  5ccff0:	e3530000 	cmp	r3, #0	; 0x0
  5ccff4:	b3a00000 	movlt	r0, #0	; 0x0
  5ccff8:	b12fff1e 	bxlt	lr
  5ccffc:	e5902070 	ldr	r2, [r0, #112]
  5cd000:	e7923103 	ldr	r3, [r2, r3, lsl #2]
  5cd004:	e593001c 	ldr	r0, [r3, #28]
  5cd008:	e3500004 	cmp	r0, #4	; 0x4
  5cd00c:	13a00000 	movne	r0, #0	; 0x0
  5cd010:	03a00001 	moveq	r0, #1	; 0x1
  5cd014:	e12fff1e 	bx	lr
