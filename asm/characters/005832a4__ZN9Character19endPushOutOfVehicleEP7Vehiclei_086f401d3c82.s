/* _ZN9Character19endPushOutOfVehicleEP7Vehiclei
 * Character::endPushOutOfVehicle(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32518
 * Address: 0x005832a4  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 32518
 * Status: analysis listing
 */

005832a4 <_ZN9Character19endPushOutOfVehicleEP7Vehiclei>:
  5832a4:	e92d4070 	push	{r4, r5, r6, lr}
  5832a8:	e5903884 	ldr	r3, [r0, #2180]
  5832ac:	e1a04000 	mov	r4, r0
  5832b0:	e3530000 	cmp	r3, #0	; 0x0
  5832b4:	08bd8070 	popeq	{r4, r5, r6, pc}
  5832b8:	e5902708 	ldr	r2, [r0, #1800]
  5832bc:	e3520000 	cmp	r2, #0	; 0x0
  5832c0:	ba000002 	blt	5832d0 <_ZN9Character19endPushOutOfVehicleEP7Vehiclei+0x2c>
  5832c4:	e59317d0 	ldr	r1, [r3, #2000]
  5832c8:	e1520001 	cmp	r2, r1
  5832cc:	ba00001d 	blt	583348 <_ZN9Character19endPushOutOfVehicleEP7Vehiclei+0xa4>
  5832d0:	e3e05000 	mvn	r5, #0	; 0x0
  5832d4:	e3a02000 	mov	r2, #0	; 0x0
  5832d8:	e5842708 	str	r2, [r4, #1800]
  5832dc:	e59327d0 	ldr	r2, [r3, #2000]
  5832e0:	e3520000 	cmp	r2, #0	; 0x0
  5832e4:	ca000003 	bgt	5832f8 <_ZN9Character19endPushOutOfVehicleEP7Vehiclei+0x54>
  5832e8:	e1a00003 	mov	r0, r3
  5832ec:	e1a01005 	mov	r1, r5
  5832f0:	e8bd4070 	pop	{r4, r5, r6, lr}
  5832f4:	ea028612 	b	624b44 <_ZN7Vehicle9closeDoorEi>
  5832f8:	e59337dc 	ldr	r3, [r3, #2012]
  5832fc:	e5834000 	str	r4, [r3]
  583300:	e5942708 	ldr	r2, [r4, #1800]
  583304:	e5940884 	ldr	r0, [r4, #2180]
  583308:	e3520000 	cmp	r2, #0	; 0x0
  58330c:	e1a03000 	mov	r3, r0
  583310:	bafffff5 	blt	5832ec <_ZN9Character19endPushOutOfVehicleEP7Vehiclei+0x48>
  583314:	e59017d0 	ldr	r1, [r0, #2000]
  583318:	e1520001 	cmp	r2, r1
  58331c:	aafffff1 	bge	5832e8 <_ZN9Character19endPushOutOfVehicleEP7Vehiclei+0x44>
  583320:	e0822102 	add	r2, r2, r2, lsl #2
  583324:	e59037dc 	ldr	r3, [r0, #2012]
  583328:	e0832102 	add	r2, r3, r2, lsl #2
  58332c:	e5921004 	ldr	r1, [r2, #4]
  583330:	e3510000 	cmp	r1, #0	; 0x0
  583334:	0affffec 	beq	5832ec <_ZN9Character19endPushOutOfVehicleEP7Vehiclei+0x48>
  583338:	e1a00004 	mov	r0, r4
  58333c:	ebffc10a 	bl	57376c <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeE>
  583340:	e5940884 	ldr	r0, [r4, #2180]
  583344:	eaffffe8 	b	5832ec <_ZN9Character19endPushOutOfVehicleEP7Vehiclei+0x48>
  583348:	e59337dc 	ldr	r3, [r3, #2012]
  58334c:	e0822102 	add	r2, r2, r2, lsl #2
  583350:	e0831102 	add	r1, r3, r2, lsl #2
  583354:	e591500c 	ldr	r5, [r1, #12]
  583358:	e3a01000 	mov	r1, #0	; 0x0
  58335c:	e7831102 	str	r1, [r3, r2, lsl #2]
  583360:	e5903884 	ldr	r3, [r0, #2180]
  583364:	eaffffda 	b	5832d4 <_ZN9Character19endPushOutOfVehicleEP7Vehiclei+0x30>
