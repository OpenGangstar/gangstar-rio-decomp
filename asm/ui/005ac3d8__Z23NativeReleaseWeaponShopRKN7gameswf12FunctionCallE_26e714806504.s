/* _Z23NativeReleaseWeaponShopRKN7gameswf12FunctionCallE
 * NativeReleaseWeaponShop(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16157
 * Address: 0x005ac3d8  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16157
 * Status: analysis listing
 */

005ac3d8 <_Z23NativeReleaseWeaponShopRKN7gameswf12FunctionCallE>:
  5ac3d8:	e92d4070 	push	{r4, r5, r6, lr}
  5ac3dc:	ebf792be 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5ac3e0:	eb001a56 	bl	5b2d40 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v>
  5ac3e4:	e5d0400c 	ldrb	r4, [r0, #12]
  5ac3e8:	e3540000 	cmp	r4, #0	; 0x0
  5ac3ec:	0a00000b 	beq	5ac420 <_Z23NativeReleaseWeaponShopRKN7gameswf12FunctionCallE+0x48>
  5ac3f0:	e59f3068 	ldr	r3, [pc, #104]	; 5ac460 <_Z23NativeReleaseWeaponShopRKN7gameswf12FunctionCallE+0x88>
  5ac3f4:	e79f3003 	ldr	r3, [pc, r3]
  5ac3f8:	e5d34000 	ldrb	r4, [r3]
  5ac3fc:	e3540000 	cmp	r4, #0	; 0x0
  5ac400:	0a000011 	beq	5ac44c <_Z23NativeReleaseWeaponShopRKN7gameswf12FunctionCallE+0x74>
  5ac404:	ebf79180 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ac408:	e3a01000 	mov	r1, #0	; 0x0
  5ac40c:	eb006554 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  5ac410:	ebf7917d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ac414:	e3e03000 	mvn	r3, #0	; 0x0
  5ac418:	e58030e4 	str	r3, [r0, #228]
  5ac41c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ac420:	ebf791fe 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5ac424:	e59f1038 	ldr	r1, [pc, #56]	; 5ac464 <_Z23NativeReleaseWeaponShopRKN7gameswf12FunctionCallE+0x8c>
  5ac428:	e1a02004 	mov	r2, r4
  5ac42c:	e08f1001 	add	r1, pc, r1
  5ac430:	ebfea8bf 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5ac434:	e1a05000 	mov	r5, r0
  5ac438:	ebfb5c93 	bl	48368c <_ZN6Script3runEv>
  5ac43c:	e1a00005 	mov	r0, r5
  5ac440:	e1a01004 	mov	r1, r4
  5ac444:	ebfb5b7a 	bl	483234 <_ZN6Script6updateEi>
  5ac448:	eaffffed 	b	5ac404 <_Z23NativeReleaseWeaponShopRKN7gameswf12FunctionCallE+0x2c>
  5ac44c:	ebf791f3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5ac450:	e59f1010 	ldr	r1, [pc, #16]	; 5ac468 <_Z23NativeReleaseWeaponShopRKN7gameswf12FunctionCallE+0x90>
  5ac454:	e1a02004 	mov	r2, r4
  5ac458:	e08f1001 	add	r1, pc, r1
  5ac45c:	eafffff3 	b	5ac430 <_Z23NativeReleaseWeaponShopRKN7gameswf12FunctionCallE+0x58>
  5ac460:	008dcde0 	.word	0x008dcde0
  5ac464:	0079c548 	.word	0x0079c548
  5ac468:	00781440 	.word	0x00781440
