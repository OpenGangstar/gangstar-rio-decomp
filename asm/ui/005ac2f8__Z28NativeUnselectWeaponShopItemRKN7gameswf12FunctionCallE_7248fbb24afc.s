/* _Z28NativeUnselectWeaponShopItemRKN7gameswf12FunctionCallE
 * NativeUnselectWeaponShopItem(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27455
 * Address: 0x005ac2f8  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27455
 * Status: analysis listing
 */

005ac2f8 <_Z28NativeUnselectWeaponShopItemRKN7gameswf12FunctionCallE>:
  5ac2f8:	e59f203c 	ldr	r2, [pc, #60]	; 5ac33c <_Z28NativeUnselectWeaponShopItemRKN7gameswf12FunctionCallE+0x44>
  5ac2fc:	e3073af0 	movw	r3, #31472	; 0x7af0
  5ac300:	e92d4010 	push	{r4, lr}
  5ac304:	e79f2002 	ldr	r2, [pc, r2]
  5ac308:	e3403001 	movt	r3, #1	; 0x1
  5ac30c:	e5922000 	ldr	r2, [r2]
  5ac310:	e7923003 	ldr	r3, [r2, r3]
  5ac314:	e5933010 	ldr	r3, [r3, #16]
  5ac318:	e3530000 	cmp	r3, #0	; 0x0
  5ac31c:	08bd8010 	popeq	{r4, pc}
  5ac320:	e5933008 	ldr	r3, [r3, #8]
  5ac324:	e3530001 	cmp	r3, #1	; 0x1
  5ac328:	18bd8010 	popne	{r4, pc}
  5ac32c:	ebf792ea 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5ac330:	eb001a82 	bl	5b2d40 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v>
  5ac334:	e8bd4010 	pop	{r4, lr}
  5ac338:	eaf872ae 	b	3c8df8 <_ZN16GSWeaponShopMenu17clearSelectedItemEv>
  5ac33c:	008dd980 	.word	0x008dd980
