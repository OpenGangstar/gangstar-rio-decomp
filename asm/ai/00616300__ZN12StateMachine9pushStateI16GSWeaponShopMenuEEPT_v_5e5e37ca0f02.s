/* _ZN12StateMachine9pushStateI16GSWeaponShopMenuEEPT_v
 * GSWeaponShopMenu* StateMachine::pushState<GSWeaponShopMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23829
 * Address: 0x00616300  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23829
 * Status: analysis listing
 */

00616300 <_ZN12StateMachine9pushStateI16GSWeaponShopMenuEEPT_v>:
  616300:	e59f1034 	ldr	r1, [pc, #52]	; 61633c <_ZN12StateMachine9pushStateI16GSWeaponShopMenuEEPT_v+0x3c>
  616304:	e3a0205f 	mov	r2, #95	; 0x5f
  616308:	e92d4070 	push	{r4, r5, r6, lr}
  61630c:	e3a03001 	mov	r3, #1	; 0x1
  616310:	e1a04000 	mov	r4, r0
  616314:	e08f1001 	add	r1, pc, r1
  616318:	e3a00038 	mov	r0, #56	; 0x38
  61631c:	ebf5d7e2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  616320:	e1a05000 	mov	r5, r0
  616324:	ebf6c4eb 	bl	3c76d8 <_ZN16GSWeaponShopMenuC1Ev>
  616328:	e1a00004 	mov	r0, r4
  61632c:	e1a01005 	mov	r1, r5
  616330:	ebf63fb3 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  616334:	e1a00005 	mov	r0, r5
  616338:	e8bd8070 	pop	{r4, r5, r6, pc}
  61633c:	0071413c 	.word	0x0071413c
