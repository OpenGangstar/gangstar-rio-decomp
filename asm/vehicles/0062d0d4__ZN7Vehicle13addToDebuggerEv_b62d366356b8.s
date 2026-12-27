/* _ZN7Vehicle13addToDebuggerEv
 * Vehicle::addToDebugger()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30233
 * Address: 0x0062d0d4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 30233
 * Status: analysis listing
 */

0062d0d4 <_ZN7Vehicle13addToDebuggerEv>:
  62d0d4:	e59f1038 	ldr	r1, [pc, #56]	; 62d114 <_ZN7Vehicle13addToDebuggerEv+0x40>
  62d0d8:	e3012f13 	movw	r2, #7955	; 0x1f13
  62d0dc:	e92d4070 	push	{r4, r5, r6, lr}
  62d0e0:	e3a03001 	mov	r3, #1	; 0x1
  62d0e4:	e1a04000 	mov	r4, r0
  62d0e8:	e08f1001 	add	r1, pc, r1
  62d0ec:	e3a00080 	mov	r0, #128	; 0x80
  62d0f0:	ebf57c6d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  62d0f4:	e59f201c 	ldr	r2, [pc, #28]	; 62d118 <_ZN7Vehicle13addToDebuggerEv+0x44>
  62d0f8:	e1a01004 	mov	r1, r4
  62d0fc:	e08f2002 	add	r2, pc, r2
  62d100:	e1a03002 	mov	r3, r2
  62d104:	e1a05000 	mov	r5, r0
  62d108:	ebfffcda 	bl	62c478 <_ZN10VehicleTabC1EP7VehiclePKcS3_>
  62d10c:	e5845818 	str	r5, [r4, #2072]
  62d110:	e8bd8070 	pop	{r4, r5, r6, pc}
  62d114:	00728160 	.word	0x00728160
  62d118:	007473e8 	.word	0x007473e8
