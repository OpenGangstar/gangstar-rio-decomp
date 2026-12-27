/* _ZN12TrainManager11switchTrainEv
 * TrainManager::switchTrain()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6857
 * Address: 0x004ff098  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6857
 * Status: analysis listing
 */

004ff098 <_ZN12TrainManager11switchTrainEv>:
  4ff098:	e92d4010 	push	{r4, lr}
  4ff09c:	e5902028 	ldr	r2, [r0, #40]
  4ff0a0:	e590300c 	ldr	r3, [r0, #12]
  4ff0a4:	e1a04000 	mov	r4, r0
  4ff0a8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  4ff0ac:	e1a00003 	mov	r0, r3
  4ff0b0:	e5933000 	ldr	r3, [r3]
  4ff0b4:	e1a0e00f 	mov	lr, pc
  4ff0b8:	e593f0c4 	ldr	pc, [r3, #196]
  4ff0bc:	e5942010 	ldr	r2, [r4, #16]
  4ff0c0:	e594300c 	ldr	r3, [r4, #12]
  4ff0c4:	e0632002 	rsb	r2, r3, r2
  4ff0c8:	e1a02142 	asr	r2, r2, #2
  4ff0cc:	e3520000 	cmp	r2, #0	; 0x0
  4ff0d0:	d3e02000 	mvnle	r2, #0	; 0x0
  4ff0d4:	d3e01003 	mvnle	r1, #3	; 0x3
  4ff0d8:	d5842028 	strle	r2, [r4, #40]
  4ff0dc:	da000006 	ble	4ff0fc <_ZN12TrainManager11switchTrainEv+0x64>
  4ff0e0:	e5941028 	ldr	r1, [r4, #40]
  4ff0e4:	e2811001 	add	r1, r1, #1	; 0x1
  4ff0e8:	e5841028 	str	r1, [r4, #40]
  4ff0ec:	e1510002 	cmp	r1, r2
  4ff0f0:	b1a01101 	lsllt	r1, r1, #2
  4ff0f4:	a3a01000 	movge	r1, #0	; 0x0
  4ff0f8:	a5841028 	strge	r1, [r4, #40]
  4ff0fc:	e7933001 	ldr	r3, [r3, r1]
  4ff100:	e3a02000 	mov	r2, #0	; 0x0
  4ff104:	e5c32168 	strb	r2, [r3, #360]
  4ff108:	e8bd8010 	pop	{r4, pc}
