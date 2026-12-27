/* _Z24NativeReleaseRespectShopRKN7gameswf12FunctionCallE
 * NativeReleaseRespectShop(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35834
 * Address: 0x005ab1bc  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35834
 * Status: analysis listing
 */

005ab1bc <_Z24NativeReleaseRespectShopRKN7gameswf12FunctionCallE>:
  5ab1bc:	e59f3054 	ldr	r3, [pc, #84]	; 5ab218 <_Z24NativeReleaseRespectShopRKN7gameswf12FunctionCallE+0x5c>
  5ab1c0:	e92d4010 	push	{r4, lr}
  5ab1c4:	e79f3003 	ldr	r3, [pc, r3]
  5ab1c8:	e5d33000 	ldrb	r3, [r3]
  5ab1cc:	e3530000 	cmp	r3, #0	; 0x0
  5ab1d0:	0a000009 	beq	5ab1fc <_Z24NativeReleaseRespectShopRKN7gameswf12FunctionCallE+0x40>
  5ab1d4:	ebf79691 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5ab1d8:	e59f103c 	ldr	r1, [pc, #60]	; 5ab21c <_Z24NativeReleaseRespectShopRKN7gameswf12FunctionCallE+0x60>
  5ab1dc:	e3a02000 	mov	r2, #0	; 0x0
  5ab1e0:	e08f1001 	add	r1, pc, r1
  5ab1e4:	ebfead52 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5ab1e8:	e1a04000 	mov	r4, r0
  5ab1ec:	ebfb6126 	bl	48368c <_ZN6Script3runEv>
  5ab1f0:	e1a00004 	mov	r0, r4
  5ab1f4:	e3a01000 	mov	r1, #0	; 0x0
  5ab1f8:	ebfb600d 	bl	483234 <_ZN6Script6updateEi>
  5ab1fc:	ebf79602 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ab200:	e3e03000 	mvn	r3, #0	; 0x0
  5ab204:	e58030e4 	str	r3, [r0, #228]
  5ab208:	ebf795ff 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ab20c:	e3a01000 	mov	r1, #0	; 0x0
  5ab210:	e8bd4010 	pop	{r4, lr}
  5ab214:	ea0069d2 	b	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  5ab218:	008de010 	.word	0x008de010
  5ab21c:	007a4ec0 	.word	0x007a4ec0
