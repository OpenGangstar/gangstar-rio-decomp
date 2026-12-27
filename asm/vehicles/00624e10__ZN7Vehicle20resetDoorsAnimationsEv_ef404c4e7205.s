/* _ZN7Vehicle20resetDoorsAnimationsEv
 * Vehicle::resetDoorsAnimations()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24304
 * Address: 0x00624e10  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 24304
 * Status: analysis listing
 */

00624e10 <_ZN7Vehicle20resetDoorsAnimationsEv>:
  624e10:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  624e14:	e59037d4 	ldr	r3, [r0, #2004]
  624e18:	e1a05000 	mov	r5, r0
  624e1c:	e3530000 	cmp	r3, #0	; 0x0
  624e20:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  624e24:	e3a04000 	mov	r4, #0	; 0x0
  624e28:	e1a07004 	mov	r7, r4
  624e2c:	e1a08004 	mov	r8, r4
  624e30:	e59527e8 	ldr	r2, [r5, #2024]
  624e34:	e0822004 	add	r2, r2, r4
  624e38:	e5923020 	ldr	r3, [r2, #32]
  624e3c:	e2530000 	subs	r0, r3, #0	; 0x0
  624e40:	0a000015 	beq	624e9c <_ZN7Vehicle20resetDoorsAnimationsEv+0x8c>
  624e44:	e5921010 	ldr	r1, [r2, #16]
  624e48:	e5933000 	ldr	r3, [r3]
  624e4c:	e1a0e00f 	mov	lr, pc
  624e50:	e593f034 	ldr	pc, [r3, #52]
  624e54:	e59537e8 	ldr	r3, [r5, #2024]
  624e58:	e0833004 	add	r3, r3, r4
  624e5c:	e5933020 	ldr	r3, [r3, #32]
  624e60:	e1a00003 	mov	r0, r3
  624e64:	e5933000 	ldr	r3, [r3]
  624e68:	e1a0e00f 	mov	lr, pc
  624e6c:	e593f044 	ldr	pc, [r3, #68]
  624e70:	e5906000 	ldr	r6, [r0]
  624e74:	e2560000 	subs	r0, r6, #0	; 0x0
  624e78:	0a000005 	beq	624e94 <_ZN7Vehicle20resetDoorsAnimationsEv+0x84>
  624e7c:	e5961014 	ldr	r1, [r6, #20]
  624e80:	e5963000 	ldr	r3, [r6]
  624e84:	e1a0e00f 	mov	lr, pc
  624e88:	e593f010 	ldr	pc, [r3, #16]
  624e8c:	e586800c 	str	r8, [r6, #12]
  624e90:	e5868008 	str	r8, [r6, #8]
  624e94:	e59527e8 	ldr	r2, [r5, #2024]
  624e98:	e0822004 	add	r2, r2, r4
  624e9c:	e1a00005 	mov	r0, r5
  624ea0:	e5828008 	str	r8, [r2, #8]
  624ea4:	eb000005 	bl	624ec0 <_ZN7Vehicle12onDoorClosedEv>
  624ea8:	e59537d4 	ldr	r3, [r5, #2004]
  624eac:	e2877001 	add	r7, r7, #1	; 0x1
  624eb0:	e284402c 	add	r4, r4, #44	; 0x2c
  624eb4:	e1530007 	cmp	r3, r7
  624eb8:	caffffdc 	bgt	624e30 <_ZN7Vehicle20resetDoorsAnimationsEv+0x20>
  624ebc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
