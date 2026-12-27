/* _ZN11PersistenceC2Ev
 * Persistence::Persistence()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11385
 * Address: 0x00451cd8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 11385
 * Status: analysis listing
 */

00451cd8 <_ZN11PersistenceC2Ev>:
  451cd8:	e59f301c 	ldr	r3, [pc, #28]	; 451cfc <_ZN11PersistenceC2Ev+0x24>
  451cdc:	e3a0c000 	mov	ip, #0	; 0x0
  451ce0:	e59f2018 	ldr	r2, [pc, #24]	; 451d00 <_ZN11PersistenceC2Ev+0x28>
  451ce4:	e08f3003 	add	r3, pc, r3
  451ce8:	e580c004 	str	ip, [r0, #4]
  451cec:	e7932002 	ldr	r2, [r3, r2]
  451cf0:	e2822008 	add	r2, r2, #8	; 0x8
  451cf4:	e5802000 	str	r2, [r0]
  451cf8:	e12fff1e 	bx	lr
  451cfc:	00a337c0 	.word	0x00a337c0
  451d00:	00003cf4 	.word	0x00003cf4
