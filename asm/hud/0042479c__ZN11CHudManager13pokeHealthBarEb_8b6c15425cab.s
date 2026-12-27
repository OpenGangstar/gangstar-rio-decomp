/* _ZN11CHudManager13pokeHealthBarEb
 * CHudManager::pokeHealthBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7647
 * Address: 0x0042479c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 7647
 * Status: analysis listing
 */

0042479c <_ZN11CHudManager13pokeHealthBarEb>:
  42479c:	e92d4010 	push	{r4, lr}
  4247a0:	e59030cc 	ldr	r3, [r0, #204]
  4247a4:	e3510000 	cmp	r1, #0	; 0x0
  4247a8:	e3a020ff 	mov	r2, #255	; 0xff
  4247ac:	e1a04000 	mov	r4, r0
  4247b0:	e5832054 	str	r2, [r3, #84]
  4247b4:	e3a02000 	mov	r2, #0	; 0x0
  4247b8:	e5832040 	str	r2, [r3, #64]
  4247bc:	0a000003 	beq	4247d0 <_ZN11CHudManager13pokeHealthBarEb+0x34>
  4247c0:	e59000cc 	ldr	r0, [r0, #204]
  4247c4:	e3a010fa 	mov	r1, #250	; 0xfa
  4247c8:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  4247cc:	eb001811 	bl	42a818 <_ZN5Gauge12triggerFlashEii>
  4247d0:	e59430d4 	ldr	r3, [r4, #212]
  4247d4:	e3a02000 	mov	r2, #0	; 0x0
  4247d8:	e3a010ff 	mov	r1, #255	; 0xff
  4247dc:	e5832040 	str	r2, [r3, #64]
  4247e0:	e5831054 	str	r1, [r3, #84]
  4247e4:	e59430d0 	ldr	r3, [r4, #208]
  4247e8:	e5831054 	str	r1, [r3, #84]
  4247ec:	e5832040 	str	r2, [r3, #64]
  4247f0:	e8bd8010 	pop	{r4, pc}
