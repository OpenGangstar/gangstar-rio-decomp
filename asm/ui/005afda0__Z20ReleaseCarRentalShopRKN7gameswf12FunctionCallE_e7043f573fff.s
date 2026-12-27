/* _Z20ReleaseCarRentalShopRKN7gameswf12FunctionCallE
 * ReleaseCarRentalShop(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1387
 * Address: 0x005afda0  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1387
 * Status: analysis listing
 */

005afda0 <_Z20ReleaseCarRentalShopRKN7gameswf12FunctionCallE>:
  5afda0:	e59f3080 	ldr	r3, [pc, #128]	; 5afe28 <_Z20ReleaseCarRentalShopRKN7gameswf12FunctionCallE+0x88>
  5afda4:	e92d4070 	push	{r4, r5, r6, lr}
  5afda8:	e79f3003 	ldr	r3, [pc, r3]
  5afdac:	e5d34000 	ldrb	r4, [r3]
  5afdb0:	e3540000 	cmp	r4, #0	; 0x0
  5afdb4:	0a000010 	beq	5afdfc <_Z20ReleaseCarRentalShopRKN7gameswf12FunctionCallE+0x5c>
  5afdb8:	ebf78398 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5afdbc:	e59f1068 	ldr	r1, [pc, #104]	; 5afe2c <_Z20ReleaseCarRentalShopRKN7gameswf12FunctionCallE+0x8c>
  5afdc0:	e3a02000 	mov	r2, #0	; 0x0
  5afdc4:	e08f1001 	add	r1, pc, r1
  5afdc8:	ebfe9a59 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5afdcc:	e1a04000 	mov	r4, r0
  5afdd0:	ebfb4e2d 	bl	48368c <_ZN6Script3runEv>
  5afdd4:	e1a00004 	mov	r0, r4
  5afdd8:	e3a01000 	mov	r1, #0	; 0x0
  5afddc:	ebfb4d14 	bl	483234 <_ZN6Script6updateEi>
  5afde0:	ebf78309 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5afde4:	e3e03000 	mvn	r3, #0	; 0x0
  5afde8:	e58030e4 	str	r3, [r0, #228]
  5afdec:	ebf78306 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5afdf0:	e3a01000 	mov	r1, #0	; 0x0
  5afdf4:	e8bd4070 	pop	{r4, r5, r6, lr}
  5afdf8:	ea0056d9 	b	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  5afdfc:	ebf78387 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5afe00:	e59f1028 	ldr	r1, [pc, #40]	; 5afe30 <_Z20ReleaseCarRentalShopRKN7gameswf12FunctionCallE+0x90>
  5afe04:	e1a02004 	mov	r2, r4
  5afe08:	e08f1001 	add	r1, pc, r1
  5afe0c:	ebfe9a48 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5afe10:	e1a05000 	mov	r5, r0
  5afe14:	ebfb4e1c 	bl	48368c <_ZN6Script3runEv>
  5afe18:	e1a00005 	mov	r0, r5
  5afe1c:	e1a01004 	mov	r1, r4
  5afe20:	ebfb4d03 	bl	483234 <_ZN6Script6updateEi>
  5afe24:	eaffffed 	b	5afde0 <_Z20ReleaseCarRentalShopRKN7gameswf12FunctionCallE+0x40>
  5afe28:	008d942c 	.word	0x008d942c
  5afe2c:	007a0688 	.word	0x007a0688
  5afe30:	0077d570 	.word	0x0077d570
