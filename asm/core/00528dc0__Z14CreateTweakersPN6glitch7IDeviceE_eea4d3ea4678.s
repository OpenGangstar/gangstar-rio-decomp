/* _Z14CreateTweakersPN6glitch7IDeviceE
 * CreateTweakers(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 751
 * Address: 0x00528dc0  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CreateTweakers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 751
 * Status: analysis listing
 */

00528dc0 <_Z14CreateTweakersPN6glitch7IDeviceE>:
  528dc0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  528dc4:	e59f608c 	ldr	r6, [pc, #140]	; 528e58 <_Z14CreateTweakersPN6glitch7IDeviceE+0x98>
  528dc8:	e59f708c 	ldr	r7, [pc, #140]	; 528e5c <_Z14CreateTweakersPN6glitch7IDeviceE+0x9c>
  528dcc:	e1a08000 	mov	r8, r0
  528dd0:	e08f6006 	add	r6, pc, r6
  528dd4:	e7963007 	ldr	r3, [r6, r7]
  528dd8:	e5933000 	ldr	r3, [r3]
  528ddc:	e3530000 	cmp	r3, #0	; 0x0
  528de0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  528de4:	e59f4074 	ldr	r4, [pc, #116]	; 528e60 <_Z14CreateTweakersPN6glitch7IDeviceE+0xa0>
  528de8:	e3a05000 	mov	r5, #0	; 0x0
  528dec:	e7964004 	ldr	r4, [r6, r4]
  528df0:	e2844004 	add	r4, r4, #4	; 0x4
  528df4:	ea000007 	b	528e18 <_Z14CreateTweakersPN6glitch7IDeviceE+0x58>
  528df8:	e12fff32 	blx	r2
  528dfc:	e7963007 	ldr	r3, [r6, r7]
  528e00:	e5840008 	str	r0, [r4, #8]
  528e04:	e5933000 	ldr	r3, [r3]
  528e08:	e2855001 	add	r5, r5, #1	; 0x1
  528e0c:	e2844014 	add	r4, r4, #20	; 0x14
  528e10:	e1550003 	cmp	r5, r3
  528e14:	2a00000e 	bcs	528e54 <_Z14CreateTweakersPN6glitch7IDeviceE+0x94>
  528e18:	e5942000 	ldr	r2, [r4]
  528e1c:	e3520000 	cmp	r2, #0	; 0x0
  528e20:	1afffff4 	bne	528df8 <_Z14CreateTweakersPN6glitch7IDeviceE+0x38>
  528e24:	e5942004 	ldr	r2, [r4, #4]
  528e28:	e1a00008 	mov	r0, r8
  528e2c:	e3520000 	cmp	r2, #0	; 0x0
  528e30:	0afffff4 	beq	528e08 <_Z14CreateTweakersPN6glitch7IDeviceE+0x48>
  528e34:	e12fff32 	blx	r2
  528e38:	e7963007 	ldr	r3, [r6, r7]
  528e3c:	e2855001 	add	r5, r5, #1	; 0x1
  528e40:	e584000c 	str	r0, [r4, #12]
  528e44:	e2844014 	add	r4, r4, #20	; 0x14
  528e48:	e5933000 	ldr	r3, [r3]
  528e4c:	e1550003 	cmp	r5, r3
  528e50:	3afffff0 	bcc	528e18 <_Z14CreateTweakersPN6glitch7IDeviceE+0x58>
  528e54:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  528e58:	0095c6d4 	.word	0x0095c6d4
  528e5c:	000040c8 	.word	0x000040c8
  528e60:	00002594 	.word	0x00002594
