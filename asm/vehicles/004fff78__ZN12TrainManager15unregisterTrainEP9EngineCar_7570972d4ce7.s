/* _ZN12TrainManager15unregisterTrainEP9EngineCar
 * TrainManager::unregisterTrain(EngineCar*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36385
 * Address: 0x004fff78  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36385
 * Status: analysis listing
 */

004fff78 <_ZN12TrainManager15unregisterTrainEP9EngineCar>:
  4fff78:	e92d4070 	push	{r4, r5, r6, lr}
  4fff7c:	e590200c 	ldr	r2, [r0, #12]
  4fff80:	e5903010 	ldr	r3, [r0, #16]
  4fff84:	e1a06000 	mov	r6, r0
  4fff88:	e1a05001 	mov	r5, r1
  4fff8c:	e2824004 	add	r4, r2, #4	; 0x4
  4fff90:	e1520003 	cmp	r2, r3
  4fff94:	0a000006 	beq	4fffb4 <_ZN12TrainManager15unregisterTrainEP9EngineCar+0x3c>
  4fff98:	e5921000 	ldr	r1, [r2]
  4fff9c:	e1510005 	cmp	r1, r5
  4fffa0:	0a00000a 	beq	4fffd0 <_ZN12TrainManager15unregisterTrainEP9EngineCar+0x58>
  4fffa4:	e1a02004 	mov	r2, r4
  4fffa8:	e1520003 	cmp	r2, r3
  4fffac:	e2824004 	add	r4, r2, #4	; 0x4
  4fffb0:	1afffff8 	bne	4fff98 <_ZN12TrainManager15unregisterTrainEP9EngineCar+0x20>
  4fffb4:	e596100c 	ldr	r1, [r6, #12]
  4fffb8:	e5963028 	ldr	r3, [r6, #40]
  4fffbc:	e0612002 	rsb	r2, r1, r2
  4fffc0:	e1530142 	cmp	r3, r2, asr #2
  4fffc4:	02433001 	subeq	r3, r3, #1	; 0x1
  4fffc8:	05863028 	streq	r3, [r6, #40]
  4fffcc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fffd0:	e2824004 	add	r4, r2, #4	; 0x4
  4fffd4:	e1a00002 	mov	r0, r2
  4fffd8:	e1540003 	cmp	r4, r3
  4fffdc:	e0642003 	rsb	r2, r4, r3
  4fffe0:	e1a01004 	mov	r1, r4
  4fffe4:	e3c22003 	bic	r2, r2, #3	; 0x3
  4fffe8:	0a000001 	beq	4ffff4 <_ZN12TrainManager15unregisterTrainEP9EngineCar+0x7c>
  4fffec:	ebf9c18f 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  4ffff0:	e5963010 	ldr	r3, [r6, #16]
  4ffff4:	e2433004 	sub	r3, r3, #4	; 0x4
  4ffff8:	e1a02004 	mov	r2, r4
  4ffffc:	e5863010 	str	r3, [r6, #16]
  500000:	eaffffe8 	b	4fffa8 <_ZN12TrainManager15unregisterTrainEP9EngineCar+0x30>
