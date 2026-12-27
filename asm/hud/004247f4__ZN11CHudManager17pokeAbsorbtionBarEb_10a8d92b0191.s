/* _ZN11CHudManager17pokeAbsorbtionBarEb
 * CHudManager::pokeAbsorbtionBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24461
 * Address: 0x004247f4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 24461
 * Status: analysis listing
 */

004247f4 <_ZN11CHudManager17pokeAbsorbtionBarEb>:
  4247f4:	e92d4010 	push	{r4, lr}
  4247f8:	e59030d0 	ldr	r3, [r0, #208]
  4247fc:	e3510000 	cmp	r1, #0	; 0x0
  424800:	e3a020ff 	mov	r2, #255	; 0xff
  424804:	e1a04000 	mov	r4, r0
  424808:	e5832054 	str	r2, [r3, #84]
  42480c:	e3a02000 	mov	r2, #0	; 0x0
  424810:	e5832040 	str	r2, [r3, #64]
  424814:	0a000003 	beq	424828 <_ZN11CHudManager17pokeAbsorbtionBarEb+0x34>
  424818:	e59000d0 	ldr	r0, [r0, #208]
  42481c:	e3a010fa 	mov	r1, #250	; 0xfa
  424820:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  424824:	eb0017fb 	bl	42a818 <_ZN5Gauge12triggerFlashEii>
  424828:	e59430d4 	ldr	r3, [r4, #212]
  42482c:	e3a02000 	mov	r2, #0	; 0x0
  424830:	e3a010ff 	mov	r1, #255	; 0xff
  424834:	e5832040 	str	r2, [r3, #64]
  424838:	e5831054 	str	r1, [r3, #84]
  42483c:	e59430cc 	ldr	r3, [r4, #204]
  424840:	e5831054 	str	r1, [r3, #84]
  424844:	e5832040 	str	r2, [r3, #64]
  424848:	e8bd8010 	pop	{r4, pc}
