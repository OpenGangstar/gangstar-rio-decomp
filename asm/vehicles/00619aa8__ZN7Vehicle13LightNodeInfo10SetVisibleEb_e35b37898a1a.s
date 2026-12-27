/* _ZN7Vehicle13LightNodeInfo10SetVisibleEb
 * Vehicle::LightNodeInfo::SetVisible(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5406
 * Address: 0x00619aa8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 5406
 * Status: analysis listing
 */

00619aa8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>:
  619aa8:	e92d4070 	push	{r4, r5, r6, lr}
  619aac:	e1a04000 	mov	r4, r0
  619ab0:	e1a05001 	mov	r5, r1
  619ab4:	ebffff9b 	bl	619928 <_ZN7Vehicle13LightNodeInfo6EnableEb>
  619ab8:	e5943018 	ldr	r3, [r4, #24]
  619abc:	e3530000 	cmp	r3, #0	; 0x0
  619ac0:	0a000004 	beq	619ad8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb+0x30>
  619ac4:	e1a00003 	mov	r0, r3
  619ac8:	e1a01005 	mov	r1, r5
  619acc:	e5933000 	ldr	r3, [r3]
  619ad0:	e1a0e00f 	mov	lr, pc
  619ad4:	e593f054 	ldr	pc, [r3, #84]
  619ad8:	e594300c 	ldr	r3, [r4, #12]
  619adc:	e3530000 	cmp	r3, #0	; 0x0
  619ae0:	08bd8070 	popeq	{r4, r5, r6, pc}
  619ae4:	e1a00003 	mov	r0, r3
  619ae8:	e1a01005 	mov	r1, r5
  619aec:	e5933000 	ldr	r3, [r3]
  619af0:	e1a0e00f 	mov	lr, pc
  619af4:	e593f054 	ldr	pc, [r3, #84]
  619af8:	e8bd8070 	pop	{r4, r5, r6, pc}
