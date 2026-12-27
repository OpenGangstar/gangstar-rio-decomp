/* _ZN11WeaponInfosD2Ev
 * WeaponInfos::~WeaponInfos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24458
 * Address: 0x0044af40  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponInfos
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24458
 * Status: analysis listing
 */

0044af40 <_ZN11WeaponInfosD2Ev>:
  44af40:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44af44:	e1a07000 	mov	r7, r0
  44af48:	e3a06000 	mov	r6, #0	; 0x0
  44af4c:	e1a04000 	mov	r4, r0
  44af50:	e28050b0 	add	r5, r0, #176	; 0xb0
  44af54:	e4943004 	ldr	r3, [r4], #4
  44af58:	e3530000 	cmp	r3, #0	; 0x0
  44af5c:	e1a00003 	mov	r0, r3
  44af60:	0a000003 	beq	44af74 <_ZN11WeaponInfosD2Ev+0x34>
  44af64:	e5933000 	ldr	r3, [r3]
  44af68:	e1a0e00f 	mov	lr, pc
  44af6c:	e593f020 	ldr	pc, [r3, #32]
  44af70:	e5046004 	str	r6, [r4, #-4]
  44af74:	e1540005 	cmp	r4, r5
  44af78:	1afffff5 	bne	44af54 <_ZN11WeaponInfosD2Ev+0x14>
  44af7c:	e1a00007 	mov	r0, r7
  44af80:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
