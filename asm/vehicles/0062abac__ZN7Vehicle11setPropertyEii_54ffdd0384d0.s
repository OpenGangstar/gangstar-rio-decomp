/* _ZN7Vehicle11setPropertyEii
 * Vehicle::setProperty(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13367
 * Address: 0x0062abac  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13367
 * Status: analysis listing
 */

0062abac <_ZN7Vehicle11setPropertyEii>:
  62abac:	e351003f 	cmp	r1, #63	; 0x3f
  62abb0:	0a000008 	beq	62abd8 <_ZN7Vehicle11setPropertyEii+0x2c>
  62abb4:	e35100a3 	cmp	r1, #163	; 0xa3
  62abb8:	112fff1e 	bxne	lr
  62abbc:	e5d037d8 	ldrb	r3, [r0, #2008]
  62abc0:	e3530000 	cmp	r3, #0	; 0x0
  62abc4:	012fff1e 	bxeq	lr
  62abc8:	e2522000 	subs	r2, r2, #0	; 0x0
  62abcc:	13a02001 	movne	r2, #1	; 0x1
  62abd0:	e5c027d9 	strb	r2, [r0, #2009]
  62abd4:	e12fff1e 	bx	lr
  62abd8:	e5903518 	ldr	r3, [r0, #1304]
  62abdc:	e3520000 	cmp	r2, #0	; 0x0
  62abe0:	13833302 	orrne	r3, r3, #134217728	; 0x8000000
  62abe4:	03c33302 	biceq	r3, r3, #134217728	; 0x8000000
  62abe8:	e5803518 	str	r3, [r0, #1304]
  62abec:	e12fff1e 	bx	lr
