/* _Z21NativeReleaseCashShopRKN7gameswf12FunctionCallE
 * NativeReleaseCashShop(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15258
 * Address: 0x005ab220  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15258
 * Status: analysis listing
 */

005ab220 <_Z21NativeReleaseCashShopRKN7gameswf12FunctionCallE>:
  5ab220:	e59f3054 	ldr	r3, [pc, #84]	; 5ab27c <_Z21NativeReleaseCashShopRKN7gameswf12FunctionCallE+0x5c>
  5ab224:	e92d4010 	push	{r4, lr}
  5ab228:	e79f3003 	ldr	r3, [pc, r3]
  5ab22c:	e5d33000 	ldrb	r3, [r3]
  5ab230:	e3530000 	cmp	r3, #0	; 0x0
  5ab234:	0a000009 	beq	5ab260 <_Z21NativeReleaseCashShopRKN7gameswf12FunctionCallE+0x40>
  5ab238:	ebf79678 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5ab23c:	e59f103c 	ldr	r1, [pc, #60]	; 5ab280 <_Z21NativeReleaseCashShopRKN7gameswf12FunctionCallE+0x60>
  5ab240:	e3a02000 	mov	r2, #0	; 0x0
  5ab244:	e08f1001 	add	r1, pc, r1
  5ab248:	ebfead39 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5ab24c:	e1a04000 	mov	r4, r0
  5ab250:	ebfb610d 	bl	48368c <_ZN6Script3runEv>
  5ab254:	e1a00004 	mov	r0, r4
  5ab258:	e3a01000 	mov	r1, #0	; 0x0
  5ab25c:	ebfb5ff4 	bl	483234 <_ZN6Script6updateEi>
  5ab260:	ebf795e9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ab264:	e3e03000 	mvn	r3, #0	; 0x0
  5ab268:	e58030e4 	str	r3, [r0, #228]
  5ab26c:	ebf795e6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ab270:	e3a01000 	mov	r1, #0	; 0x0
  5ab274:	e8bd4010 	pop	{r4, lr}
  5ab278:	ea0069b9 	b	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  5ab27c:	008ddfac 	.word	0x008ddfac
  5ab280:	007a4e5c 	.word	0x007a4e5c
