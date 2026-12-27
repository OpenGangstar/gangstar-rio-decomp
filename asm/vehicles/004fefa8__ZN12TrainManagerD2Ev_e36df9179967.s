/* _ZN12TrainManagerD2Ev
 * TrainManager::~TrainManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14963
 * Address: 0x004fefa8  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14963
 * Status: analysis listing
 */

004fefa8 <_ZN12TrainManagerD2Ev>:
  4fefa8:	e92d4070 	push	{r4, r5, r6, lr}
  4fefac:	e5905018 	ldr	r5, [r0, #24]
  4fefb0:	e590601c 	ldr	r6, [r0, #28]
  4fefb4:	e1a04000 	mov	r4, r0
  4fefb8:	e1550006 	cmp	r5, r6
  4fefbc:	0a000006 	beq	4fefdc <_ZN12TrainManagerD2Ev+0x34>
  4fefc0:	e5953000 	ldr	r3, [r5]
  4fefc4:	e1a00005 	mov	r0, r5
  4fefc8:	e2855028 	add	r5, r5, #40	; 0x28
  4fefcc:	e1a0e00f 	mov	lr, pc
  4fefd0:	e593f000 	ldr	pc, [r3]
  4fefd4:	e1560005 	cmp	r6, r5
  4fefd8:	1afffff8 	bne	4fefc0 <_ZN12TrainManagerD2Ev+0x18>
  4fefdc:	e5940018 	ldr	r0, [r4, #24]
  4fefe0:	e3500000 	cmp	r0, #0	; 0x0
  4fefe4:	0a000001 	beq	4feff0 <_ZN12TrainManagerD2Ev+0x48>
  4fefe8:	e3a01000 	mov	r1, #0	; 0x0
  4fefec:	ebfa34e3 	bl	38c380 <_Z10CustomFreePvi>
  4feff0:	e594000c 	ldr	r0, [r4, #12]
  4feff4:	e3500000 	cmp	r0, #0	; 0x0
  4feff8:	0a000001 	beq	4ff004 <_ZN12TrainManagerD2Ev+0x5c>
  4feffc:	e3a01000 	mov	r1, #0	; 0x0
  4ff000:	ebfa34de 	bl	38c380 <_Z10CustomFreePvi>
  4ff004:	e5940000 	ldr	r0, [r4]
  4ff008:	e3500000 	cmp	r0, #0	; 0x0
  4ff00c:	0a000001 	beq	4ff018 <_ZN12TrainManagerD2Ev+0x70>
  4ff010:	e3a01000 	mov	r1, #0	; 0x0
  4ff014:	ebfa34d9 	bl	38c380 <_Z10CustomFreePvi>
  4ff018:	e1a00004 	mov	r0, r4
  4ff01c:	e8bd8070 	pop	{r4, r5, r6, pc}
