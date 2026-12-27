/* _ZN13CameraManagerD1Ev
 * CameraManager::~CameraManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8974
 * Address: 0x00501ddc  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 8974
 * Status: analysis listing
 */

00501ddc <_ZN13CameraManagerD1Ev>:
  501ddc:	e92d4010 	push	{r4, lr}
  501de0:	e5903030 	ldr	r3, [r0, #48]
  501de4:	e1a04000 	mov	r4, r0
  501de8:	e1a00003 	mov	r0, r3
  501dec:	e5933000 	ldr	r3, [r3]
  501df0:	e1a0e00f 	mov	lr, pc
  501df4:	e593f07c 	ldr	pc, [r3, #124]
  501df8:	e594300c 	ldr	r3, [r4, #12]
  501dfc:	e3530000 	cmp	r3, #0	; 0x0
  501e00:	0a000003 	beq	501e14 <_ZN13CameraManagerD1Ev+0x38>
  501e04:	e1a00003 	mov	r0, r3
  501e08:	e5933000 	ldr	r3, [r3]
  501e0c:	e1a0e00f 	mov	lr, pc
  501e10:	e593f004 	ldr	pc, [r3, #4]
  501e14:	e5943010 	ldr	r3, [r4, #16]
  501e18:	e3530000 	cmp	r3, #0	; 0x0
  501e1c:	0a000003 	beq	501e30 <_ZN13CameraManagerD1Ev+0x54>
  501e20:	e1a00003 	mov	r0, r3
  501e24:	e5933000 	ldr	r3, [r3]
  501e28:	e1a0e00f 	mov	lr, pc
  501e2c:	e593f004 	ldr	pc, [r3, #4]
  501e30:	e5943014 	ldr	r3, [r4, #20]
  501e34:	e3530000 	cmp	r3, #0	; 0x0
  501e38:	0a000003 	beq	501e4c <_ZN13CameraManagerD1Ev+0x70>
  501e3c:	e1a00003 	mov	r0, r3
  501e40:	e5933000 	ldr	r3, [r3]
  501e44:	e1a0e00f 	mov	lr, pc
  501e48:	e593f004 	ldr	pc, [r3, #4]
  501e4c:	e5943018 	ldr	r3, [r4, #24]
  501e50:	e3530000 	cmp	r3, #0	; 0x0
  501e54:	0a000003 	beq	501e68 <_ZN13CameraManagerD1Ev+0x8c>
  501e58:	e1a00003 	mov	r0, r3
  501e5c:	e5933000 	ldr	r3, [r3]
  501e60:	e1a0e00f 	mov	lr, pc
  501e64:	e593f004 	ldr	pc, [r3, #4]
  501e68:	e5943020 	ldr	r3, [r4, #32]
  501e6c:	e3530000 	cmp	r3, #0	; 0x0
  501e70:	0a000003 	beq	501e84 <_ZN13CameraManagerD1Ev+0xa8>
  501e74:	e1a00003 	mov	r0, r3
  501e78:	e5933000 	ldr	r3, [r3]
  501e7c:	e1a0e00f 	mov	lr, pc
  501e80:	e593f004 	ldr	pc, [r3, #4]
  501e84:	e5943024 	ldr	r3, [r4, #36]
  501e88:	e3530000 	cmp	r3, #0	; 0x0
  501e8c:	0a000003 	beq	501ea0 <_ZN13CameraManagerD1Ev+0xc4>
  501e90:	e1a00003 	mov	r0, r3
  501e94:	e5933000 	ldr	r3, [r3]
  501e98:	e1a0e00f 	mov	lr, pc
  501e9c:	e593f004 	ldr	pc, [r3, #4]
  501ea0:	e1a00004 	mov	r0, r4
  501ea4:	e8bd8010 	pop	{r4, pc}
