/* _ZN12CameraDebugs6CreateEPN6glitch7IDeviceE
 * CameraDebugs::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11901
 * Address: 0x003a3e24  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11901
 * Status: analysis listing
 */

003a3e24 <_ZN12CameraDebugs6CreateEPN6glitch7IDeviceE>:
  3a3e24:	e59f102c 	ldr	r1, [pc, #44]	; 3a3e58 <_ZN12CameraDebugs6CreateEPN6glitch7IDeviceE+0x34>
  3a3e28:	e30024ae 	movw	r2, #1198	; 0x4ae
  3a3e2c:	e92d4070 	push	{r4, r5, r6, lr}
  3a3e30:	e3a03001 	mov	r3, #1	; 0x1
  3a3e34:	e1a04000 	mov	r4, r0
  3a3e38:	e08f1001 	add	r1, pc, r1
  3a3e3c:	e3a00058 	mov	r0, #88	; 0x58
  3a3e40:	ebffa119 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a3e44:	e1a01004 	mov	r1, r4
  3a3e48:	e1a05000 	mov	r5, r0
  3a3e4c:	eb000002 	bl	3a3e5c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE>
  3a3e50:	e1a00005 	mov	r0, r5
  3a3e54:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a3e58:	00987218 	.word	0x00987218
