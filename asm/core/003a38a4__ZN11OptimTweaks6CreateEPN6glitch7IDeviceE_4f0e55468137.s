/* _ZN11OptimTweaks6CreateEPN6glitch7IDeviceE
 * OptimTweaks::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1495
 * Address: 0x003a38a4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:OptimTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1495
 * Status: analysis listing
 */

003a38a4 <_ZN11OptimTweaks6CreateEPN6glitch7IDeviceE>:
  3a38a4:	e59f102c 	ldr	r1, [pc, #44]	; 3a38d8 <_ZN11OptimTweaks6CreateEPN6glitch7IDeviceE+0x34>
  3a38a8:	e300244e 	movw	r2, #1102	; 0x44e
  3a38ac:	e92d4070 	push	{r4, r5, r6, lr}
  3a38b0:	e3a03001 	mov	r3, #1	; 0x1
  3a38b4:	e1a04000 	mov	r4, r0
  3a38b8:	e08f1001 	add	r1, pc, r1
  3a38bc:	e3a00058 	mov	r0, #88	; 0x58
  3a38c0:	ebffa279 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a38c4:	e1a01004 	mov	r1, r4
  3a38c8:	e1a05000 	mov	r5, r0
  3a38cc:	eb000002 	bl	3a38dc <_ZN11OptimTweaksC1EPN6glitch7IDeviceE>
  3a38d0:	e1a00005 	mov	r0, r5
  3a38d4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a38d8:	00987798 	.word	0x00987798
