/* _ZN9Character19triggerEnterVehicleEbP7Vehicleb
 * Character::triggerEnterVehicle(bool, Vehicle*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33892
 * Address: 0x00583c64  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33892
 * Status: analysis listing
 */

00583c64 <_ZN9Character19triggerEnterVehicleEbP7Vehicleb>:
  583c64:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  583c68:	e2525000 	subs	r5, r2, #0	; 0x0
  583c6c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  583c70:	e1a04000 	mov	r4, r0
  583c74:	e1a06001 	mov	r6, r1
  583c78:	0a000016 	beq	583cd8 <_ZN9Character19triggerEnterVehicleEbP7Vehicleb+0x74>
  583c7c:	e1a00004 	mov	r0, r4
  583c80:	e1a01005 	mov	r1, r5
  583c84:	ebffe93a 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  583c88:	e5943670 	ldr	r3, [r4, #1648]
  583c8c:	e1a00005 	mov	r0, r5
  583c90:	e1a01004 	mov	r1, r4
  583c94:	e3833002 	orr	r3, r3, #2	; 0x2
  583c98:	e5843670 	str	r3, [r4, #1648]
  583c9c:	eb027110 	bl	6200e4 <_ZN7Vehicle26notifyOccupantsOfHijackingEP9Character>
  583ca0:	e3560000 	cmp	r6, #0	; 0x0
  583ca4:	0a000009 	beq	583cd0 <_ZN9Character19triggerEnterVehicleEbP7Vehicleb+0x6c>
  583ca8:	e5d537d8 	ldrb	r3, [r5, #2008]
  583cac:	e3530000 	cmp	r3, #0	; 0x0
  583cb0:	0a000006 	beq	583cd0 <_ZN9Character19triggerEnterVehicleEbP7Vehicleb+0x6c>
  583cb4:	e30038b8 	movw	r3, #2232	; 0x8b8
  583cb8:	e3a06000 	mov	r6, #0	; 0x0
  583cbc:	e3a07004 	mov	r7, #4	; 0x4
  583cc0:	e18480d3 	ldrd	r8, [r4, r3]
  583cc4:	e1880006 	orr	r0, r8, r6
  583cc8:	e1891007 	orr	r1, r9, r7
  583ccc:	e18400f3 	strd	r0, [r4, r3]
  583cd0:	e28dd00c 	add	sp, sp, #12	; 0xc
  583cd4:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  583cd8:	e5905770 	ldr	r5, [r0, #1904]
  583cdc:	e3550000 	cmp	r5, #0	; 0x0
  583ce0:	15802770 	strne	r2, [r0, #1904]
  583ce4:	1affffe4 	bne	583c7c <_ZN9Character19triggerEnterVehicleEbP7Vehicleb+0x18>
  583ce8:	e28d5004 	add	r5, sp, #4	; 0x4
  583cec:	e1a01000 	mov	r1, r0
  583cf0:	e1a00005 	mov	r0, r5
  583cf4:	ebf927c9 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  583cf8:	e1a00005 	mov	r0, r5
  583cfc:	ebfb3aa2 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  583d00:	eafffff2 	b	583cd0 <_ZN9Character19triggerEnterVehicleEbP7Vehicleb+0x6c>
