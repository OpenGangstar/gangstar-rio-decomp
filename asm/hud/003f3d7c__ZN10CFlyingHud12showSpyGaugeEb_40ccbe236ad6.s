/* _ZN10CFlyingHud12showSpyGaugeEb
 * CFlyingHud::showSpyGauge(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27156
 * Address: 0x003f3d7c  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27156
 * Status: analysis listing
 */

003f3d7c <_ZN10CFlyingHud12showSpyGaugeEb>:
  3f3d7c:	e3510000 	cmp	r1, #0	; 0x0
  3f3d80:	e92d40d0 	push	{r4, r6, r7, lr}
  3f3d84:	e1a04000 	mov	r4, r0
  3f3d88:	1a00000c 	bne	3f3dc0 <_ZN10CFlyingHud12showSpyGaugeEb+0x44>
  3f3d8c:	e5903010 	ldr	r3, [r0, #16]
  3f3d90:	e59330e0 	ldr	r3, [r3, #224]
  3f3d94:	e1a00003 	mov	r0, r3
  3f3d98:	e5933000 	ldr	r3, [r3]
  3f3d9c:	e1a0e00f 	mov	lr, pc
  3f3da0:	e593f010 	ldr	pc, [r3, #16]
  3f3da4:	e1c460d8 	ldrd	r6, [r4, #8]
  3f3da8:	e3e00402 	mvn	r0, #33554432	; 0x2000000
  3f3dac:	e3e01000 	mvn	r1, #0	; 0x0
  3f3db0:	e0062000 	and	r2, r6, r0
  3f3db4:	e0073001 	and	r3, r7, r1
  3f3db8:	e1c420f8 	strd	r2, [r4, #8]
  3f3dbc:	e8bd80d0 	pop	{r4, r6, r7, pc}
  3f3dc0:	e5903010 	ldr	r3, [r0, #16]
  3f3dc4:	e59330e0 	ldr	r3, [r3, #224]
  3f3dc8:	e1a00003 	mov	r0, r3
  3f3dcc:	e5933000 	ldr	r3, [r3]
  3f3dd0:	e1a0e00f 	mov	lr, pc
  3f3dd4:	e593f014 	ldr	pc, [r3, #20]
  3f3dd8:	e1c460d8 	ldrd	r6, [r4, #8]
  3f3ddc:	e3a00402 	mov	r0, #33554432	; 0x2000000
  3f3de0:	e3a01000 	mov	r1, #0	; 0x0
  3f3de4:	e1862000 	orr	r2, r6, r0
  3f3de8:	e1873001 	orr	r3, r7, r1
  3f3dec:	e1c420f8 	strd	r2, [r4, #8]
  3f3df0:	e8bd80d0 	pop	{r4, r6, r7, pc}
