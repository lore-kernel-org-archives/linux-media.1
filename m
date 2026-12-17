Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.165
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507615;
	b=TBxRF6dxPLbk2rFwAp+kh8rfe6T1UOA0WOE1E5refticrQgN5kKIwwvonE1SNCYYpQP8
	 oM58ytmv5njzmhWzdJSCDV3pje6kOt4GfdfAXqERHN0eSgYdfsWHd6VDcvnwPEVvPuNAU
	 AQFuS56pemkAqf7j88yGsL+sKKJbWlsirzCwJ3ivFceYZ3Evo4TSQd/yD1mT5HQfMv5GJ
	 +HLDv8mKtHyI82VHodx1VZ4hUuzv6PvPpUcLaNTJyHenY15tpOOGSmqIUYVYHQY7Zbp4z
	 HIbWN/UapVsIHVGwKzBOj5lKvKxWutKOg7+LGTmfpmNGPLyS8/oLqSpgRMRSJof9ziQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507615;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Message-ID:X-SimpleLogin-Type:
	 X-SimpleLogin-EmailLog-ID:X-SimpleLogin-Want-Signing;
	bh=vTY1YWqwFH/n/XrhNW0XUwdOSnhFtg72IzJ9agwJ9YY=;
	b=1umMdD1eSl28X6IXa5QhLB76qh5j30hmnV5Ae+JGhS1oSZc15RD2zfQyGiYCcnAE5kp8
	 vHnzumHXyxa0Upgz61ZL4KWaQM79Drvwk9DAcTILEbNtXHv0KtV3wHCz7XaRQ9YUTKtQ1
	 g7EJ3wp5OorK+8rBjYOHxeaetJf1CVjvNFS2gWALPapDcFqJt0KEsUkRjCPrVjpftG8Rh
	 mErNKkuTt4UK/2NQPyfW3BRm4w8qozbzX9MTwD30JTh2skfxYn1ABllenJreJvekS7oHm
	 eaDbiI780aoOnsInJf8bN73nxa9ZlV/8qYuvkNX01YLxKTCeq/XJv4Ye785zb9EFA4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yasunobu.dev;
	spf=pass smtp.mailfrom=yasunobu.dev;
	dkim=pass header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=AVrBKspB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.165
Received: from mail-200165.simplelogin.co (mail-200165.simplelogin.co [176.119.200.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C354A606A32E
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 11:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C354A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=AVrBKspB
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797507613;
	cv=none; b=xsYLxkW1ucnuB/YRMozbhPTduakhAVGghUaOfcOPjLRAzdzd8hSt62ytllsTTH+hol02jY9nMZ+0gIBgG/GeENHiJNJhpRAHFZ/l1/nMzKSrWDZO+5SrZV0Q/Yg/YTVUtUugVVUU+h3xF8tfmTSTo0R/XKemKCHYCvZo5T4l/NWQyDyfQrEtitzsRpP2gkuhHalNvNUbj/+4pA80smEDB7Df1N9BCZgGDyEhxEokVTrgbdlPOCiU2gjnHdsqVOxJnZjjSoLklgiFyIDfATsqpItRBcSjsw3/XPwxRdH+YwP+59+j7QPhaU9X8uR+3WrRtvHDB/ZbHl1Ztzo4siravw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797507613; c=relaxed/simple;
	bh=l8RycNzqp6TuTaWYR/89RrjxqqYe2onY1qRSgmHkmwc=;
	h=Date:Subject:From:To:Cc; b=REtMRAYq46WR3NwadnVXQ2wjEAaMJZuwrjTmu9RSMyQ3hUOxWIuWZGmUGS20S3NmAO+BZS5zLV3q5oXKACIrDXdVEZ1MKCtv2SsYK6SGxxxBkTM9woBEJPntUdlr5Tyoacfpphzi6txaXlHHu1aYoW3vQtHhE1hTApOvlihN/M6ZGOYLmcxc2OG9b4dIB3veHdqCuHhMQ1Gs50y2DzoIbjhRzD+qJ/KjcmRy37e4sCn5P6UOZraV6+b/gSAyvkhkTZ02IFiJHQ4ybbwlRp0kL+nYFfEOoCpiqQnQy7XQ6+R8HvKJr81hSyMsijS7Ylx6K63MqIZEZsbGa5VTTbgJ2Q==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yasunobu.dev;
	s=dkim; t=1797507613;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vTY1YWqwFH/n/XrhNW0XUwdOSnhFtg72IzJ9agwJ9YY=;
	b=AVrBKspBfx8sVMhkOM77nAoY9d/kR7gnHg5oRctJYe1tM9EqVOg2dW5x/i2y3xfb/2Qh/V
	g/uYLvIgCH/dqAKlBbcLF1jaMQrZMFWYQS7I4evLI966vc8IFI2mzf/rX0zBO0JPIx4mj9
	DDPVSMpP2e/ztbX1/Q1jiP5M7zWpl+c=
Date: Thu, 17 Dec 2026 11:40:09 +0000
Subject: [RFC PATCH] usb: xhci: Split the last isochronous IN burst on ASM2142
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
Message-ID: <179750761244.7.16958346693573846025.1869202912@yasunobu.dev>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1869202925
X-SimpleLogin-Want-Signing: yes

A Logitech StreamCam on ASM2142 delivers no frames at SuperSpeed when a
service interval carries more than one burst.
xhci-hcd logs "Event dma ... not part of TD" because an event arrives for
a later TD than the pending one.

The stall occurs exactly when a TD can end in a data TRB longer than one
burst, (bMaxBurst + 1) * wMaxPacketSize bytes.
Longer TRBs earlier in the TD are harmless.

Start a new TRB at the last burst of SuperSpeed isochronous IN TDs.
Every advertised mode of the camera then streams.

ASM3142 has the same PCI ID, so the quirk covers it without a test.

I developed and tested this patch with AI assistance.
Codex and Claude Code helped draft the code and changelog and run tests.


Link: https://lore.kernel.org/linux-usb/20261122235325.3526f7bb.michal.peci=
o@gmail.com/
Signed-off-by: Yasunobu Sakashita <hi@yasunobu.dev>
---
SuperSpeed Plus is untested and keeps the current behavior.
Quirk bit 51 is free in linux-next, but other pending patches use it too.
The tests also unlinked all uvcvideo URBs together, because stopping a
high-bandwidth stream can hang this HC.

diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
index e278db9..77edcd4 100644
--- a/drivers/usb/host/xhci-pci.c
+++ b/drivers/usb/host/xhci-pci.c
@@ -474,6 +474,10 @@ static void xhci_pci_quirks(struct device *dev, struct=
 xhci_hcd *xhci)
 =09     pdev->device =3D=3D PCI_DEVICE_ID_ASMEDIA_3242_XHCI))
 =09=09xhci->quirks |=3D XHCI_NO_64BIT_SUPPORT;
=20
+=09if (pdev->vendor =3D=3D PCI_VENDOR_ID_ASMEDIA &&
+=09    pdev->device =3D=3D PCI_DEVICE_ID_ASMEDIA_2142_XHCI)
+=09=09xhci->quirks |=3D XHCI_SPLIT_ISOC_IN;
+
 =09if (pdev->vendor =3D=3D PCI_VENDOR_ID_ASMEDIA &&
 =09=09pdev->device =3D=3D PCI_DEVICE_ID_ASMEDIA_1042A_XHCI)
 =09=09xhci->quirks |=3D XHCI_ASMEDIA_MODIFY_FLOWCONTROL;
diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index 7ccd89a..e6d954e 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -3466,13 +3466,40 @@ static unsigned int count_sg_trbs_needed(struct urb=
 *urb)
 =09return num_trbs;
 }
=20
-static unsigned int count_isoc_trbs_needed(struct urb *urb, int i)
+/* Keep the last burst in separate TRBs to avoid missing events on ASM2142=
. */
+static unsigned int xhci_isoc_split(struct xhci_hcd *xhci, struct urb *urb=
, int i)
+{
+=09unsigned int len =3D urb->iso_frame_desc[i].length;
+=09unsigned int burst;
+
+=09if (!(xhci->quirks & XHCI_SPLIT_ISOC_IN) || !usb_urb_dir_in(urb) ||
+=09    urb->dev->speed !=3D USB_SPEED_SUPER)
+=09=09return 0;
+
+=09burst =3D (urb->ep->ss_ep_comp.bMaxBurst + 1) * usb_endpoint_maxp(&urb-=
>ep->desc);
+=09if (!burst || len <=3D burst)
+=09=09return 0;
+
+=09return rounddown(len - 1, burst);
+}
+
+static unsigned int xhci_isoc_trb_len(u64 addr, unsigned int left,
+=09=09=09=09      unsigned int done, unsigned int split)
+{
+=09if (done < split)
+=09=09left =3D split - done;
+=09return min_t(unsigned int, left, TRB_BUFF_LEN_UP_TO_BOUNDARY(addr));
+}
+
+static unsigned int count_isoc_trbs_needed(struct urb *urb, int i, unsigne=
d int split)
 {
 =09u64 addr, len;
=20
 =09addr =3D (u64) (urb->transfer_dma + urb->iso_frame_desc[i].offset);
 =09len =3D urb->iso_frame_desc[i].length;
=20
+=09if (split)
+=09=09return count_trbs(addr, split) + count_trbs(addr + split, len - spli=
t);
 =09return count_trbs(addr, len);
 }
=20
@@ -4188,6 +4215,7 @@ static int xhci_queue_isoc_tx(struct xhci_hcd *xhci, =
gfp_t mem_flags,
 =09for (i =3D 0; i < num_tds; i++) {
 =09=09unsigned int total_pkt_count, max_pkt;
 =09=09unsigned int burst_count, last_burst_pkt_count;
+=09=09unsigned int split =3D xhci_isoc_split(xhci, urb, i);
 =09=09u32 sia_frame_id;
=20
 =09=09first_trb =3D true;
@@ -4205,7 +4233,7 @@ static int xhci_queue_isoc_tx(struct xhci_hcd *xhci, =
gfp_t mem_flags,
 =09=09last_burst_pkt_count =3D xhci_get_last_burst_packet_count(xhci,
 =09=09=09=09=09=09=09urb, total_pkt_count);
=20
-=09=09trbs_per_td =3D count_isoc_trbs_needed(urb, i);
+=09=09trbs_per_td =3D count_isoc_trbs_needed(urb, i, split);
=20
 =09=09ret =3D prepare_transfer(xhci, xhci->devs[slot_id], ep_index,
 =09=09=09=09urb->stream_id, trbs_per_td, urb, i, mem_flags);
@@ -4265,9 +4293,8 @@ static int xhci_queue_isoc_tx(struct xhci_hcd *xhci, =
gfp_t mem_flags,
 =09=09=09=09=09field |=3D TRB_BEI;
 =09=09=09}
 =09=09=09/* Calculate TRB length */
-=09=09=09trb_buff_len =3D TRB_BUFF_LEN_UP_TO_BOUNDARY(addr);
-=09=09=09if (trb_buff_len > td_remain_len)
-=09=09=09=09trb_buff_len =3D td_remain_len;
+=09=09=09trb_buff_len =3D xhci_isoc_trb_len(addr, td_remain_len,
+=09=09=09=09=09=09=09 running_total, split);
=20
 =09=09=09/* Set the TRB length, TD size, & interrupter fields. */
 =09=09=09remainder =3D xhci_td_remainder(xhci, running_total,
@@ -4361,8 +4388,11 @@ int xhci_queue_isoc_tx_prepare(struct xhci_hcd *xhci=
, gfp_t mem_flags,
=20
 =09num_trbs =3D 0;
 =09num_tds =3D urb->number_of_packets;
-=09for (i =3D 0; i < num_tds; i++)
-=09=09num_trbs +=3D count_isoc_trbs_needed(urb, i);
+=09for (i =3D 0; i < num_tds; i++) {
+=09=09unsigned int split =3D xhci_isoc_split(xhci, urb, i);
+
+=09=09num_trbs +=3D count_isoc_trbs_needed(urb, i, split);
+=09}
=20
 =09/* Check the ring to guarantee there is enough room for the whole urb.
 =09 * Do not insert any td of the urb to the ring if the check failed.
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index 6201b6b..8391a2e 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1652,6 +1652,7 @@ struct xhci_hcd {
 #define XHCI_CDNS_SCTX_QUIRK=09BIT_ULL(48)
 #define XHCI_ETRON_HOST=09BIT_ULL(49)
 #define XHCI_LIMIT_ENDPOINT_INTERVAL_9 BIT_ULL(50)
+#define XHCI_SPLIT_ISOC_IN=09BIT_ULL(51)
=20
 =09unsigned int=09=09num_active_eps;
 =09unsigned int=09=09limit_active_eps;


