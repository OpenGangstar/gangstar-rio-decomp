/* _ZN12PhysicTweaks6CreateEPN6glitch7IDeviceE
 * PhysicTweaks::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26167
 * Address: 0x003a4654  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26167
 * Status: analysis listing
 */

003a4654 <_ZN12PhysicTweaks6CreateEPN6glitch7IDeviceE>:
  3a4654:	e59f102c 	ldr	r1, [pc, #44]	; 3a4688 <_ZN12PhysicTweaks6CreateEPN6glitch7IDeviceE+0x34>
  3a4658:	e3002535 	movw	r2, #1333	; 0x535
  3a465c:	e92d4070 	push	{r4, r5, r6, lr}
  3a4660:	e3a03001 	mov	r3, #1	; 0x1
  3a4664:	e1a04000 	mov	r4, r0
  3a4668:	e08f1001 	add	r1, pc, r1
  3a466c:	e3a00058 	mov	r0, #88	; 0x58
  3a4670:	ebff9f0d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a4674:	e1a01004 	mov	r1, r4
  3a4678:	e1a05000 	mov	r5, r0
  3a467c:	eb000002 	bl	3a468c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE>
  3a4680:	e1a00005 	mov	r0, r5
  3a4684:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a4688:	009869e8 	.word	0x009869e8
