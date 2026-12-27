/* _ZN13VehicleCamera8goToSideEb
 * VehicleCamera::goToSide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 116
 * Address: 0x00509d98  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 116
 * Status: analysis listing
 */

00509d98 <_ZN13VehicleCamera8goToSideEb>:
  509d98:	e92d4010 	push	{r4, lr}
  509d9c:	e5903004 	ldr	r3, [r0, #4]
  509da0:	e24dd030 	sub	sp, sp, #48	; 0x30
  509da4:	e1a04000 	mov	r4, r0
  509da8:	e3530000 	cmp	r3, #0	; 0x0
  509dac:	0a000032 	beq	509e7c <_ZN13VehicleCamera8goToSideEb+0xe4>
  509db0:	e3510000 	cmp	r1, #0	; 0x0
  509db4:	1a000032 	bne	509e84 <_ZN13VehicleCamera8goToSideEb+0xec>
  509db8:	e1a01003 	mov	r1, r3
  509dbc:	e28d0024 	add	r0, sp, #36	; 0x24
  509dc0:	e5933000 	ldr	r3, [r3]
  509dc4:	e1a0e00f 	mov	lr, pc
  509dc8:	e593f074 	ldr	pc, [r3, #116]
  509dcc:	eddd6a09 	flds	s13, [sp, #36]
  509dd0:	ed9d7a0a 	flds	s14, [sp, #40]
  509dd4:	eef16a66 	fnegs	s13, s13
  509dd8:	ed9d6a0b 	flds	s12, [sp, #44]
  509ddc:	eeb17a47 	fnegs	s14, s14
  509de0:	edcd6a06 	fsts	s13, [sp, #24]
  509de4:	eeb16a46 	fnegs	s12, s12
  509de8:	ed8d7a07 	fsts	s14, [sp, #28]
  509dec:	ed8d6a08 	fsts	s12, [sp, #32]
  509df0:	e5943004 	ldr	r3, [r4, #4]
  509df4:	e28d000c 	add	r0, sp, #12	; 0xc
  509df8:	e1a01003 	mov	r1, r3
  509dfc:	e593269c 	ldr	r2, [r3, #1692]
  509e00:	ee072a90 	fmsr	s15, r2
  509e04:	eef87ae7 	fsitos	s15, s15
  509e08:	ee266a27 	fmuls	s12, s12, s15
  509e0c:	ee676aa6 	fmuls	s13, s15, s13
  509e10:	ed846a15 	fsts	s12, [r4, #84]
  509e14:	ee677a87 	fmuls	s15, s15, s14
  509e18:	edc46a13 	fsts	s13, [r4, #76]
  509e1c:	edc47a14 	fsts	s15, [r4, #80]
  509e20:	e59326a0 	ldr	r2, [r3, #1696]
  509e24:	e2622000 	rsb	r2, r2, #0	; 0x0
  509e28:	ee072a90 	fmsr	s15, r2
  509e2c:	eef87ae7 	fsitos	s15, s15
  509e30:	edc47a15 	fsts	s15, [r4, #84]
  509e34:	e5933000 	ldr	r3, [r3]
  509e38:	e1a0e00f 	mov	lr, pc
  509e3c:	e593f06c 	ldr	pc, [r3, #108]
  509e40:	edd47a13 	flds	s15, [r4, #76]
  509e44:	eddd6a03 	flds	s13, [sp, #12]
  509e48:	ee766ae7 	fsubs	s13, s13, s15
  509e4c:	ed947a14 	flds	s14, [r4, #80]
  509e50:	edd47a15 	flds	s15, [r4, #84]
  509e54:	ed9d6a04 	flds	s12, [sp, #16]
  509e58:	e1a00004 	mov	r0, r4
  509e5c:	e1a0100d 	mov	r1, sp
  509e60:	ee367a47 	fsubs	s14, s12, s14
  509e64:	edcd6a00 	fsts	s13, [sp]
  509e68:	eddd6a05 	flds	s13, [sp, #20]
  509e6c:	ee767ae7 	fsubs	s15, s13, s15
  509e70:	ed8d7a01 	fsts	s14, [sp, #4]
  509e74:	edcd7a02 	fsts	s15, [sp, #8]
  509e78:	ebffdc8b 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  509e7c:	e28dd030 	add	sp, sp, #48	; 0x30
  509e80:	e8bd8010 	pop	{r4, pc}
  509e84:	e1a01003 	mov	r1, r3
  509e88:	e28d0018 	add	r0, sp, #24	; 0x18
  509e8c:	e5933000 	ldr	r3, [r3]
  509e90:	e1a0e00f 	mov	lr, pc
  509e94:	e593f074 	ldr	pc, [r3, #116]
  509e98:	eddd6a06 	flds	s13, [sp, #24]
  509e9c:	ed9d7a07 	flds	s14, [sp, #28]
  509ea0:	ed9d6a08 	flds	s12, [sp, #32]
  509ea4:	eaffffd1 	b	509df0 <_ZN13VehicleCamera8goToSideEb+0x58>
