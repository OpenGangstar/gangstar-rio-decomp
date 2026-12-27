/* _ZN3Car5cleanEv
 * Car::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19784
 * Address: 0x004e5070  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 19784
 * Status: analysis listing
 */

004e5070 <_ZN3Car5cleanEv>:
  4e5070:	e92d4070 	push	{r4, r5, r6, lr}
  4e5074:	e1a04000 	mov	r4, r0
  4e5078:	eb0514a4 	bl	62a310 <_ZN7Vehicle5cleanEv>
  4e507c:	e5943824 	ldr	r3, [r4, #2084]
  4e5080:	e3530000 	cmp	r3, #0	; 0x0
  4e5084:	08bd8070 	popeq	{r4, r5, r6, pc}
  4e5088:	e5943024 	ldr	r3, [r4, #36]
  4e508c:	e2845e82 	add	r5, r4, #2080	; 0x820
  4e5090:	e2851004 	add	r1, r5, #4	; 0x4
  4e5094:	e1a00003 	mov	r0, r3
  4e5098:	e5933000 	ldr	r3, [r3]
  4e509c:	e1a0e00f 	mov	lr, pc
  4e50a0:	e593f084 	ldr	pc, [r3, #132]
  4e50a4:	e5943024 	ldr	r3, [r4, #36]
  4e50a8:	e1a01005 	mov	r1, r5
  4e50ac:	e1a00003 	mov	r0, r3
  4e50b0:	e5933000 	ldr	r3, [r3]
  4e50b4:	e1a0e00f 	mov	lr, pc
  4e50b8:	e593f084 	ldr	pc, [r3, #132]
  4e50bc:	e5943024 	ldr	r3, [r4, #36]
  4e50c0:	e2851008 	add	r1, r5, #8	; 0x8
  4e50c4:	e1a00003 	mov	r0, r3
  4e50c8:	e5933000 	ldr	r3, [r3]
  4e50cc:	e1a0e00f 	mov	lr, pc
  4e50d0:	e593f084 	ldr	pc, [r3, #132]
  4e50d4:	e5943024 	ldr	r3, [r4, #36]
  4e50d8:	e285100c 	add	r1, r5, #12	; 0xc
  4e50dc:	e1a00003 	mov	r0, r3
  4e50e0:	e5933000 	ldr	r3, [r3]
  4e50e4:	e1a0e00f 	mov	lr, pc
  4e50e8:	e593f084 	ldr	pc, [r3, #132]
  4e50ec:	e5943824 	ldr	r3, [r4, #2084]
  4e50f0:	e3a02000 	mov	r2, #0	; 0x0
  4e50f4:	e5842824 	str	r2, [r4, #2084]
  4e50f8:	e1530002 	cmp	r3, r2
  4e50fc:	0a000003 	beq	4e5110 <_ZN3Car5cleanEv+0xa0>
  4e5100:	e5932000 	ldr	r2, [r3]
  4e5104:	e512000c 	ldr	r0, [r2, #-12]
  4e5108:	e0830000 	add	r0, r3, r0
  4e510c:	ebfa9132 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5110:	e5943820 	ldr	r3, [r4, #2080]
  4e5114:	e3a02000 	mov	r2, #0	; 0x0
  4e5118:	e5842820 	str	r2, [r4, #2080]
  4e511c:	e1530002 	cmp	r3, r2
  4e5120:	0a000003 	beq	4e5134 <_ZN3Car5cleanEv+0xc4>
  4e5124:	e5932000 	ldr	r2, [r3]
  4e5128:	e512000c 	ldr	r0, [r2, #-12]
  4e512c:	e0830000 	add	r0, r3, r0
  4e5130:	ebfa9129 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5134:	e5943828 	ldr	r3, [r4, #2088]
  4e5138:	e3a02000 	mov	r2, #0	; 0x0
  4e513c:	e5842828 	str	r2, [r4, #2088]
  4e5140:	e1530002 	cmp	r3, r2
  4e5144:	0a000003 	beq	4e5158 <_ZN3Car5cleanEv+0xe8>
  4e5148:	e5932000 	ldr	r2, [r3]
  4e514c:	e512000c 	ldr	r0, [r2, #-12]
  4e5150:	e0830000 	add	r0, r3, r0
  4e5154:	ebfa9120 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5158:	e594382c 	ldr	r3, [r4, #2092]
  4e515c:	e3a02000 	mov	r2, #0	; 0x0
  4e5160:	e584282c 	str	r2, [r4, #2092]
  4e5164:	e1530002 	cmp	r3, r2
  4e5168:	08bd8070 	popeq	{r4, r5, r6, pc}
  4e516c:	e5932000 	ldr	r2, [r3]
  4e5170:	e512000c 	ldr	r0, [r2, #-12]
  4e5174:	e0830000 	add	r0, r3, r0
  4e5178:	e8bd4070 	pop	{r4, r5, r6, lr}
  4e517c:	eafa9116 	b	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
