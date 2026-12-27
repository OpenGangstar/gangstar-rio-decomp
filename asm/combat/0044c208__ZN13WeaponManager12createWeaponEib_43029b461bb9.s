/* _ZN13WeaponManager12createWeaponEib
 * WeaponManager::createWeapon(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32819
 * Address: 0x0044c208  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 32819
 * Status: analysis listing
 */

0044c208 <_ZN13WeaponManager12createWeaponEib>:
  44c208:	e2400001 	sub	r0, r0, #1	; 0x1
  44c20c:	e350002a 	cmp	r0, #42	; 0x2a
  44c210:	e92d4010 	push	{r4, lr}
  44c214:	8a000013 	bhi	44c268 <_ZN13WeaponManager12createWeaponEib+0x60>
  44c218:	e59f3054 	ldr	r3, [pc, #84]	; 44c274 <_ZN13WeaponManager12createWeaponEib+0x6c>
  44c21c:	e08f3003 	add	r3, pc, r3
  44c220:	e7931100 	ldr	r1, [r3, r0, lsl #2]
  44c224:	e3510000 	cmp	r1, #0	; 0x0
  44c228:	ba00000e 	blt	44c268 <_ZN13WeaponManager12createWeaponEib+0x60>
  44c22c:	e59f3044 	ldr	r3, [pc, #68]	; 44c278 <_ZN13WeaponManager12createWeaponEib+0x70>
  44c230:	e79f0003 	ldr	r0, [pc, r3]
  44c234:	eb0644a0 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  44c238:	e2504000 	subs	r4, r0, #0	; 0x0
  44c23c:	0a000007 	beq	44c260 <_ZN13WeaponManager12createWeaponEib+0x58>
  44c240:	e5943024 	ldr	r3, [r4, #36]
  44c244:	e3530000 	cmp	r3, #0	; 0x0
  44c248:	0a000004 	beq	44c260 <_ZN13WeaponManager12createWeaponEib+0x58>
  44c24c:	e1a00003 	mov	r0, r3
  44c250:	e3a01000 	mov	r1, #0	; 0x0
  44c254:	e5933000 	ldr	r3, [r3]
  44c258:	e1a0e00f 	mov	lr, pc
  44c25c:	e593f054 	ldr	pc, [r3, #84]
  44c260:	e1a00004 	mov	r0, r4
  44c264:	e8bd8010 	pop	{r4, pc}
  44c268:	e3a04000 	mov	r4, #0	; 0x0
  44c26c:	e1a00004 	mov	r0, r4
  44c270:	e8bd8010 	pop	{r4, pc}
  44c274:	008eb384 	.word	0x008eb384
  44c278:	00a3c874 	.word	0x00a3c874
