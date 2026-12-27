/* _ZN12TrainManagerD1Ev
 * TrainManager::~TrainManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8228
 * Address: 0x004ff020  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8228
 * Status: analysis listing
 */

004ff020 <_ZN12TrainManagerD1Ev>:
  4ff020:	e92d4070 	push	{r4, r5, r6, lr}
  4ff024:	e5905018 	ldr	r5, [r0, #24]
  4ff028:	e590601c 	ldr	r6, [r0, #28]
  4ff02c:	e1a04000 	mov	r4, r0
  4ff030:	e1550006 	cmp	r5, r6
  4ff034:	0a000006 	beq	4ff054 <_ZN12TrainManagerD1Ev+0x34>
  4ff038:	e5953000 	ldr	r3, [r5]
  4ff03c:	e1a00005 	mov	r0, r5
  4ff040:	e2855028 	add	r5, r5, #40	; 0x28
  4ff044:	e1a0e00f 	mov	lr, pc
  4ff048:	e593f000 	ldr	pc, [r3]
  4ff04c:	e1560005 	cmp	r6, r5
  4ff050:	1afffff8 	bne	4ff038 <_ZN12TrainManagerD1Ev+0x18>
  4ff054:	e5940018 	ldr	r0, [r4, #24]
  4ff058:	e3500000 	cmp	r0, #0	; 0x0
  4ff05c:	0a000001 	beq	4ff068 <_ZN12TrainManagerD1Ev+0x48>
  4ff060:	e3a01000 	mov	r1, #0	; 0x0
  4ff064:	ebfa34c5 	bl	38c380 <_Z10CustomFreePvi>
  4ff068:	e594000c 	ldr	r0, [r4, #12]
  4ff06c:	e3500000 	cmp	r0, #0	; 0x0
  4ff070:	0a000001 	beq	4ff07c <_ZN12TrainManagerD1Ev+0x5c>
  4ff074:	e3a01000 	mov	r1, #0	; 0x0
  4ff078:	ebfa34c0 	bl	38c380 <_Z10CustomFreePvi>
  4ff07c:	e5940000 	ldr	r0, [r4]
  4ff080:	e3500000 	cmp	r0, #0	; 0x0
  4ff084:	0a000001 	beq	4ff090 <_ZN12TrainManagerD1Ev+0x70>
  4ff088:	e3a01000 	mov	r1, #0	; 0x0
  4ff08c:	ebfa34bb 	bl	38c380 <_Z10CustomFreePvi>
  4ff090:	e1a00004 	mov	r0, r4
  4ff094:	e8bd8070 	pop	{r4, r5, r6, pc}
