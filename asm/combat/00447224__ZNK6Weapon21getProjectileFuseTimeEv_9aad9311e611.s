/* _ZNK6Weapon21getProjectileFuseTimeEv
 * Weapon::getProjectileFuseTime() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22245
 * Address: 0x00447224  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22245
 * Status: analysis listing
 */

00447224 <_ZNK6Weapon21getProjectileFuseTimeEv>:
  447224:	e92d4010 	push	{r4, lr}
  447228:	e1a04000 	mov	r4, r0
  44722c:	eb000b18 	bl	449e94 <_ZNK6Weapon12isProjectileEv>
  447230:	e3500000 	cmp	r0, #0	; 0x0
  447234:	0a000003 	beq	447248 <_ZNK6Weapon21getProjectileFuseTimeEv+0x24>
  447238:	e5943100 	ldr	r3, [r4, #256]
  44723c:	e3530000 	cmp	r3, #0	; 0x0
  447240:	15930094 	ldrne	r0, [r3, #148]
  447244:	18bd8010 	popne	{r4, pc}
  447248:	e3a00000 	mov	r0, #0	; 0x0
  44724c:	e8bd8010 	pop	{r4, pc}
