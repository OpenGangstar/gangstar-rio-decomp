/* _ZN11CHudManager12showSpyGaugeEb
 * CHudManager::showSpyGauge(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21158
 * Address: 0x004242cc  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 21158
 * Status: analysis listing
 */

004242cc <_ZN11CHudManager12showSpyGaugeEb>:
  4242cc:	e92d4070 	push	{r4, r5, r6, lr}
  4242d0:	e1a04000 	mov	r4, r0
  4242d4:	e5900008 	ldr	r0, [r0, #8]
  4242d8:	e1a05001 	mov	r5, r1
  4242dc:	eb000989 	bl	426908 <_ZN11CWalkingHud12showSpyGaugeEb>
  4242e0:	e594000c 	ldr	r0, [r4, #12]
  4242e4:	e1a01005 	mov	r1, r5
  4242e8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4242ec:	eaff398e 	b	3f292c <_ZN11CDrivingHud12showSpyGaugeEb>
