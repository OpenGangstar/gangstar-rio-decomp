/* _ZN12GlobalTweaks6CreateEPN6glitch7IDeviceE
 * GlobalTweaks::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14768
 * Address: 0x003a0104  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlobalTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14768
 * Status: analysis listing
 */

003a0104 <_ZN12GlobalTweaks6CreateEPN6glitch7IDeviceE>:
  3a0104:	e59f102c 	ldr	r1, [pc, #44]	; 3a0138 <_ZN12GlobalTweaks6CreateEPN6glitch7IDeviceE+0x34>
  3a0108:	e300211f 	movw	r2, #287	; 0x11f
  3a010c:	e92d4070 	push	{r4, r5, r6, lr}
  3a0110:	e3a03001 	mov	r3, #1	; 0x1
  3a0114:	e1a04000 	mov	r4, r0
  3a0118:	e08f1001 	add	r1, pc, r1
  3a011c:	e3a00074 	mov	r0, #116	; 0x74
  3a0120:	ebffb061 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a0124:	e1a01004 	mov	r1, r4
  3a0128:	e1a05000 	mov	r5, r0
  3a012c:	eb000002 	bl	3a013c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE>
  3a0130:	e1a00005 	mov	r0, r5
  3a0134:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a0138:	0098af38 	.word	0x0098af38
