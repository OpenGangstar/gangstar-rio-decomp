/* _ZNK13DevPayToCheat4isOnEv
 * DevPayToCheat::isOn() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12398
 * Address: 0x003bb0e8  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:DevPayToCheat
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12398
 * Status: analysis listing
 */

003bb0e8 <_ZNK13DevPayToCheat4isOnEv>:
  3bb0e8:	e92d4010 	push	{r4, lr}
  3bb0ec:	e59f409c 	ldr	r4, [pc, #156]	; 3bb190 <_ZNK13DevPayToCheat4isOnEv+0xa8>
  3bb0f0:	e5903000 	ldr	r3, [r0]
  3bb0f4:	e08f4004 	add	r4, pc, r4
  3bb0f8:	e3530007 	cmp	r3, #7	; 0x7
  3bb0fc:	908ff103 	addls	pc, pc, r3, lsl #2
  3bb100:	ea00000b 	b	3bb134 <_ZNK13DevPayToCheat4isOnEv+0x4c>
  3bb104:	ea00000c 	b	3bb13c <_ZNK13DevPayToCheat4isOnEv+0x54>
  3bb108:	ea000010 	b	3bb150 <_ZNK13DevPayToCheat4isOnEv+0x68>
  3bb10c:	ea000016 	b	3bb16c <_ZNK13DevPayToCheat4isOnEv+0x84>
  3bb110:	ea000007 	b	3bb134 <_ZNK13DevPayToCheat4isOnEv+0x4c>
  3bb114:	ea000006 	b	3bb134 <_ZNK13DevPayToCheat4isOnEv+0x4c>
  3bb118:	ea000005 	b	3bb134 <_ZNK13DevPayToCheat4isOnEv+0x4c>
  3bb11c:	ea000017 	b	3bb180 <_ZNK13DevPayToCheat4isOnEv+0x98>
  3bb120:	eaffffff 	b	3bb124 <_ZNK13DevPayToCheat4isOnEv+0x3c>
  3bb124:	e59f3068 	ldr	r3, [pc, #104]	; 3bb194 <_ZNK13DevPayToCheat4isOnEv+0xac>
  3bb128:	e7943003 	ldr	r3, [r4, r3]
  3bb12c:	e5d30000 	ldrb	r0, [r3]
  3bb130:	e8bd8010 	pop	{r4, pc}
  3bb134:	e3a00000 	mov	r0, #0	; 0x0
  3bb138:	e8bd8010 	pop	{r4, pc}
  3bb13c:	e59f3054 	ldr	r3, [pc, #84]	; 3bb198 <_ZNK13DevPayToCheat4isOnEv+0xb0>
  3bb140:	e7943003 	ldr	r3, [r4, r3]
  3bb144:	e5933000 	ldr	r3, [r3]
  3bb148:	e5d309b1 	ldrb	r0, [r3, #2481]
  3bb14c:	e8bd8010 	pop	{r4, pc}
  3bb150:	ebff5733 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3bb154:	e59f303c 	ldr	r3, [pc, #60]	; 3bb198 <_ZNK13DevPayToCheat4isOnEv+0xb0>
  3bb158:	e7943003 	ldr	r3, [r4, r3]
  3bb15c:	e5933000 	ldr	r3, [r3]
  3bb160:	e5931700 	ldr	r1, [r3, #1792]
  3bb164:	e8bd4010 	pop	{r4, lr}
  3bb168:	ea024193 	b	44b7bc <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  3bb16c:	e59f3024 	ldr	r3, [pc, #36]	; 3bb198 <_ZNK13DevPayToCheat4isOnEv+0xb0>
  3bb170:	e7943003 	ldr	r3, [r4, r3]
  3bb174:	e5933000 	ldr	r3, [r3]
  3bb178:	e5d30c0c 	ldrb	r0, [r3, #3084]
  3bb17c:	e8bd8010 	pop	{r4, pc}
  3bb180:	e59f3014 	ldr	r3, [pc, #20]	; 3bb19c <_ZNK13DevPayToCheat4isOnEv+0xb4>
  3bb184:	e7943003 	ldr	r3, [r4, r3]
  3bb188:	e5d30000 	ldrb	r0, [r3]
  3bb18c:	e8bd8010 	pop	{r4, pc}
  3bb190:	00aca3b0 	.word	0x00aca3b0
  3bb194:	0000389c 	.word	0x0000389c
  3bb198:	00003748 	.word	0x00003748
  3bb19c:	000005fc 	.word	0x000005fc
