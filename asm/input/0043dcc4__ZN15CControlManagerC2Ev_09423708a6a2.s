/* _ZN15CControlManagerC2Ev
 * CControlManager::CControlManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23650
 * Address: 0x0043dcc4  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 23650
 * Status: analysis listing
 */

0043dcc4 <_ZN15CControlManagerC2Ev>:
  43dcc4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43dcc8:	e59f50ec 	ldr	r5, [pc, #236]	; 43ddbc <_ZN15CControlManagerC2Ev+0xf8>
  43dccc:	e1a04000 	mov	r4, r0
  43dcd0:	e3a06001 	mov	r6, #1	; 0x1
  43dcd4:	e08f5005 	add	r5, pc, r5
  43dcd8:	e3a0c000 	mov	ip, #0	; 0x0
  43dcdc:	e1a01005 	mov	r1, r5
  43dce0:	e580c02c 	str	ip, [r0, #44]
  43dce4:	e580c000 	str	ip, [r0]
  43dce8:	e1a03006 	mov	r3, r6
  43dcec:	e580c004 	str	ip, [r0, #4]
  43dcf0:	e3a02029 	mov	r2, #41	; 0x29
  43dcf4:	e580c008 	str	ip, [r0, #8]
  43dcf8:	e580c010 	str	ip, [r0, #16]
  43dcfc:	e3e00000 	mvn	r0, #0	; 0x0
  43dd00:	e5c4c020 	strb	ip, [r4, #32]
  43dd04:	e5c4c021 	strb	ip, [r4, #33]
  43dd08:	e5c4c023 	strb	ip, [r4, #35]
  43dd0c:	e584c024 	str	ip, [r4, #36]
  43dd10:	e5840028 	str	r0, [r4, #40]
  43dd14:	e3a0000c 	mov	r0, #12	; 0xc
  43dd18:	e5c46022 	strb	r6, [r4, #34]
  43dd1c:	ebfd3962 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43dd20:	e1a07000 	mov	r7, r0
  43dd24:	eb000da1 	bl	4413b0 <_ZN20OnFootControlHandlerC1Ev>
  43dd28:	e1a01005 	mov	r1, r5
  43dd2c:	e1a03006 	mov	r3, r6
  43dd30:	e5847004 	str	r7, [r4, #4]
  43dd34:	e3a0202a 	mov	r2, #42	; 0x2a
  43dd38:	e3a00024 	mov	r0, #36	; 0x24
  43dd3c:	ebfd395a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43dd40:	e1a07000 	mov	r7, r0
  43dd44:	eb000316 	bl	43e9a4 <_ZN21DrivingControlHandlerC1Ev>
  43dd48:	e1a01005 	mov	r1, r5
  43dd4c:	e1a03006 	mov	r3, r6
  43dd50:	e5847008 	str	r7, [r4, #8]
  43dd54:	e3a0202b 	mov	r2, #43	; 0x2b
  43dd58:	e3a00028 	mov	r0, #40	; 0x28
  43dd5c:	ebfd3952 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43dd60:	e1a07000 	mov	r7, r0
  43dd64:	eb0006b9 	bl	43f850 <_ZN20FlyingControlHandlerC1Ev>
  43dd68:	e1a01005 	mov	r1, r5
  43dd6c:	e1a03006 	mov	r3, r6
  43dd70:	e584700c 	str	r7, [r4, #12]
  43dd74:	e3a0202c 	mov	r2, #44	; 0x2c
  43dd78:	e3a00008 	mov	r0, #8	; 0x8
  43dd7c:	ebfd394a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43dd80:	e1a07000 	mov	r7, r0
  43dd84:	eb001104 	bl	44219c <_ZN20SniperControlHandlerC1Ev>
  43dd88:	e1a01005 	mov	r1, r5
  43dd8c:	e1a03006 	mov	r3, r6
  43dd90:	e3a0202d 	mov	r2, #45	; 0x2d
  43dd94:	e5847010 	str	r7, [r4, #16]
  43dd98:	e3a00028 	mov	r0, #40	; 0x28
  43dd9c:	ebfd3942 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43dda0:	e1a05000 	mov	r5, r0
  43dda4:	eb000a21 	bl	440630 <_ZN21JetpackControlHandlerC1Ev>
  43dda8:	e1a00004 	mov	r0, r4
  43ddac:	e5845018 	str	r5, [r4, #24]
  43ddb0:	eb0000a3 	bl	43e044 <_ZN15CControlManager4initEv>
  43ddb4:	e1a00004 	mov	r0, r4
  43ddb8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43ddbc:	008f8a98 	.word	0x008f8a98
