/* _ZN13Update2Debugs6CreateEPN6glitch7IDeviceE
 * Update2Debugs::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22314
 * Address: 0x003a2f78  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Update2Debugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22314
 * Status: analysis listing
 */

003a2f78 <_ZN13Update2Debugs6CreateEPN6glitch7IDeviceE>:
  3a2f78:	e59f102c 	ldr	r1, [pc, #44]	; 3a2fac <_ZN13Update2Debugs6CreateEPN6glitch7IDeviceE+0x34>
  3a2f7c:	e3a02fef 	mov	r2, #956	; 0x3bc
  3a2f80:	e92d4070 	push	{r4, r5, r6, lr}
  3a2f84:	e3a03001 	mov	r3, #1	; 0x1
  3a2f88:	e1a04000 	mov	r4, r0
  3a2f8c:	e08f1001 	add	r1, pc, r1
  3a2f90:	e3a0005c 	mov	r0, #92	; 0x5c
  3a2f94:	ebffa4c4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a2f98:	e1a01004 	mov	r1, r4
  3a2f9c:	e1a05000 	mov	r5, r0
  3a2fa0:	eb000002 	bl	3a2fb0 <_ZN13Update2DebugsC1EPN6glitch7IDeviceE>
  3a2fa4:	e1a00005 	mov	r0, r5
  3a2fa8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a2fac:	009880c4 	.word	0x009880c4
