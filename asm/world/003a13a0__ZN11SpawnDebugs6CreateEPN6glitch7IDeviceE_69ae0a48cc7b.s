/* _ZN11SpawnDebugs6CreateEPN6glitch7IDeviceE
 * SpawnDebugs::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12664
 * Address: 0x003a13a0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12664
 * Status: analysis listing
 */

003a13a0 <_ZN11SpawnDebugs6CreateEPN6glitch7IDeviceE>:
  3a13a0:	e59f102c 	ldr	r1, [pc, #44]	; 3a13d4 <_ZN11SpawnDebugs6CreateEPN6glitch7IDeviceE+0x34>
  3a13a4:	e300224a 	movw	r2, #586	; 0x24a
  3a13a8:	e92d4070 	push	{r4, r5, r6, lr}
  3a13ac:	e3a03001 	mov	r3, #1	; 0x1
  3a13b0:	e1a04000 	mov	r4, r0
  3a13b4:	e08f1001 	add	r1, pc, r1
  3a13b8:	e3a00094 	mov	r0, #148	; 0x94
  3a13bc:	ebffabba 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a13c0:	e1a01004 	mov	r1, r4
  3a13c4:	e1a05000 	mov	r5, r0
  3a13c8:	eb000002 	bl	3a13d8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE>
  3a13cc:	e1a00005 	mov	r0, r5
  3a13d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a13d4:	00989c9c 	.word	0x00989c9c
