/* _ZN16InGameTextLayout20setInGameTextSpeakerEi
 * InGameTextLayout::setInGameTextSpeaker(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35818
 * Address: 0x005bdcd8  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35818
 * Status: analysis listing
 */

005bdcd8 <_ZN16InGameTextLayout20setInGameTextSpeakerEi>:
  5bdcd8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5bdcdc:	e59f4150 	ldr	r4, [pc, #336]	; 5bde34 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x15c>
  5bdce0:	e59fa150 	ldr	sl, [pc, #336]	; 5bde38 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x160>
  5bdce4:	e24dd050 	sub	sp, sp, #80	; 0x50
  5bdce8:	e08f4004 	add	r4, pc, r4
  5bdcec:	e59f8148 	ldr	r8, [pc, #328]	; 5bde3c <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x164>
  5bdcf0:	e1a09000 	mov	r9, r0
  5bdcf4:	e3710001 	cmn	r1, #1	; 0x1
  5bdcf8:	e794200a 	ldr	r2, [r4, sl]
  5bdcfc:	e7940008 	ldr	r0, [r4, r8]
  5bdd00:	e5922000 	ldr	r2, [r2]
  5bdd04:	e280000c 	add	r0, r0, #12	; 0xc
  5bdd08:	e58d0024 	str	r0, [sp, #36]
  5bdd0c:	e58d204c 	str	r2, [sp, #76]
  5bdd10:	0a000038 	beq	5bddf8 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x120>
  5bdd14:	e3710002 	cmn	r1, #2	; 0x2
  5bdd18:	0a000031 	beq	5bdde4 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x10c>
  5bdd1c:	e59f211c 	ldr	r2, [pc, #284]	; 5bde40 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x168>
  5bdd20:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bdd24:	e3403001 	movt	r3, #1	; 0x1
  5bdd28:	e7942002 	ldr	r2, [r4, r2]
  5bdd2c:	e5922000 	ldr	r2, [r2]
  5bdd30:	e7920003 	ldr	r0, [r2, r3]
  5bdd34:	ebfd9a03 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bdd38:	e1a01000 	mov	r1, r0
  5bdd3c:	e28d0024 	add	r0, sp, #36	; 0x24
  5bdd40:	ebf8e0cc 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  5bdd44:	e1a0000d 	mov	r0, sp
  5bdd48:	e59d1024 	ldr	r1, [sp, #36]
  5bdd4c:	e3a06000 	mov	r6, #0	; 0x0
  5bdd50:	e5cd6000 	strb	r6, [sp]
  5bdd54:	e5cd6001 	strb	r6, [sp, #1]
  5bdd58:	eb116d53 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bdd5c:	eeb27b08 	fconstd	d7, #40
  5bdd60:	e28d7028 	add	r7, sp, #40	; 0x28
  5bdd64:	e5991004 	ldr	r1, [r9, #4]
  5bdd68:	e1a00007 	mov	r0, r7
  5bdd6c:	e3a09002 	mov	r9, #2	; 0x2
  5bdd70:	e5cd600d 	strb	r6, [sp, #13]
  5bdd74:	e5cd900c 	strb	r9, [sp, #12]
  5bdd78:	ed8d7b04 	vstr	d7, [sp, #16]
  5bdd7c:	ed8d7b06 	vstr	d7, [sp, #24]
  5bdd80:	eb1181a0 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bdd84:	e59f10b8 	ldr	r1, [pc, #184]	; 5bde44 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x16c>
  5bdd88:	e1a03009 	mov	r3, r9
  5bdd8c:	e1a0200d 	mov	r2, sp
  5bdd90:	e1a00007 	mov	r0, r7
  5bdd94:	e08f1001 	add	r1, pc, r1
  5bdd98:	eb0f7363 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bdd9c:	e1a00007 	mov	r0, r7
  5bdda0:	eb0f6f10 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bdda4:	e28d000c 	add	r0, sp, #12	; 0xc
  5bdda8:	eb116ac6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bddac:	e1a0000d 	mov	r0, sp
  5bddb0:	eb116ac4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bddb4:	e59d5024 	ldr	r5, [sp, #36]
  5bddb8:	e7943008 	ldr	r3, [r4, r8]
  5bddbc:	e245500c 	sub	r5, r5, #12	; 0xc
  5bddc0:	e1550003 	cmp	r5, r3
  5bddc4:	1a000010 	bne	5bde0c <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x134>
  5bddc8:	e794300a 	ldr	r3, [r4, sl]
  5bddcc:	e59d204c 	ldr	r2, [sp, #76]
  5bddd0:	e5933000 	ldr	r3, [r3]
  5bddd4:	e1520003 	cmp	r2, r3
  5bddd8:	1a000014 	bne	5bde30 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x158>
  5bdddc:	e28dd050 	add	sp, sp, #80	; 0x50
  5bdde0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5bdde4:	e59f105c 	ldr	r1, [pc, #92]	; 5bde48 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x170>
  5bdde8:	e28d0024 	add	r0, sp, #36	; 0x24
  5bddec:	e08f1001 	add	r1, pc, r1
  5bddf0:	ebf8e0a0 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  5bddf4:	eaffffd2 	b	5bdd44 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x6c>
  5bddf8:	e59f104c 	ldr	r1, [pc, #76]	; 5bde4c <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x174>
  5bddfc:	e28d0024 	add	r0, sp, #36	; 0x24
  5bde00:	e08f1001 	add	r1, pc, r1
  5bde04:	ebf8e09b 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  5bde08:	eaffffcd 	b	5bdd44 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0x6c>
  5bde0c:	e2850008 	add	r0, r5, #8	; 0x8
  5bde10:	e3e01000 	mvn	r1, #0	; 0x0
  5bde14:	eb1b1831 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bde18:	e1500006 	cmp	r0, r6
  5bde1c:	caffffe9 	bgt	5bddc8 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0xf0>
  5bde20:	e1a00005 	mov	r0, r5
  5bde24:	e1a01006 	mov	r1, r6
  5bde28:	ebf73954 	bl	38c380 <_Z10CustomFreePvi>
  5bde2c:	eaffffe5 	b	5bddc8 <_ZN16InGameTextLayout20setInGameTextSpeakerEi+0xf0>
  5bde30:	ebf6cafd 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bde34:	008c77bc 	.word	0x008c77bc
  5bde38:	00004038 	.word	0x00004038
  5bde3c:	000041b8 	.word	0x000041b8
  5bde40:	000047e0 	.word	0x000047e0
  5bde44:	00793bb4 	.word	0x00793bb4
  5bde48:	007877ac 	.word	0x007877ac
  5bde4c:	007b66e4 	.word	0x007b66e4
