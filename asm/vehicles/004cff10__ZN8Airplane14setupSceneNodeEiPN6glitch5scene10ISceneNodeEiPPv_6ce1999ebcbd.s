/* _ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Airplane::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3807
 * Address: 0x004cff10  Size: 0x324
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 3807
 * Status: analysis listing
 */

004cff10 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  4cff10:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4cff14:	e24dd044 	sub	sp, sp, #68	; 0x44
  4cff18:	e1a06000 	mov	r6, r0
  4cff1c:	e1a05002 	mov	r5, r2
  4cff20:	e59d4058 	ldr	r4, [sp, #88]
  4cff24:	e58d4000 	str	r4, [sp]
  4cff28:	eb0533b4 	bl	61ce00 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  4cff2c:	e5d63962 	ldrb	r3, [r6, #2402]
  4cff30:	e3530000 	cmp	r3, #0	; 0x0
  4cff34:	e1a07000 	mov	r7, r0
  4cff38:	1a00007f 	bne	4d013c <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x22c>
  4cff3c:	e59f22bc 	ldr	r2, [pc, #700]	; 4d0200 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2f0>
  4cff40:	e28d003c 	add	r0, sp, #60	; 0x3c
  4cff44:	e1a01005 	mov	r1, r5
  4cff48:	e08f2002 	add	r2, pc, r2
  4cff4c:	eb07229b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4cff50:	e59d303c 	ldr	r3, [sp, #60]
  4cff54:	e3530000 	cmp	r3, #0	; 0x0
  4cff58:	e5843064 	str	r3, [r4, #100]
  4cff5c:	0a000003 	beq	4cff70 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x60>
  4cff60:	e5932000 	ldr	r2, [r3]
  4cff64:	e512000c 	ldr	r0, [r2, #-12]
  4cff68:	e0830000 	add	r0, r3, r0
  4cff6c:	ebfae59a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4cff70:	e59f228c 	ldr	r2, [pc, #652]	; 4d0204 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2f4>
  4cff74:	e28d0038 	add	r0, sp, #56	; 0x38
  4cff78:	e1a01005 	mov	r1, r5
  4cff7c:	e08f2002 	add	r2, pc, r2
  4cff80:	eb07228e 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4cff84:	e59d3038 	ldr	r3, [sp, #56]
  4cff88:	e3530000 	cmp	r3, #0	; 0x0
  4cff8c:	e5843068 	str	r3, [r4, #104]
  4cff90:	0a000003 	beq	4cffa4 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x94>
  4cff94:	e5932000 	ldr	r2, [r3]
  4cff98:	e512000c 	ldr	r0, [r2, #-12]
  4cff9c:	e0830000 	add	r0, r3, r0
  4cffa0:	ebfae58d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4cffa4:	e59f225c 	ldr	r2, [pc, #604]	; 4d0208 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2f8>
  4cffa8:	e28d0034 	add	r0, sp, #52	; 0x34
  4cffac:	e1a01005 	mov	r1, r5
  4cffb0:	e08f2002 	add	r2, pc, r2
  4cffb4:	eb072281 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4cffb8:	e59d3034 	ldr	r3, [sp, #52]
  4cffbc:	e3530000 	cmp	r3, #0	; 0x0
  4cffc0:	e584306c 	str	r3, [r4, #108]
  4cffc4:	0a000003 	beq	4cffd8 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xc8>
  4cffc8:	e5932000 	ldr	r2, [r3]
  4cffcc:	e512000c 	ldr	r0, [r2, #-12]
  4cffd0:	e0830000 	add	r0, r3, r0
  4cffd4:	ebfae580 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4cffd8:	e59f222c 	ldr	r2, [pc, #556]	; 4d020c <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2fc>
  4cffdc:	e28d0030 	add	r0, sp, #48	; 0x30
  4cffe0:	e1a01005 	mov	r1, r5
  4cffe4:	e08f2002 	add	r2, pc, r2
  4cffe8:	eb072274 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4cffec:	e59d3030 	ldr	r3, [sp, #48]
  4cfff0:	e3530000 	cmp	r3, #0	; 0x0
  4cfff4:	e5843070 	str	r3, [r4, #112]
  4cfff8:	0a000003 	beq	4d000c <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xfc>
  4cfffc:	e5932000 	ldr	r2, [r3]
  4d0000:	e512000c 	ldr	r0, [r2, #-12]
  4d0004:	e0830000 	add	r0, r3, r0
  4d0008:	ebfae573 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d000c:	e59f21fc 	ldr	r2, [pc, #508]	; 4d0210 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x300>
  4d0010:	e28d001c 	add	r0, sp, #28	; 0x1c
  4d0014:	e1a01005 	mov	r1, r5
  4d0018:	e08f2002 	add	r2, pc, r2
  4d001c:	eb072267 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d0020:	e59d301c 	ldr	r3, [sp, #28]
  4d0024:	e3530000 	cmp	r3, #0	; 0x0
  4d0028:	e5843060 	str	r3, [r4, #96]
  4d002c:	0a000003 	beq	4d0040 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x130>
  4d0030:	e5932000 	ldr	r2, [r3]
  4d0034:	e512000c 	ldr	r0, [r2, #-12]
  4d0038:	e0830000 	add	r0, r3, r0
  4d003c:	ebfae566 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d0040:	e59f21cc 	ldr	r2, [pc, #460]	; 4d0214 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x304>
  4d0044:	e28d0018 	add	r0, sp, #24	; 0x18
  4d0048:	e1a01005 	mov	r1, r5
  4d004c:	e08f2002 	add	r2, pc, r2
  4d0050:	eb07225a 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d0054:	e59d3018 	ldr	r3, [sp, #24]
  4d0058:	e3530000 	cmp	r3, #0	; 0x0
  4d005c:	e5843044 	str	r3, [r4, #68]
  4d0060:	0a000003 	beq	4d0074 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x164>
  4d0064:	e5932000 	ldr	r2, [r3]
  4d0068:	e512000c 	ldr	r0, [r2, #-12]
  4d006c:	e0830000 	add	r0, r3, r0
  4d0070:	ebfae559 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d0074:	e59f219c 	ldr	r2, [pc, #412]	; 4d0218 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x308>
  4d0078:	e28d0014 	add	r0, sp, #20	; 0x14
  4d007c:	e1a01005 	mov	r1, r5
  4d0080:	e08f2002 	add	r2, pc, r2
  4d0084:	eb07224d 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d0088:	e59d3014 	ldr	r3, [sp, #20]
  4d008c:	e3530000 	cmp	r3, #0	; 0x0
  4d0090:	e5843074 	str	r3, [r4, #116]
  4d0094:	0a000003 	beq	4d00a8 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x198>
  4d0098:	e5932000 	ldr	r2, [r3]
  4d009c:	e512000c 	ldr	r0, [r2, #-12]
  4d00a0:	e0830000 	add	r0, r3, r0
  4d00a4:	ebfae54c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d00a8:	e59f216c 	ldr	r2, [pc, #364]	; 4d021c <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x30c>
  4d00ac:	e28d0010 	add	r0, sp, #16	; 0x10
  4d00b0:	e1a01005 	mov	r1, r5
  4d00b4:	e08f2002 	add	r2, pc, r2
  4d00b8:	eb072240 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d00bc:	e59d3010 	ldr	r3, [sp, #16]
  4d00c0:	e3530000 	cmp	r3, #0	; 0x0
  4d00c4:	e584307c 	str	r3, [r4, #124]
  4d00c8:	0a000003 	beq	4d00dc <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1cc>
  4d00cc:	e5932000 	ldr	r2, [r3]
  4d00d0:	e512000c 	ldr	r0, [r2, #-12]
  4d00d4:	e0830000 	add	r0, r3, r0
  4d00d8:	ebfae53f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d00dc:	e59f213c 	ldr	r2, [pc, #316]	; 4d0220 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x310>
  4d00e0:	e1a01005 	mov	r1, r5
  4d00e4:	e28d000c 	add	r0, sp, #12	; 0xc
  4d00e8:	e08f2002 	add	r2, pc, r2
  4d00ec:	eb072233 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d00f0:	e59d300c 	ldr	r3, [sp, #12]
  4d00f4:	e3530000 	cmp	r3, #0	; 0x0
  4d00f8:	e5843078 	str	r3, [r4, #120]
  4d00fc:	0a00000b 	beq	4d0130 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x220>
  4d0100:	e1a00003 	mov	r0, r3
  4d0104:	e3a01000 	mov	r1, #0	; 0x0
  4d0108:	e5933000 	ldr	r3, [r3]
  4d010c:	e1a0e00f 	mov	lr, pc
  4d0110:	e593f054 	ldr	pc, [r3, #84]
  4d0114:	e59d300c 	ldr	r3, [sp, #12]
  4d0118:	e3530000 	cmp	r3, #0	; 0x0
  4d011c:	0a000003 	beq	4d0130 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x220>
  4d0120:	e5932000 	ldr	r2, [r3]
  4d0124:	e512000c 	ldr	r0, [r2, #-12]
  4d0128:	e0830000 	add	r0, r3, r0
  4d012c:	ebfae52a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d0130:	e1a00007 	mov	r0, r7
  4d0134:	e28dd044 	add	sp, sp, #68	; 0x44
  4d0138:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4d013c:	e59f20e0 	ldr	r2, [pc, #224]	; 4d0224 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x314>
  4d0140:	e28d002c 	add	r0, sp, #44	; 0x2c
  4d0144:	e1a01005 	mov	r1, r5
  4d0148:	e08f2002 	add	r2, pc, r2
  4d014c:	eb07221b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d0150:	e59d302c 	ldr	r3, [sp, #44]
  4d0154:	e3530000 	cmp	r3, #0	; 0x0
  4d0158:	e5843064 	str	r3, [r4, #100]
  4d015c:	0a000003 	beq	4d0170 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x260>
  4d0160:	e5932000 	ldr	r2, [r3]
  4d0164:	e512000c 	ldr	r0, [r2, #-12]
  4d0168:	e0830000 	add	r0, r3, r0
  4d016c:	ebfae51a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d0170:	e59f20b0 	ldr	r2, [pc, #176]	; 4d0228 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x318>
  4d0174:	e28d0028 	add	r0, sp, #40	; 0x28
  4d0178:	e1a01005 	mov	r1, r5
  4d017c:	e08f2002 	add	r2, pc, r2
  4d0180:	eb07220e 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d0184:	e59d3028 	ldr	r3, [sp, #40]
  4d0188:	e3530000 	cmp	r3, #0	; 0x0
  4d018c:	e5843068 	str	r3, [r4, #104]
  4d0190:	0a000003 	beq	4d01a4 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x294>
  4d0194:	e5932000 	ldr	r2, [r3]
  4d0198:	e512000c 	ldr	r0, [r2, #-12]
  4d019c:	e0830000 	add	r0, r3, r0
  4d01a0:	ebfae50d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d01a4:	e59f2080 	ldr	r2, [pc, #128]	; 4d022c <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x31c>
  4d01a8:	e28d0024 	add	r0, sp, #36	; 0x24
  4d01ac:	e1a01005 	mov	r1, r5
  4d01b0:	e08f2002 	add	r2, pc, r2
  4d01b4:	eb072201 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d01b8:	e59d3024 	ldr	r3, [sp, #36]
  4d01bc:	e3530000 	cmp	r3, #0	; 0x0
  4d01c0:	e584306c 	str	r3, [r4, #108]
  4d01c4:	0a000003 	beq	4d01d8 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2c8>
  4d01c8:	e5932000 	ldr	r2, [r3]
  4d01cc:	e512000c 	ldr	r0, [r2, #-12]
  4d01d0:	e0830000 	add	r0, r3, r0
  4d01d4:	ebfae500 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d01d8:	e59f2050 	ldr	r2, [pc, #80]	; 4d0230 <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x320>
  4d01dc:	e28d0020 	add	r0, sp, #32	; 0x20
  4d01e0:	e1a01005 	mov	r1, r5
  4d01e4:	e08f2002 	add	r2, pc, r2
  4d01e8:	eb0721f4 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d01ec:	e59d3020 	ldr	r3, [sp, #32]
  4d01f0:	e3530000 	cmp	r3, #0	; 0x0
  4d01f4:	e5843070 	str	r3, [r4, #112]
  4d01f8:	1affff7f 	bne	4cfffc <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xec>
  4d01fc:	eaffff82 	b	4d000c <_ZN8Airplane14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xfc>
  4d0200:	008734e4 	.word	0x008734e4
  4d0204:	008734c8 	.word	0x008734c8
  4d0208:	008734ac 	.word	0x008734ac
  4d020c:	00873490 	.word	0x00873490
  4d0210:	00873474 	.word	0x00873474
  4d0214:	00873450 	.word	0x00873450
  4d0218:	0087342c 	.word	0x0087342c
  4d021c:	00873414 	.word	0x00873414
  4d0220:	008733f0 	.word	0x008733f0
  4d0224:	008732e4 	.word	0x008732e4
  4d0228:	008732b0 	.word	0x008732b0
  4d022c:	008732ac 	.word	0x008732ac
  4d0230:	00873290 	.word	0x00873290
