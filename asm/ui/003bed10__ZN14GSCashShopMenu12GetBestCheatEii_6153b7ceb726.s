/* _ZN14GSCashShopMenu12GetBestCheatEii
 * GSCashShopMenu::GetBestCheat(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30162
 * Address: 0x003bed10  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCashShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30162
 * Status: analysis listing
 */

003bed10 <_ZN14GSCashShopMenu12GetBestCheatEii>:
  3bed10:	e59f311c 	ldr	r3, [pc, #284]	; 3bee34 <_ZN14GSCashShopMenu12GetBestCheatEii+0x124>
  3bed14:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3bed18:	e79f3003 	ldr	r3, [pc, r3]
  3bed1c:	e1a04000 	mov	r4, r0
  3bed20:	e1a05001 	mov	r5, r1
  3bed24:	e5930000 	ldr	r0, [r3]
  3bed28:	e1a06002 	mov	r6, r2
  3bed2c:	eb03e266 	bl	4b76cc <_ZN6Player13getReputationEv>
  3bed30:	e1500005 	cmp	r0, r5
  3bed34:	ba000014 	blt	3bed8c <_ZN14GSCashShopMenu12GetBestCheatEii+0x7c>
  3bed38:	e5942018 	ldr	r2, [r4, #24]
  3bed3c:	e3083e39 	movw	r3, #36409	; 0x8e39
  3bed40:	e594c014 	ldr	ip, [r4, #20]
  3bed44:	e34338e3 	movt	r3, #14563	; 0x38e3
  3bed48:	e06c2002 	rsb	r2, ip, r2
  3bed4c:	e1a02142 	asr	r2, r2, #2
  3bed50:	e0020293 	mul	r2, r3, r2
  3bed54:	e3520000 	cmp	r2, #0	; 0x0
  3bed58:	13a03000 	movne	r3, #0	; 0x0
  3bed5c:	0a000014 	beq	3bedb4 <_ZN14GSCashShopMenu12GetBestCheatEii+0xa4>
  3bed60:	e0831183 	add	r1, r3, r3, lsl #3
  3bed64:	e1a08003 	mov	r8, r3
  3bed68:	e08c1101 	add	r1, ip, r1, lsl #2
  3bed6c:	e591101c 	ldr	r1, [r1, #28]
  3bed70:	e1510006 	cmp	r1, r6
  3bed74:	c1a03002 	movgt	r3, r2
  3bed78:	e2833001 	add	r3, r3, #1	; 0x1
  3bed7c:	e1530002 	cmp	r3, r2
  3bed80:	3afffff6 	bcc	3bed60 <_ZN14GSCashShopMenu12GetBestCheatEii+0x50>
  3bed84:	e1a00008 	mov	r0, r8
  3bed88:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3bed8c:	e5942018 	ldr	r2, [r4, #24]
  3bed90:	e308ae39 	movw	sl, #36409	; 0x8e39
  3bed94:	e5943014 	ldr	r3, [r4, #20]
  3bed98:	e343a8e3 	movt	sl, #14563	; 0x38e3
  3bed9c:	e0633002 	rsb	r3, r3, r2
  3beda0:	e1a03143 	asr	r3, r3, #2
  3beda4:	e003039a 	mul	r3, sl, r3
  3beda8:	e3530000 	cmp	r3, #0	; 0x0
  3bedac:	13a06000 	movne	r6, #0	; 0x0
  3bedb0:	1a000009 	bne	3beddc <_ZN14GSCashShopMenu12GetBestCheatEii+0xcc>
  3bedb4:	e3a00000 	mov	r0, #0	; 0x0
  3bedb8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3bedbc:	e5943014 	ldr	r3, [r4, #20]
  3bedc0:	e5942018 	ldr	r2, [r4, #24]
  3bedc4:	e0633002 	rsb	r3, r3, r2
  3bedc8:	e1a03143 	asr	r3, r3, #2
  3bedcc:	e003039a 	mul	r3, sl, r3
  3bedd0:	e2866001 	add	r6, r6, #1	; 0x1
  3bedd4:	e1560003 	cmp	r6, r3
  3bedd8:	2affffe9 	bcs	3bed84 <_ZN14GSCashShopMenu12GetBestCheatEii+0x74>
  3beddc:	e0867186 	add	r7, r6, r6, lsl #3
  3bede0:	eb02882d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3bede4:	e5943014 	ldr	r3, [r4, #20]
  3bede8:	e1a08006 	mov	r8, r6
  3bedec:	e1a07107 	lsl	r7, r7, #2
  3bedf0:	e0833007 	add	r3, r3, r7
  3bedf4:	e5931020 	ldr	r1, [r3, #32]
  3bedf8:	eb029081 	bl	463004 <_ZNK12StoryManager13getReputationEi>
  3bedfc:	eb028826 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3bee00:	e5943014 	ldr	r3, [r4, #20]
  3bee04:	e0837007 	add	r7, r3, r7
  3bee08:	e5971020 	ldr	r1, [r7, #32]
  3bee0c:	eb02907c 	bl	463004 <_ZNK12StoryManager13getReputationEi>
  3bee10:	e1550000 	cmp	r5, r0
  3bee14:	caffffe8 	bgt	3bedbc <_ZN14GSCashShopMenu12GetBestCheatEii+0xac>
  3bee18:	e5943014 	ldr	r3, [r4, #20]
  3bee1c:	e5946018 	ldr	r6, [r4, #24]
  3bee20:	e0636006 	rsb	r6, r3, r6
  3bee24:	e1a06146 	asr	r6, r6, #2
  3bee28:	e006069a 	mul	r6, sl, r6
  3bee2c:	e1a03006 	mov	r3, r6
  3bee30:	eaffffe6 	b	3bedd0 <_ZN14GSCashShopMenu12GetBestCheatEii+0xc0>
  3bee34:	00ac9ed4 	.word	0x00ac9ed4
