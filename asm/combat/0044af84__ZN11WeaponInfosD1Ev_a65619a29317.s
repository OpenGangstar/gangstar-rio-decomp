/* _ZN11WeaponInfosD1Ev
 * WeaponInfos::~WeaponInfos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12197
 * Address: 0x0044af84  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponInfos
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12197
 * Status: analysis listing
 */

0044af84 <_ZN11WeaponInfosD1Ev>:
  44af84:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44af88:	e1a07000 	mov	r7, r0
  44af8c:	e3a06000 	mov	r6, #0	; 0x0
  44af90:	e1a04000 	mov	r4, r0
  44af94:	e28050b0 	add	r5, r0, #176	; 0xb0
  44af98:	e4943004 	ldr	r3, [r4], #4
  44af9c:	e3530000 	cmp	r3, #0	; 0x0
  44afa0:	e1a00003 	mov	r0, r3
  44afa4:	0a000003 	beq	44afb8 <_ZN11WeaponInfosD1Ev+0x34>
  44afa8:	e5933000 	ldr	r3, [r3]
  44afac:	e1a0e00f 	mov	lr, pc
  44afb0:	e593f020 	ldr	pc, [r3, #32]
  44afb4:	e5046004 	str	r6, [r4, #-4]
  44afb8:	e1540005 	cmp	r4, r5
  44afbc:	1afffff5 	bne	44af98 <_ZN11WeaponInfosD1Ev+0x14>
  44afc0:	e1a00007 	mov	r0, r7
  44afc4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
