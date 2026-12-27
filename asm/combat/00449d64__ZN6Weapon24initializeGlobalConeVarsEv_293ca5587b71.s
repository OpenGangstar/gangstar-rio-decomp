/* _ZN6Weapon24initializeGlobalConeVarsEv
 * Weapon::initializeGlobalConeVars()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36344
 * Address: 0x00449d64  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36344
 * Status: analysis listing
 */

00449d64 <_ZN6Weapon24initializeGlobalConeVarsEv>:
  449d64:	edd07a2c 	flds	s15, [r0, #176]
  449d68:	eefd7ae7 	ftosizs	s15, s15
  449d6c:	e59f301c 	ldr	r3, [pc, #28]	; 449d90 <_ZN6Weapon24initializeGlobalConeVarsEv+0x2c>
  449d70:	e79f3003 	ldr	r3, [pc, r3]
  449d74:	edc37a00 	fsts	s15, [r3]
  449d78:	edd07a2b 	flds	s15, [r0, #172]
  449d7c:	eefd7ae7 	ftosizs	s15, s15
  449d80:	e59f300c 	ldr	r3, [pc, #12]	; 449d94 <_ZN6Weapon24initializeGlobalConeVarsEv+0x30>
  449d84:	e79f3003 	ldr	r3, [pc, r3]
  449d88:	edc37a00 	fsts	s15, [r3]
  449d8c:	e12fff1e 	bx	lr
  449d90:	00a3f158 	.word	0x00a3f158
  449d94:	00a3fe48 	.word	0x00a3fe48
