/* _ZN10EnvZoneMgr7GetZoneEPKc
 * EnvZoneMgr::GetZone(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 115
 * Address: 0x004899a0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 115
 * Status: analysis listing
 */

004899a0 <_ZN10EnvZoneMgr7GetZoneEPKc>:
  4899a0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4899a4:	e5908024 	ldr	r8, [r0, #36]
  4899a8:	e5906020 	ldr	r6, [r0, #32]
  4899ac:	e1a07001 	mov	r7, r1
  4899b0:	e0668008 	rsb	r8, r6, r8
  4899b4:	e1b08148 	asrs	r8, r8, #2
  4899b8:	0a00000c 	beq	4899f0 <_ZN10EnvZoneMgr7GetZoneEPKc+0x50>
  4899bc:	e3a04000 	mov	r4, #0	; 0x0
  4899c0:	ea000001 	b	4899cc <_ZN10EnvZoneMgr7GetZoneEPKc+0x2c>
  4899c4:	e1540008 	cmp	r4, r8
  4899c8:	0a000008 	beq	4899f0 <_ZN10EnvZoneMgr7GetZoneEPKc+0x50>
  4899cc:	e7965104 	ldr	r5, [r6, r4, lsl #2]
  4899d0:	e1a01007 	mov	r1, r7
  4899d4:	e2844001 	add	r4, r4, #1	; 0x1
  4899d8:	e5950030 	ldr	r0, [r5, #48]
  4899dc:	ebfb9e46 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  4899e0:	e3500000 	cmp	r0, #0	; 0x0
  4899e4:	0afffff6 	beq	4899c4 <_ZN10EnvZoneMgr7GetZoneEPKc+0x24>
  4899e8:	e1a00005 	mov	r0, r5
  4899ec:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4899f0:	e3a05000 	mov	r5, #0	; 0x0
  4899f4:	e1a00005 	mov	r0, r5
  4899f8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
