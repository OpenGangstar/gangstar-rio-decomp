/* _ZN11CHudManager18toggleSnipingScopeEb
 * CHudManager::toggleSnipingScope(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6185
 * Address: 0x00424964  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 6185
 * Status: analysis listing
 */

00424964 <_ZN11CHudManager18toggleSnipingScopeEb>:
  424964:	e3510000 	cmp	r1, #0	; 0x0
  424968:	e92d4010 	push	{r4, lr}
  42496c:	1a000005 	bne	424988 <_ZN11CHudManager18toggleSnipingScopeEb+0x24>
  424970:	e59030ac 	ldr	r3, [r0, #172]
  424974:	e1a00003 	mov	r0, r3
  424978:	e5933000 	ldr	r3, [r3]
  42497c:	e1a0e00f 	mov	lr, pc
  424980:	e593f010 	ldr	pc, [r3, #16]
  424984:	e8bd8010 	pop	{r4, pc}
  424988:	e59030ac 	ldr	r3, [r0, #172]
  42498c:	e1a00003 	mov	r0, r3
  424990:	e5933000 	ldr	r3, [r3]
  424994:	e1a0e00f 	mov	lr, pc
  424998:	e593f014 	ldr	pc, [r3, #20]
  42499c:	e8bd8010 	pop	{r4, pc}
