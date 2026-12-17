Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507669;
	b=nWrGEbt0KLXmHyHL3StYf5MbJPIl8ICMVbQElrsKnz4T+19DxG69G/Etd9BpBb78C0AN
	 g+vG/bBiOLSX5AP0zSwL/LBEfhGGWkMdUCBNtYop/lAd21nXNMTWTwIA0Ob3Eg85yVIHO
	 LURr9k2A443+eISha4KqkMhCIg4Xz/fO6KmVmNvo9UpuUr8RYd6rn1/VlI6NkK+pfYFGB
	 yAv0cuBXdeAq4gEg4FeCEm5v+F4KgIvdHY8gdXQ2Qrg+P2zTDRbm8nLE1AGaakzIjkCtA
	 URlSZOjaoEovGn7wqGHxBFjB7Sr8PXi46Xfpbb2OMRDHKZ+aBffKNj/uToPbnbzBbRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507669;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Message-ID:X-SimpleLogin-Type:
	 X-SimpleLogin-EmailLog-ID:X-SimpleLogin-Want-Signing;
	bh=Ou9FPbi/puL8l29OKzAHMyZK2UHfN8F7xdNJJ/VjHsA=;
	b=jaSuHE/nNR+1vBhil3D9Y8HoXBF6VRK9XEY/7D5Q/YnN/sDXFrRms4dCQ3LGPEk945YW
	 H7ju8RRPFrqdyV4Woy14fuVXVS9F6H8mR1eDBxm4RhR5FJb/YJjcjkD9u/MT9BQSg/UC9
	 C36rjNl0Lu8aaTnoG/6Wt7E1XkXlR8JKlT99RF5HVKG0pi2Euxodm+hMga3ZfbeeuoeC/
	 yKXYXk8/SEMCNGyLx4EKAeSCyhJPLjVMq5rgb8JC0SIWPbxI2eKyABT2KhkgmESseRu+A
	 +2QaHCNMePrwKLVYuOeUoibaLhYmCTcFP9h9bwDiFdMXUgLPkhSrvceCeMnCE5OepBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yasunobu.dev;
	spf=pass smtp.mailfrom=yasunobu.dev;
	dkim=pass header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=YCvR4USB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.168
Received: from mail-200168.simplelogin.co (mail-200168.simplelogin.co [176.119.200.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C00606A329
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 11:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C00606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=YCvR4USB
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797507666;
	cv=none; b=UZhwj4zoIztvkMWDaEaEz/p0UnLhGo6AyVyw/T4rdFXD94866wMJQ8zSMXMWxqHWpRJxuTRrUv+Id1Kk3wmr0dB11dVQejyeWMqo+SggOSwaOnjs/50yN9Tw3kQjn4nIC9Bu3uhdJ7vttgdGAZuehHK1aC79OAj0Yi2TrviMNjfmjwtodgY2G06EJcjt/5demLawmfWTfDbUhTfKxf2nHTno8dDx7mQ5zi1mnnLMdpXCEYp86cuQDfYK//f2HAEC1sTuDqRtn3ocn3ughxzk2ePAS5Ybcifwt+N4UjCR5RnHmJZUkXP3WQbgxfk4eJZUQtfgS2hbwQWzYzoPrn2I1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797507666; c=relaxed/simple;
	bh=T7sTH/FEzRE0ze/aO0g8fKMqO9PDY506n0GNfPjyF9Q=;
	h=Date:Subject:From:To:Cc; b=JKfzQRpI2IrarNqPDryfsGKob26FPxP9v7S69BUouuq4GP/aVuvfdsmHF0/+iiv9kLrgQZARu9vmf6VXoPkI7VHl7FbOWjXLe52AZMP93Lv+/WeUxePvztBvs+2W+mSy6ct1of5B1aUS1nUXeQcCh8D2FU90pvqJaQQOiSMhhSLurfta5izAerDgnfSa2y6nVryp7lStxhZHyukRvwZ7kouLsjXmAwtd3k75D2kEFSBShkLSKk4UkUyPtyBYCoW2jq4FnmMAsBwLSLxV2dFvI0n8tY4JrMj7+wT9xrgywSA7yq21AgvIqO5NEPznzoMC9IMWtBX9HE6tiYsfZxywrA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yasunobu.dev;
	s=dkim; t=1797507666;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Ou9FPbi/puL8l29OKzAHMyZK2UHfN8F7xdNJJ/VjHsA=;
	b=YCvR4USBImWMrBJuG4t+5RdWcbluO2jBB0pPNoXGPrF6euWNzZa6J3wz5zVUx5i8r0lb7z
	RusCyssPsC7N9QIuP03Xz8Ovl4J1NJIFkIDjRYnMVncEGah42Y0kvFEjOpC6wR0nqTaONG
	Eycr7lMumSzec0bf27pXU+wHIHXdGUc=
Date: Thu, 17 Dec 2026 11:40:59 +0000
Subject: [RFC PATCH] usb: xhci: Use Event Data for isochronous IN on ASM2142
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: hi@yasunobu.dev
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Ricardo Ribalda <ribalda@chromium.org>,linux-media@vger.kernel.org,Laurent
 Pinchart <laurent.pinchart@ideasonboard.com>,Hans de Goede
 <hansg@kernel.org>,Mauro Carvalho Chehab <mchehab@kernel.org>,Mathias Nyman
 <mathias.nyman@intel.com>,linux-usb@vger.kernel.org
Message-ID: <179750766584.7.834255649255072033.1869204451@yasunobu.dev>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1869204463
X-SimpleLogin-Want-Signing: yes

A Logitech StreamCam on ASM2142 delivers no frames at SuperSpeed when a
service interval carries more than one burst.
xhci-hcd logs "Event dma ... not part of TD" because an event arrives for
a later TD than the pending one.

The stall occurs exactly when a TD can end in a data TRB longer than one
burst, (bMaxBurst + 1) * wMaxPacketSize bytes.

End SuperSpeed isochronous IN TDs with an Event Data TRB, and request the
completion event from that TRB only.
The event then reports the bytes transferred by the whole TD.
Every advertised mode of the camera then streams.

ASM3142 has the same PCI ID, so the quirk covers it without a test.

I developed and tested this patch with AI assistance.
Codex and Claude Code helped draft the code and changelog and run tests.


Suggested-by: Michal Pecio <michal.pecio@gmail.com>
Link: https://lore.kernel.org/linux-usb/20261122235325.3526f7bb.michal.peci=
o@gmail.com/
Signed-off-by: Yasunobu Sakashita <hi@yasunobu.dev>
---
This is an alternative to splitting the last burst.
SuperSpeed Plus is untested and keeps the current behavior.
Quirk bit 51 is free in linux-next, but other pending patches use it too.
The tests also unlinked all uvcvideo URBs together, because stopping a
high-bandwidth stream can hang this HC.

diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
--- a/drivers/usb/host/xhci-pci.c
+++ b/drivers/usb/host/xhci-pci.c
@@ -476,6 +476,10 @@ static void xhci_pci_quirks(struct device *dev, struct=
 xhci_hcd *xhci)
 =09     pdev->device =3D=3D PCI_DEVICE_ID_ASMEDIA_3242_XHCI))
 =09=09xhci->quirks |=3D XHCI_NO_64BIT_SUPPORT;

+=09if (pdev->vendor =3D=3D PCI_VENDOR_ID_ASMEDIA &&
+=09    pdev->device =3D=3D PCI_DEVICE_ID_ASMEDIA_2142_XHCI)
+=09=09xhci->quirks |=3D XHCI_ISOC_IN_EVENT_DATA;
+
 =09if (pdev->vendor =3D=3D PCI_VENDOR_ID_ASMEDIA &&
 =09=09pdev->device =3D=3D PCI_DEVICE_ID_ASMEDIA_1042A_XHCI)
 =09=09xhci->quirks |=3D XHCI_ASMEDIA_MODIFY_FLOWCONTROL;
diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -2479,6 +2479,9 @@ static void process_isoc_td(struct xhci_hcd *xhci, st=
ruct xhci_virt_ep *ep,
 =09requested =3D frame->length;
 =09remaining =3D EVENT_TRB_LEN(le32_to_cpu(event->transfer_len));
 =09ep_trb_len =3D TRB_LEN(le32_to_cpu(ep_trb->generic.field[2]));
+=09/* Event Data reports the bytes transferred by the TD, see xHCI 4.11.5.=
2 */
+=09if (le32_to_cpu(event->flags) & EVENT_DATA)
+=09=09remaining =3D requested - min(requested, remaining);

 =09/* handle completion code */
 =09switch (trb_comp_code) {
@@ -2747,7 +2750,8 @@ static int handle_tx_event(struct xhci_hcd *xhci,
 =09 * transfer type
 =09 */
 =09case COMP_SUCCESS:
-=09=09if (EVENT_TRB_LEN(le32_to_cpu(event->transfer_len)) !=3D 0) {
+=09=09if (EVENT_TRB_LEN(le32_to_cpu(event->transfer_len)) !=3D 0 &&
+=09=09    !(le32_to_cpu(event->flags) & EVENT_DATA)) {
 =09=09=09trb_comp_code =3D COMP_SHORT_PACKET;
 =09=09=09xhci_dbg(xhci, "Successful completion on short TX for slot %u ep =
%u with last td comp code %d\n",
 =09=09=09=09 slot_id, ep_index, ep_ring->old_trb_comp_code);
@@ -3462,6 +3466,13 @@ static unsigned int count_sg_trbs_needed(struct urb =
*urb)
 =09return num_trbs;
 }

+/* Request isochronous IN events from Event Data TRBs to avoid missing eve=
nts on ASM2142. */
+static bool xhci_isoc_event_data(struct xhci_hcd *xhci, struct urb *urb)
+{
+=09return (xhci->quirks & XHCI_ISOC_IN_EVENT_DATA) && usb_urb_dir_in(urb) =
&&
+=09       urb->dev->speed =3D=3D USB_SPEED_SUPER;
+}
+
 static unsigned int count_isoc_trbs_needed(struct urb *urb, int i)
 {
 =09u64 addr, len;
@@ -4143,6 +4154,7 @@ static bool trb_block_event_intr(struct xhci_hcd *xhc=
i, int num_tds, int i,
 static int xhci_queue_isoc_tx(struct xhci_hcd *xhci, gfp_t mem_flags,
 =09=09struct urb *urb, int slot_id, unsigned int ep_index)
 {
+=09bool event_data =3D xhci_isoc_event_data(xhci, urb);
 =09struct xhci_interrupter *ir;
 =09struct xhci_ring *ep_ring;
 =09struct urb_priv *urb_priv;
@@ -4204,7 +4216,8 @@ static int xhci_queue_isoc_tx(struct xhci_hcd *xhci, =
gfp_t mem_flags,
 =09=09trbs_per_td =3D count_isoc_trbs_needed(urb, i);

 =09=09ret =3D prepare_transfer(xhci, xhci->devs[slot_id], ep_index,
-=09=09=09=09urb->stream_id, trbs_per_td, urb, i, mem_flags);
+=09=09=09=09urb->stream_id, trbs_per_td + event_data, urb, i,
+=09=09=09=09mem_flags);
 =09=09if (ret < 0) {
 =09=09=09if (i =3D=3D 0)
 =09=09=09=09return ret;
@@ -4245,15 +4258,14 @@ static int xhci_queue_isoc_tx(struct xhci_hcd *xhci=
, gfp_t mem_flags,
 =09=09=09=09=09ep_ring->cycle_state;

 =09=09=09/* Only set interrupt on short packet for IN EPs */
-=09=09=09if (usb_urb_dir_in(urb))
+=09=09=09if (usb_urb_dir_in(urb) && !event_data)
 =09=09=09=09field |=3D TRB_ISP;

 =09=09=09/* Set the chain bit for all except the last TRB  */
-=09=09=09if (j < trbs_per_td - 1) {
-=09=09=09=09more_trbs_coming =3D true;
+=09=09=09more_trbs_coming =3D j < trbs_per_td - 1;
+=09=09=09if (more_trbs_coming || event_data) {
 =09=09=09=09field |=3D TRB_CHAIN;
 =09=09=09} else {
-=09=09=09=09more_trbs_coming =3D false;
 =09=09=09=09td->end_trb =3D ep_ring->enqueue;
 =09=09=09=09td->end_seg =3D ep_ring->enq_seg;
 =09=09=09=09field |=3D TRB_IOC;
@@ -4280,7 +4292,7 @@ static int xhci_queue_isoc_tx(struct xhci_hcd *xhci, =
gfp_t mem_flags,
 =09=09=09=09length_field |=3D TRB_TD_SIZE(remainder);
 =09=09=09first_trb =3D false;

-=09=09=09queue_trb(xhci, ep_ring, more_trbs_coming,
+=09=09=09queue_trb(xhci, ep_ring, more_trbs_coming || event_data,
 =09=09=09=09lower_32_bits(addr),
 =09=09=09=09upper_32_bits(addr),
 =09=09=09=09length_field,
@@ -4291,6 +4303,23 @@ static int xhci_queue_isoc_tx(struct xhci_hcd *xhci,=
 gfp_t mem_flags,
 =09=09=09td_remain_len -=3D trb_buff_len;
 =09=09}

+=09=09if (event_data) {
+=09=09=09/* The event returns this address, which identifies the TD. */
+=09=09=09dma_addr_t dma =3D xhci_trb_virt_to_dma(ep_ring->enq_seg,
+=09=09=09=09=09=09=09      ep_ring->enqueue);
+
+=09=09=09td->end_trb =3D ep_ring->enqueue;
+=09=09=09td->end_seg =3D ep_ring->enq_seg;
+=09=09=09field =3D TRB_TYPE(TRB_EVENT_DATA) | TRB_IOC |
+=09=09=09=09ep_ring->cycle_state;
+=09=09=09if (trb_block_event_intr(xhci, num_tds, i, ir))
+=09=09=09=09field |=3D TRB_BEI;
+
+=09=09=09queue_trb(xhci, ep_ring, false,
+=09=09=09=09  lower_32_bits(dma), upper_32_bits(dma),
+=09=09=09=09  TRB_INTR_TARGET(0), field);
+=09=09}
+
 =09=09/* Check TD length */
 =09=09if (running_total !=3D td_len) {
 =09=09=09xhci_err(xhci, "ISOC TD length unmatch\n");
@@ -4358,7 +4387,8 @@ int xhci_queue_isoc_tx_prepare(struct xhci_hcd *xhci,=
 gfp_t mem_flags,
 =09num_trbs =3D 0;
 =09num_tds =3D urb->number_of_packets;
 =09for (i =3D 0; i < num_tds; i++)
-=09=09num_trbs +=3D count_isoc_trbs_needed(urb, i);
+=09=09num_trbs +=3D count_isoc_trbs_needed(urb, i) +
+=09=09=09    xhci_isoc_event_data(xhci, urb);

 =09/* Check the ring to guarantee there is enough room for the whole urb.
 =09 * Do not insert any td of the urb to the ring if the check failed.
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1652,6 +1652,7 @@ struct xhci_hcd {
 #define XHCI_CDNS_SCTX_QUIRK=09BIT_ULL(48)
 #define XHCI_ETRON_HOST=09BIT_ULL(49)
 #define XHCI_LIMIT_ENDPOINT_INTERVAL_9 BIT_ULL(50)
+#define XHCI_ISOC_IN_EVENT_DATA=09BIT_ULL(51)

 =09unsigned int=09=09num_active_eps;
 =09unsigned int=09=09limit_active_eps;


