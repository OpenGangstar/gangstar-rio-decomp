/* _ZN9Character19endThrownOutVehicleEv
 * Character::endThrownOutVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10252
 * Address: 0x00582e1c  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10252
 * Status: analysis listing
 */

00582e1c <_ZN9Character19endThrownOutVehicleEv>:
  582e1c:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  582e20:	e1a04000 	mov	r4, r0
  582e24:	eb004118 	bl	59328c <_ZNK9Character12isAggressiveEv>
  582e28:	e3500000 	cmp	r0, #0	; 0x0
  582e2c:	1a000006 	bne	582e4c <_ZN9Character19endThrownOutVehicleEv+0x30>
  582e30:	e30038b8 	movw	r3, #2232	; 0x8b8
  582e34:	e3a06202 	mov	r6, #536870912	; 0x20000000
  582e38:	e3a07000 	mov	r7, #0	; 0x0
  582e3c:	e18480d3 	ldrd	r8, [r4, r3]
  582e40:	e1880006 	orr	r0, r8, r6
  582e44:	e1891007 	orr	r1, r9, r7
  582e48:	e18400f3 	strd	r0, [r4, r3]
  582e4c:	e59438a8 	ldr	r3, [r4, #2216]
  582e50:	e3530000 	cmp	r3, #0	; 0x0
  582e54:	da000001 	ble	582e60 <_ZN9Character19endThrownOutVehicleEv+0x44>
  582e58:	e1a00004 	mov	r0, r4
  582e5c:	ebffc961 	bl	5753e8 <_ZN9Character22triggerShieldParticlesEv>
  582e60:	e1a00004 	mov	r0, r4
  582e64:	e3e06442 	mvn	r6, #1107296256	; 0x42000000
  582e68:	ebffb329 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  582e6c:	e30038b8 	movw	r3, #2232	; 0x8b8
  582e70:	e3e07006 	mvn	r7, #6	; 0x6
  582e74:	e18480d3 	ldrd	r8, [r4, r3]
  582e78:	e0080006 	and	r0, r8, r6
  582e7c:	e0091007 	and	r1, r9, r7
  582e80:	e18400f3 	strd	r0, [r4, r3]
  582e84:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
