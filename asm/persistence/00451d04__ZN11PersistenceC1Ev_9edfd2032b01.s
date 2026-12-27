/* _ZN11PersistenceC1Ev
 * Persistence::Persistence()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3128
 * Address: 0x00451d04  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 3128
 * Status: analysis listing
 */

00451d04 <_ZN11PersistenceC1Ev>:
  451d04:	e59f301c 	ldr	r3, [pc, #28]	; 451d28 <_ZN11PersistenceC1Ev+0x24>
  451d08:	e3a0c000 	mov	ip, #0	; 0x0
  451d0c:	e59f2018 	ldr	r2, [pc, #24]	; 451d2c <_ZN11PersistenceC1Ev+0x28>
  451d10:	e08f3003 	add	r3, pc, r3
  451d14:	e580c004 	str	ip, [r0, #4]
  451d18:	e7932002 	ldr	r2, [r3, r2]
  451d1c:	e2822008 	add	r2, r2, #8	; 0x8
  451d20:	e5802000 	str	r2, [r0]
  451d24:	e12fff1e 	bx	lr
  451d28:	00a33794 	.word	0x00a33794
  451d2c:	00003cf4 	.word	0x00003cf4
