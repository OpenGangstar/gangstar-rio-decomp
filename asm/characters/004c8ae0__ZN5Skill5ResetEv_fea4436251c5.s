/* _ZN5Skill5ResetEv
 * Skill::Reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28027
 * Address: 0x004c8ae0  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28027
 * Status: analysis listing
 */

004c8ae0 <_ZN5Skill5ResetEv>:
  4c8ae0:	e92d4070 	push	{r4, r5, r6, lr}
  4c8ae4:	e5906004 	ldr	r6, [r0, #4]
  4c8ae8:	e1a04000 	mov	r4, r0
  4c8aec:	e3560000 	cmp	r6, #0	; 0x0
  4c8af0:	d8bd8070 	pople	{r4, r5, r6, pc}
  4c8af4:	e1a03006 	mov	r3, r6
  4c8af8:	e3a05000 	mov	r5, #0	; 0x0
  4c8afc:	e3530000 	cmp	r3, #0	; 0x0
  4c8b00:	e2432001 	sub	r2, r3, #1	; 0x1
  4c8b04:	e1a00004 	mov	r0, r4
  4c8b08:	e2855001 	add	r5, r5, #1	; 0x1
  4c8b0c:	da000007 	ble	4c8b30 <_ZN5Skill5ResetEv+0x50>
  4c8b10:	e5943000 	ldr	r3, [r4]
  4c8b14:	e5842004 	str	r2, [r4, #4]
  4c8b18:	e1a0e00f 	mov	lr, pc
  4c8b1c:	e593f000 	ldr	pc, [r3]
  4c8b20:	e5943000 	ldr	r3, [r4]
  4c8b24:	e1a00004 	mov	r0, r4
  4c8b28:	e1a0e00f 	mov	lr, pc
  4c8b2c:	e593f008 	ldr	pc, [r3, #8]
  4c8b30:	e1550006 	cmp	r5, r6
  4c8b34:	08bd8070 	popeq	{r4, r5, r6, pc}
  4c8b38:	e5943004 	ldr	r3, [r4, #4]
  4c8b3c:	eaffffee 	b	4c8afc <_ZN5Skill5ResetEv+0x1c>
