Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797220611;
	b=U/LY37X379p0UnyQDNtJ0kUwkKlQ3m0Fa+o1tOTxh6iv+TUL2KN1uOIoCC4+R2QkfJDD
	 RZnb7VemfaNfsy+GJkxWk5z4ml6PHGVOJlQ1Fq1fSnu2ziomdk76kAfM0ou9v7SWcvyls
	 lum2wEvgemz10mD7jbWvRFPylrP8Iml0IByDr3CFnrWjEtPhGCEZrO/6IoGqLHF5UK9l4
	 /lixQltEREo5zDJGW2u7FQtTtOLFxhntUHE9vUXsrR7+QJei1W5wqO8h+bJXVF5r1vv5E
	 P76M5jTwGBPKsy35vTrKnQAMxnno40XkOfowqGnxtfNda/AbeipbGo75oCLwmhLHISg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220611;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PmaN7al05SgURT6wLpmterUdubPO2HbpM4EwA8Fw4cc=;
	b=2gMfPSbzW/USPkqXnvNNOnF4djmF7TOo7tkEmkodnGhzBRogfrhwYN2bkzWiGk1iTfEP
	 RPytnk35sewrzWDIsZSEAJ20FLQnkPhyCiuUL+r5K5fMuaBGpi26eYQObl0PL1EaAv2IE
	 U55KUvOIeszXDDwLINdWQmiO/UhOiehI5b/FRqrgjRaazRe0yR0tvAwCqFq8x4fQKu3mo
	 Hb5LeoAJp0CaRce6vwCTQW/DqTkLdE1EqxXuO8Iw7QMTbjS6ck4yKEpID5qS3IBDq0FkH
	 OqjYqL4YWzdnTOnEzW+yeLVWuRy8QoexNxNiJhHsbt9bkdFY6xGw8UrcC9KlGskeRwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uqs+0S6x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA95606A31D;
	Mon, 14 Dec 2026 03:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uqs+0S6x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797220611;
	b=glBkQawopFHsSdCCPcyap9wEFb4zayvCqAqyQXt6EGRBAx7mzq0NP2jh2rDMczFSL90N
	 JO6TbLQhkYXJMxaGJ/8rn0JMVprkDVJmm46b2M+rvD35z6K0rkK7H6bHND2sMgz/J8VA/
	 uiuYhgODRk73rJ8e9zpOu9fwrlFH4inwL8/T7ciy8rbGJIgTq0/O3dHzsGtBaW2XrCaKq
	 bL1flHbwL+y7HawLWvGg/hadNbQyOp7ZmwI8z84dMEG3Gzb9KLyqwBZRQoaylKt45rnO8
	 X/PNkUgPoWQoSxr6tSq7CGzZ+HQ3iSyTzeNZHuv5lIzwQwOHUluYqy/hx4E2AMNRJVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797220611;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PmaN7al05SgURT6wLpmterUdubPO2HbpM4EwA8Fw4cc=;
	b=afwPvPIjEgyZtn+dsuYvJG31ZamkXCFNlnu8+W+SYeouiS2vC9R9MH9h4hsqfTlPh5jP
	 6njioIIicLit1mhR19rrpZeQPenEB2h94935z52nkd+NJGs57jjXCBqyIvcGlwTKNkxb/
	 ueQbHS/qx/io/jeAhFCEOtvC3b4qbNPE6BTyfUKqYJU9yWcPXS+WGsWHzzuXR14ZhvlA6
	 +CmGdG9hFA88+KIXC/6u7JufZAewn7B73xHmsnP/dyMR5OWxtHmsyMwX01ORRI+usaR+Q
	 +T385B4Bnt7qKUbfJfoWe/M/KrVUbLlaE6SNJ91TSHyaSy5yZSy8mZygH+c4/SqOlvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A50FB1F01563;
	Mon, 14 Dec 2026 03:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220611;
	bh=PmaN7al05SgURT6wLpmterUdubPO2HbpM4EwA8Fw4cc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Uqs+0S6xOwGYCcM9xIIkUL00RLaObmNg6nGZPLE+lna1y5z8ivWbG9Un8XP67FMBu
	 3P5Q+lKH9mXnTT3Z5WddNSd0aD0CZA/T8XpoD6bumGLhmsSsIkU3Jk+fjVzlkZaiXr
	 bjxJLmIgxMdL2dk95OXUaHwHPNk4zg//7xnw2Lvk1os9563s8vydhybBydFGFPvr3M
	 dEKNIegkd8hMX1zxxbU1ufxQUEqSUkcXf2O7J+fmX4nyMd3lPUbqWSAGNV5a7A1P6B
	 vdhcSUiRuiBriC0m0ZM/3VajvNg85WOIbATI7FYUZtvMnQVErqHRtEqCJzNB2QeWDj
	 4TiLA9z423p8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33F6F53912;
	Mon, 14 Dec 2026 03:56:50 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Subject: [PATCH v2 0/6] media: i2c: it6625: fix link rate, CEC and HPD
 handling
Date: Mon, 14 Dec 2026 11:56:44 +0800
Message-Id: <20261214-upstream-it6625-link-freq-fix-v2-0-0054c464554d@ite.com.tw>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPxoH2sC/4WNwQ6CMBBEf4Xs2SVtsSic/A/DgcAiG4ViW1FD+
 HdXEs9mkkneHN4sEMgzBSiTBTzNHNiNAmaXQNPX44WQW2EwyuRaCh9TiJ7qATnmubF44/GKnac
 7dvxCeywyfaitMgWBOCZPMm/+cyXcc4jOv7e7WX/Xn7n4Y541KlS6taQzid2fOFLauCGNT6jWd
 f0ABLG7sMsAAAA=
X-Change-ID: 20261202-upstream-it6625-link-freq-fix-589317a5029e
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797220609; l=3117;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=nx3KvZTqnJB+I4xojGoXBSVUlXwr3ICWHPt+33gAT6M=;
 b=luM15urG3YHwHiE0Bys9WcUw1C0wT0/rfCcxCvy9XMUgWDYMAIUvsJ7feaYbUn8gO0csDokR+
 7bIAwNkda5yB0ILjdx/hm5pu3YNAmDMibYMlAIEpr3mfXVW5JqMZxni
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw

The IT6625 driver reports a fixed V4L2_CID_LINK_FREQ, but the firmware
sets the MIPI rate from the HDMI pixel clock and the output format, so
CSI-2 receivers configure their PHY for the wrong rate in most modes.

Patch 1 fixes that: it reports the link frequency through
.get_mbus_config(), calculated from the pixel clock the firmware measures
on the HDMI input, and drops the fixed control.

Patch 2 adds a V4L2_CID_PIXEL_RATE control for receivers that read the
pixel rate directly instead of using v4l2_get_link_freq(), such as
rkisp1, sun6i-mipi-csi2 and qcom-camss.

Patch 3 fixes an older race on remove: a VIDIOC_S_EDID that arrives
before the subdev is unregistered can queue the HPD work again after
remove has cancelled it.

Patches 4 and 5 fix the CEC interrupt handling. Patch 4 reports the
transmit status before a received message is delivered, so a reply that
arrives in the same interrupt is matched to its transmit. Patch 5 drops
a received message whose I2C read failed instead of delivering it with
a zeroed buffer.

Patch 6 fixes an older probe race: probe created the debugfs files
before setting the initial control values, and reading an InfoFrame
file handles the pending interrupts, so probe could overwrite newer
control values with older ones.

Tested on a Raspberry Pi 5 (rp1-cfe) with 1080p60 and 720p60 UYVY input
on four D-PHY lanes, on a 6.12 kernel with the series adapted to it:
the calculated rate follows the input, and with the matching rate
rp1-cfe no longer discards packets with corrupted headers. C-PHY and
split mode were not tested.

Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
Changes in v2:
- New patch 6: create the debugfs files after the initial control
  update, so that probe can't overwrite control values updated by a
  debugfs InfoFrame read during probe.
- Patch 2: unchanged. The pixel rate control is a cached read-only value
  as in other HDMI bridges (adv748x, lt6911uxe), updated at probe and on
  5V and video change interrupts, before the source change event is
  sent. v4l2_get_link_freq() falls back to it only when
  .get_mbus_config() reports no link frequency, that is without a
  stable input or after a failed register read.
- Link to v1: https://lore.kernel.org/r/20261209-upstream-it6625-link-freq-fix-v1-0-01d5e1313154@ite.com.tw

---
Hermes Wu (6):
      media: i2c: it6625: report the real CSI-2 link frequency
      media: i2c: it6625: add a pixel rate control
      media: i2c: it6625: keep the HPD work disabled on remove
      media: i2c: it6625: complete CEC transmits before delivering received messages
      media: i2c: it6625: don't deliver a CEC message that failed to read
      media: i2c: it6625: create debugfs files after the initial control update

 drivers/media/i2c/it6625.c | 154 ++++++++++++++++++++++++++++++---------------
 1 file changed, 104 insertions(+), 50 deletions(-)
---
base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
change-id: 20261202-upstream-it6625-link-freq-fix-589317a5029e

Best regards,
-- 
Hermes Wu <Hermes.wu@ite.com.tw>


