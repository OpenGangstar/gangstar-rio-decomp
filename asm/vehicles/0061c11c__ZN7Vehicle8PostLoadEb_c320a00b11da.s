/* _ZN7Vehicle8PostLoadEb
 * Vehicle::PostLoad(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 932
 * Address: 0x0061c11c  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 932
 * Status: analysis listing
 */

0061c11c <_ZN7Vehicle8PostLoadEb>:
  61c11c:	e92d4070 	push	{r4, r5, r6, lr}
  61c120:	e59030e0 	ldr	r3, [r0, #224]
  61c124:	e24dd008 	sub	sp, sp, #8	; 0x8
  61c128:	e1a05000 	mov	r5, r0
  61c12c:	e3530000 	cmp	r3, #0	; 0x0
  61c130:	0a00001d 	beq	61c1ac <_ZN7Vehicle8PostLoadEb+0x90>
  61c134:	e59f309c 	ldr	r3, [pc, #156]	; 61c1d8 <_ZN7Vehicle8PostLoadEb+0xbc>
  61c138:	e79f0003 	ldr	r0, [pc, r3]
  61c13c:	ebf7482d 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  61c140:	e59530e0 	ldr	r3, [r5, #224]
  61c144:	e3530000 	cmp	r3, #0	; 0x0
  61c148:	e5902000 	ldr	r2, [r0]
  61c14c:	e1a04000 	mov	r4, r0
  61c150:	e5925070 	ldr	r5, [r2, #112]
  61c154:	e58d3004 	str	r3, [sp, #4]
  61c158:	0a000005 	beq	61c174 <_ZN7Vehicle8PostLoadEb+0x58>
  61c15c:	e5932000 	ldr	r2, [r3]
  61c160:	e3a01001 	mov	r1, #1	; 0x1
  61c164:	e512000c 	ldr	r0, [r2, #-12]
  61c168:	e2800004 	add	r0, r0, #4	; 0x4
  61c16c:	e0830000 	add	r0, r3, r0
  61c170:	ebf5aab2 	bl	386c40 <__aeabi_uwrite8+0x610>
  61c174:	e1a00004 	mov	r0, r4
  61c178:	e28d1004 	add	r1, sp, #4	; 0x4
  61c17c:	e12fff35 	blx	r5
  61c180:	e59d4004 	ldr	r4, [sp, #4]
  61c184:	e3540000 	cmp	r4, #0	; 0x0
  61c188:	0a000007 	beq	61c1ac <_ZN7Vehicle8PostLoadEb+0x90>
  61c18c:	e5943000 	ldr	r3, [r4]
  61c190:	e3a01001 	mov	r1, #1	; 0x1
  61c194:	e513600c 	ldr	r6, [r3, #-12]
  61c198:	e0845006 	add	r5, r4, r6
  61c19c:	e2850004 	add	r0, r5, #4	; 0x4
  61c1a0:	ebf5aab4 	bl	386c78 <__aeabi_uwrite8+0x648>
  61c1a4:	e3500000 	cmp	r0, #0	; 0x0
  61c1a8:	0a000001 	beq	61c1b4 <_ZN7Vehicle8PostLoadEb+0x98>
  61c1ac:	e28dd008 	add	sp, sp, #8	; 0x8
  61c1b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  61c1b4:	e1a00005 	mov	r0, r5
  61c1b8:	e7943006 	ldr	r3, [r4, r6]
  61c1bc:	e1a0e00f 	mov	lr, pc
  61c1c0:	e593f008 	ldr	pc, [r3, #8]
  61c1c4:	e7943006 	ldr	r3, [r4, r6]
  61c1c8:	e1a00005 	mov	r0, r5
  61c1cc:	e1a0e00f 	mov	lr, pc
  61c1d0:	e593f004 	ldr	pc, [r3, #4]
  61c1d4:	eafffff4 	b	61c1ac <_ZN7Vehicle8PostLoadEb+0x90>
  61c1d8:	0086b920 	.word	0x0086b920
