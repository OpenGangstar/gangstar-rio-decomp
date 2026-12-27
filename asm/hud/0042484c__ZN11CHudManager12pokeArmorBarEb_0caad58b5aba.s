/* _ZN11CHudManager12pokeArmorBarEb
 * CHudManager::pokeArmorBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20441
 * Address: 0x0042484c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 20441
 * Status: analysis listing
 */

0042484c <_ZN11CHudManager12pokeArmorBarEb>:
  42484c:	e92d4010 	push	{r4, lr}
  424850:	e59030d4 	ldr	r3, [r0, #212]
  424854:	e3510000 	cmp	r1, #0	; 0x0
  424858:	e3a020ff 	mov	r2, #255	; 0xff
  42485c:	e1a04000 	mov	r4, r0
  424860:	e5832054 	str	r2, [r3, #84]
  424864:	e3a02000 	mov	r2, #0	; 0x0
  424868:	e5832040 	str	r2, [r3, #64]
  42486c:	0a000003 	beq	424880 <_ZN11CHudManager12pokeArmorBarEb+0x34>
  424870:	e59000d4 	ldr	r0, [r0, #212]
  424874:	e3a010fa 	mov	r1, #250	; 0xfa
  424878:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  42487c:	eb0017e5 	bl	42a818 <_ZN5Gauge12triggerFlashEii>
  424880:	e59430cc 	ldr	r3, [r4, #204]
  424884:	e3a02000 	mov	r2, #0	; 0x0
  424888:	e3a010ff 	mov	r1, #255	; 0xff
  42488c:	e5832040 	str	r2, [r3, #64]
  424890:	e5831054 	str	r1, [r3, #84]
  424894:	e59430d0 	ldr	r3, [r4, #208]
  424898:	e5831054 	str	r1, [r3, #84]
  42489c:	e5832040 	str	r2, [r3, #64]
  4248a0:	e8bd8010 	pop	{r4, pc}
