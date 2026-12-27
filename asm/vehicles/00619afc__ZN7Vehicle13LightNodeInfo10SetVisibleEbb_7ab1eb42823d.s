/* _ZN7Vehicle13LightNodeInfo10SetVisibleEbb
 * Vehicle::LightNodeInfo::SetVisible(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26370
 * Address: 0x00619afc  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 26370
 * Status: analysis listing
 */

00619afc <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>:
  619afc:	e92d4070 	push	{r4, r5, r6, lr}
  619b00:	e2516000 	subs	r6, r1, #0	; 0x0
  619b04:	e1a04000 	mov	r4, r0
  619b08:	01a01002 	moveq	r1, r2
  619b0c:	13a01001 	movne	r1, #1	; 0x1
  619b10:	e1a05002 	mov	r5, r2
  619b14:	ebffff83 	bl	619928 <_ZN7Vehicle13LightNodeInfo6EnableEb>
  619b18:	e5943018 	ldr	r3, [r4, #24]
  619b1c:	e3530000 	cmp	r3, #0	; 0x0
  619b20:	0a000004 	beq	619b38 <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb+0x3c>
  619b24:	e1a00003 	mov	r0, r3
  619b28:	e1a01006 	mov	r1, r6
  619b2c:	e5933000 	ldr	r3, [r3]
  619b30:	e1a0e00f 	mov	lr, pc
  619b34:	e593f054 	ldr	pc, [r3, #84]
  619b38:	e594300c 	ldr	r3, [r4, #12]
  619b3c:	e3530000 	cmp	r3, #0	; 0x0
  619b40:	08bd8070 	popeq	{r4, r5, r6, pc}
  619b44:	e1a00003 	mov	r0, r3
  619b48:	e1a01005 	mov	r1, r5
  619b4c:	e5933000 	ldr	r3, [r3]
  619b50:	e1a0e00f 	mov	lr, pc
  619b54:	e593f054 	ldr	pc, [r3, #84]
  619b58:	e8bd8070 	pop	{r4, r5, r6, pc}
