/* _ZN9EngineCar7SetPathEP4Path
 * EngineCar::SetPath(Path*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15440
 * Address: 0x004fb90c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15440
 * Status: analysis listing
 */

004fb90c <_ZN9EngineCar7SetPathEP4Path>:
  4fb90c:	e3a03000 	mov	r3, #0	; 0x0
  4fb910:	e5801158 	str	r1, [r0, #344]
  4fb914:	e580314c 	str	r3, [r0, #332]
  4fb918:	e3a03001 	mov	r3, #1	; 0x1
  4fb91c:	e5c0315c 	strb	r3, [r0, #348]
  4fb920:	e12fff1e 	bx	lr
