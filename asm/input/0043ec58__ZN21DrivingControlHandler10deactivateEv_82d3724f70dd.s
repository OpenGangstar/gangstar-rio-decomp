/* _ZN21DrivingControlHandler10deactivateEv
 * DrivingControlHandler::deactivate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6938
 * Address: 0x0043ec58  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6938
 * Status: analysis listing
 */

0043ec58 <_ZN21DrivingControlHandler10deactivateEv>:
  43ec58:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43ec5c:	e59f40c4 	ldr	r4, [pc, #196]	; 43ed28 <_ZN21DrivingControlHandler10deactivateEv+0xd0>
  43ec60:	e59f30c4 	ldr	r3, [pc, #196]	; 43ed2c <_ZN21DrivingControlHandler10deactivateEv+0xd4>
  43ec64:	e1a05000 	mov	r5, r0
  43ec68:	e08f4004 	add	r4, pc, r4
  43ec6c:	e7947003 	ldr	r7, [r4, r3]
  43ec70:	e5973000 	ldr	r3, [r7]
  43ec74:	e3130001 	tst	r3, #1	; 0x1
  43ec78:	0a000019 	beq	43ece4 <_ZN21DrivingControlHandler10deactivateEv+0x8c>
  43ec7c:	e59f60ac 	ldr	r6, [pc, #172]	; 43ed30 <_ZN21DrivingControlHandler10deactivateEv+0xd8>
  43ec80:	e7944006 	ldr	r4, [r4, r6]
  43ec84:	e1a02005 	mov	r2, r5
  43ec88:	e3a01009 	mov	r1, #9	; 0x9
  43ec8c:	e1a00004 	mov	r0, r4
  43ec90:	eb062871 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  43ec94:	e1a02005 	mov	r2, r5
  43ec98:	e1a00004 	mov	r0, r4
  43ec9c:	e3a0100b 	mov	r1, #11	; 0xb
  43eca0:	eb06286d 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  43eca4:	e1a02005 	mov	r2, r5
  43eca8:	e1a00004 	mov	r0, r4
  43ecac:	e3a0100e 	mov	r1, #14	; 0xe
  43ecb0:	eb062869 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  43ecb4:	e1a02005 	mov	r2, r5
  43ecb8:	e1a00004 	mov	r0, r4
  43ecbc:	e3a0100d 	mov	r1, #13	; 0xd
  43ecc0:	eb062865 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  43ecc4:	e1a02005 	mov	r2, r5
  43ecc8:	e3a01006 	mov	r1, #6	; 0x6
  43eccc:	e1a00004 	mov	r0, r4
  43ecd0:	eb062861 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  43ecd4:	eb03a87f 	bl	528ed8 <_ZN12DebugConsole11getInstanceEv>
  43ecd8:	e3a01003 	mov	r1, #3	; 0x3
  43ecdc:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  43ece0:	ea03a9cc 	b	529418 <_ZN12DebugConsole15activateProfileEi>
  43ece4:	e1a00007 	mov	r0, r7
  43ece8:	ebfcc872 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43ecec:	e3500000 	cmp	r0, #0	; 0x0
  43ecf0:	0affffe1 	beq	43ec7c <_ZN21DrivingControlHandler10deactivateEv+0x24>
  43ecf4:	e59f6034 	ldr	r6, [pc, #52]	; 43ed30 <_ZN21DrivingControlHandler10deactivateEv+0xd8>
  43ecf8:	e7948006 	ldr	r8, [r4, r6]
  43ecfc:	e1a00008 	mov	r0, r8
  43ed00:	eb06251b 	bl	5c8174 <_ZN12EventManagerC1Ev>
  43ed04:	e1a00007 	mov	r0, r7
  43ed08:	ebfcc918 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43ed0c:	e59f3020 	ldr	r3, [pc, #32]	; 43ed34 <_ZN21DrivingControlHandler10deactivateEv+0xdc>
  43ed10:	e1a00008 	mov	r0, r8
  43ed14:	e7941003 	ldr	r1, [r4, r3]
  43ed18:	e59f3018 	ldr	r3, [pc, #24]	; 43ed38 <_ZN21DrivingControlHandler10deactivateEv+0xe0>
  43ed1c:	e7942003 	ldr	r2, [r4, r3]
  43ed20:	ebfcc73e 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43ed24:	eaffffd5 	b	43ec80 <_ZN21DrivingControlHandler10deactivateEv+0x28>
  43ed28:	00a4683c 	.word	0x00a4683c
  43ed2c:	000045cc 	.word	0x000045cc
  43ed30:	000007b0 	.word	0x000007b0
  43ed34:	000039e0 	.word	0x000039e0
  43ed38:	00001838 	.word	0x00001838
