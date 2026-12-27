/* _ZN9Character15endEjectVehicleEv
 * Character::endEjectVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15891
 * Address: 0x00582a00  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 15891
 * Status: analysis listing
 */

00582a00 <_ZN9Character15endEjectVehicleEv>:
  582a00:	e30028b8 	movw	r2, #2232	; 0x8b8
  582a04:	e59018a8 	ldr	r1, [r0, #2216]
  582a08:	e92d03f0 	push	{r4, r5, r6, r7, r8, r9}
  582a0c:	e3510000 	cmp	r1, #0	; 0x0
  582a10:	e18080d2 	ldrd	r8, [r0, r2]
  582a14:	e3e06000 	mvn	r6, #0	; 0x0
  582a18:	e5901670 	ldr	r1, [r0, #1648]
  582a1c:	e3e07002 	mvn	r7, #2	; 0x2
  582a20:	e0084006 	and	r4, r8, r6
  582a24:	e0095007 	and	r5, r9, r7
  582a28:	e18040f2 	strd	r4, [r0, r2]
  582a2c:	e3c12008 	bic	r2, r1, #8	; 0x8
  582a30:	e5802670 	str	r2, [r0, #1648]
  582a34:	da000001 	ble	582a40 <_ZN9Character15endEjectVehicleEv+0x40>
  582a38:	e8bd03f0 	pop	{r4, r5, r6, r7, r8, r9}
  582a3c:	eaffca69 	b	5753e8 <_ZN9Character22triggerShieldParticlesEv>
  582a40:	e8bd03f0 	pop	{r4, r5, r6, r7, r8, r9}
  582a44:	e12fff1e 	bx	lr
