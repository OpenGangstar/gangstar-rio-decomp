/* _ZN15CControlManagerC1Ev
 * CControlManager::CControlManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34616
 * Address: 0x0043ddc0  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 34616
 * Status: analysis listing
 */

0043ddc0 <_ZN15CControlManagerC1Ev>:
  43ddc0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43ddc4:	e59f50ec 	ldr	r5, [pc, #236]	; 43deb8 <_ZN15CControlManagerC1Ev+0xf8>
  43ddc8:	e1a04000 	mov	r4, r0
  43ddcc:	e3a06001 	mov	r6, #1	; 0x1
  43ddd0:	e08f5005 	add	r5, pc, r5
  43ddd4:	e3a0c000 	mov	ip, #0	; 0x0
  43ddd8:	e1a01005 	mov	r1, r5
  43dddc:	e580c02c 	str	ip, [r0, #44]
  43dde0:	e580c000 	str	ip, [r0]
  43dde4:	e1a03006 	mov	r3, r6
  43dde8:	e580c004 	str	ip, [r0, #4]
  43ddec:	e3a02029 	mov	r2, #41	; 0x29
  43ddf0:	e580c008 	str	ip, [r0, #8]
  43ddf4:	e580c010 	str	ip, [r0, #16]
  43ddf8:	e3e00000 	mvn	r0, #0	; 0x0
  43ddfc:	e5c4c020 	strb	ip, [r4, #32]
  43de00:	e5c4c021 	strb	ip, [r4, #33]
  43de04:	e5c4c023 	strb	ip, [r4, #35]
  43de08:	e584c024 	str	ip, [r4, #36]
  43de0c:	e5840028 	str	r0, [r4, #40]
  43de10:	e3a0000c 	mov	r0, #12	; 0xc
  43de14:	e5c46022 	strb	r6, [r4, #34]
  43de18:	ebfd3923 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43de1c:	e1a07000 	mov	r7, r0
  43de20:	eb000d62 	bl	4413b0 <_ZN20OnFootControlHandlerC1Ev>
  43de24:	e1a01005 	mov	r1, r5
  43de28:	e1a03006 	mov	r3, r6
  43de2c:	e5847004 	str	r7, [r4, #4]
  43de30:	e3a0202a 	mov	r2, #42	; 0x2a
  43de34:	e3a00024 	mov	r0, #36	; 0x24
  43de38:	ebfd391b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43de3c:	e1a07000 	mov	r7, r0
  43de40:	eb0002d7 	bl	43e9a4 <_ZN21DrivingControlHandlerC1Ev>
  43de44:	e1a01005 	mov	r1, r5
  43de48:	e1a03006 	mov	r3, r6
  43de4c:	e5847008 	str	r7, [r4, #8]
  43de50:	e3a0202b 	mov	r2, #43	; 0x2b
  43de54:	e3a00028 	mov	r0, #40	; 0x28
  43de58:	ebfd3913 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43de5c:	e1a07000 	mov	r7, r0
  43de60:	eb00067a 	bl	43f850 <_ZN20FlyingControlHandlerC1Ev>
  43de64:	e1a01005 	mov	r1, r5
  43de68:	e1a03006 	mov	r3, r6
  43de6c:	e584700c 	str	r7, [r4, #12]
  43de70:	e3a0202c 	mov	r2, #44	; 0x2c
  43de74:	e3a00008 	mov	r0, #8	; 0x8
  43de78:	ebfd390b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43de7c:	e1a07000 	mov	r7, r0
  43de80:	eb0010c5 	bl	44219c <_ZN20SniperControlHandlerC1Ev>
  43de84:	e1a01005 	mov	r1, r5
  43de88:	e1a03006 	mov	r3, r6
  43de8c:	e3a0202d 	mov	r2, #45	; 0x2d
  43de90:	e5847010 	str	r7, [r4, #16]
  43de94:	e3a00028 	mov	r0, #40	; 0x28
  43de98:	ebfd3903 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43de9c:	e1a05000 	mov	r5, r0
  43dea0:	eb0009e2 	bl	440630 <_ZN21JetpackControlHandlerC1Ev>
  43dea4:	e1a00004 	mov	r0, r4
  43dea8:	e5845018 	str	r5, [r4, #24]
  43deac:	eb000064 	bl	43e044 <_ZN15CControlManager4initEv>
  43deb0:	e1a00004 	mov	r0, r4
  43deb4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43deb8:	008f899c 	.word	0x008f899c
