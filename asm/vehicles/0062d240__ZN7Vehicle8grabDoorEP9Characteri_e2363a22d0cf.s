/* _ZN7Vehicle8grabDoorEP9Characteri
 * Vehicle::grabDoor(Character*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 731
 * Address: 0x0062d240  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 731
 * Status: analysis listing
 */

0062d240 <_ZN7Vehicle8grabDoorEP9Characteri>:
  62d240:	e3720002 	cmn	r2, #2	; 0x2
  62d244:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  62d248:	e1a06002 	mov	r6, r2
  62d24c:	e1a05000 	mov	r5, r0
  62d250:	e1a07001 	mov	r7, r1
  62d254:	0a00000b 	beq	62d288 <_ZN7Vehicle8grabDoorEP9Characteri+0x48>
  62d258:	eb00005e 	bl	62d3d8 <_ZNK7Vehicle12isDoorUsableEPK9Characteri>
  62d25c:	e3500000 	cmp	r0, #0	; 0x0
  62d260:	0a000008 	beq	62d288 <_ZN7Vehicle8grabDoorEP9Characteri+0x48>
  62d264:	e1a00005 	mov	r0, r5
  62d268:	e1a02006 	mov	r2, r6
  62d26c:	e1a01007 	mov	r1, r7
  62d270:	eb000020 	bl	62d2f8 <_ZN7Vehicle11setDoorUserEP9Characteri>
  62d274:	e1a00007 	mov	r0, r7
  62d278:	e1a01006 	mov	r1, r6
  62d27c:	e3a02000 	mov	r2, #0	; 0x0
  62d280:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  62d284:	eafd98af 	b	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  62d288:	e1a01007 	mov	r1, r7
  62d28c:	e1a00005 	mov	r0, r5
  62d290:	eb00017a 	bl	62d880 <_ZNK7Vehicle14getNearestDoorEP9Character>
  62d294:	e1a01007 	mov	r1, r7
  62d298:	e1a06000 	mov	r6, r0
  62d29c:	e1a00005 	mov	r0, r5
  62d2a0:	e1a02006 	mov	r2, r6
  62d2a4:	eb00004b 	bl	62d3d8 <_ZNK7Vehicle12isDoorUsableEPK9Characteri>
  62d2a8:	e2504000 	subs	r4, r0, #0	; 0x0
  62d2ac:	1affffec 	bne	62d264 <_ZN7Vehicle8grabDoorEP9Characteri+0x24>
  62d2b0:	e59537d4 	ldr	r3, [r5, #2004]
  62d2b4:	e3530000 	cmp	r3, #0	; 0x0
  62d2b8:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  62d2bc:	e1540006 	cmp	r4, r6
  62d2c0:	e1a02004 	mov	r2, r4
  62d2c4:	e1a00005 	mov	r0, r5
  62d2c8:	e1a01007 	mov	r1, r7
  62d2cc:	0a000003 	beq	62d2e0 <_ZN7Vehicle8grabDoorEP9Characteri+0xa0>
  62d2d0:	eb000040 	bl	62d3d8 <_ZNK7Vehicle12isDoorUsableEPK9Characteri>
  62d2d4:	e3500000 	cmp	r0, #0	; 0x0
  62d2d8:	1a000004 	bne	62d2f0 <_ZN7Vehicle8grabDoorEP9Characteri+0xb0>
  62d2dc:	e59537d4 	ldr	r3, [r5, #2004]
  62d2e0:	e2844001 	add	r4, r4, #1	; 0x1
  62d2e4:	e1540003 	cmp	r4, r3
  62d2e8:	bafffff3 	blt	62d2bc <_ZN7Vehicle8grabDoorEP9Characteri+0x7c>
  62d2ec:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62d2f0:	e1a06004 	mov	r6, r4
  62d2f4:	eaffffda 	b	62d264 <_ZN7Vehicle8grabDoorEP9Characteri+0x24>
