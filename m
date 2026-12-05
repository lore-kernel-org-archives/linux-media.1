Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481993;
	b=rQAcUQmelPHSxv2RkupvZFTSgmJAr/ZLS1py0iVxaZqVlq8ITwJoTteVPUMaHQeDkE1r
	 o9QCuxdvPE8krGvfREFw8CNp4aItGTRUPQOzI0sSZOdipbOB9tVe6/fuCbc/49O3YSjOL
	 i2Ebqm/6971s9epJP7w2HZRRB0XEp535+xrvMZ4vSDGaVgKHznAdeHFM7eOJF1ljDFes2
	 yyt3knkGzh4uNwUjHLmp2YqZwCNQ3PmaYVgUoGhEvqe568PHA9jTRcpm4IvOWd3KFBV4K
	 5E/apEbRH9/r4LxBZeMkYG1D5cDB+iiGc44a6nKWCrpv45FVGX/UjGnMUqprrhb2xFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481993;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=q0Kjq7aADNPx2IuzGP3zPdorR7Jiz/CwKJ8BJagU57g=;
	b=onkONORMl9Dt8jucV2Rn3sErvtPd2DjGIEpFTStNia8xiRLclouriaYMubgirgUvDT/1
	 hYtnXRzOHr0LEIqpNMeE3BSkwAAs8rlAPYwnwUnQP/ch4NMdgdcDU0u4J54uX8UpQGaAF
	 QtPP7B1S1MyroZB+xheTBT4GqNWU8IHggMBK8853mRPbyUxPruSXEU4TcRimecCZu8cgQ
	 k/UBW/toBfyox0q3kKXmFa0b5+IJO3Mp0NtBQWphfuZ0BGrwuznFipRVJQDbYJv7fvp9H
	 TgP7fjUJQiXNm8KSBJ6o9FEgrkKj/tgfHtPp0hI6QVpZWyWWM0EnxNsfWXrbLvtilDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=curtQgFW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mP79lEJ1;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC3B60A381B
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 14:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC3B60A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=curtQgFW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mP79lEJ1
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id 3EF7DEC02DB
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 09:46:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Sat, 05 Dec 2026 09:46:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796481992;
	 x=1796568392; bh=q0Kjq7aADNPx2IuzGP3zPdorR7Jiz/CwKJ8BJagU57g=; b=
	curtQgFWtM9fDjnFDgtiaaX3KYZC13EXjF+hD064WsYDHHP/p+QoLJGSeCNE/4Bh
	D+9nBSGwiFXCpz7vxjb+fAlNbsLSAwwmr1/ZTObAHipk7EouO1WtmpbnXyKFUEqk
	E64F42eXJb96SFidN/E8Xv79cLWIWKolhnztUEl99SQBOE1M9D4ogfqUKsRWQcd5
	H1shsOWWbliY7IOCfsQIVo6Pifsoayezp3hsoc8WOkklqu/tfsbEkdPFZCQQ6mDw
	Imm3DYYwrTSM+ExK8VZzamvcUKidZ2Ds34IIOtUPJO4wtSbKskJkN6uldiHpH3K/
	FvCrKjtWk0ofDgb8i9HcLA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796481992; x=
	1796568392; bh=q0Kjq7aADNPx2IuzGP3zPdorR7Jiz/CwKJ8BJagU57g=; b=m
	P79lEJ1QOIpq6QzdvwoDyJIZ2wsCMZKWHJ/fw+tKAoZsFfUwUo6eGy3dUdkskSdr
	wAo+VG3pLvFffeU2Qhy1JqIK9tz9vzXtwc31sfmA5B+8gOPdLsEaCopYLO3dsafb
	HHQ6PPipdK9fmq4hCQgeqqb5N7Crrzg5Y4UzWxVdW/87jWSCA2zlaoU9QPk9YFe+
	xEoKxlXv0KToEwd2QFBqsSDFwnYUNmjuusjm63KCK5LwIwrWv0dNApF/H9PqUCYh
	o5TyTCaj1sBJJodaiveoWWCdRCxeqc4mum49hRGjEfBByZLEY+stj4HTR2Z2Nq7J
	9n1Ltv/uz65Pv9ajw36WQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796481992; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:Ow1j44U6s9Op46OicmDwP7pvf/3mFPJtqvs9MAhBvqVQdi0
	/EwzhaqEgS9qhQNXmELZSC7g24KGUkLqBzrgZ1y/zVddOqMa1bvf6NKhVqN66L2i
	d2E5D3YAe4udmBCRVb+5j4rLVHfl/4V5uJlpDuPzLsA/BTTmMkZxlEUNKs1XEb2u
	OdS7RG8IYmPBltBlNh47ZHl+9tkjmuYhx6YaNh1dsX2PGy2BahewKqfI28A5W+ma
	/Z5hjbZh0sYHVR2Lcnwqeclvm8A3Bmd7CFgyvE5b2LaPYoPaiM9xYNq02lLPCEpb
	6rRbbw7bmvWj/Hjjs6tRvmu0xFA+7ExWqH3FXHw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uNpRC88ZNpGCvU+uLaZk/92mwn7hsFytQo6mjbs64n8=:nanuVWKLJGqf2VTxxzav1qrcjdB5rLfVZjrm6aL0DyA=;
X-ME-Sender: <xms:yCMUaynwe1eiG8FQJwB1eFR8Ypdt6CAsrE_tBeEjBkjbu_r2pvtK6A>
    <xme:yCMUa0w2hhyM7DDMI_GmJcC9AorDOMacdKP4TL9OcfwJXIajhBLtbgmcN4mJ6sRJj
    ZKr64rW9EasZQqhewiSV7cO51zms181eHlgafppqpKszIbykWiWS6Y0>
X-ME-Received: <xmr:yCMUa_rcBb6yXiAoeTOTlwEMKpdc8sxdmt7Q6xVFwWNA2pFEGBTNyxHCNExRqgNe8uuMJIGvb94_wdLA-n1UbuSdixWSeIg>
X-ME-Proxy-Cause: dmFkZTGizQf7CzWeEZfcTU8CXbWELRhIpz7afMO5MYinnT8yjtARNTcFGVOfo0kDnbrlKI
    Ism2eidmIXd64/LF7VOUUD6lSb3ySXJlVydlZUJAOYmYavikMqYW6MQfrW2w1/zvDSzd10
    44r/VZtVQkGBrUcxYjn7xQpDzbWLtLTTS3qfylL64e4jUeN4LTc38jhY3HO6CXcmL1YolE
    kbNi/0i5TGKzx89H6q/z3OLk6LV4dYkosxgO4Z1GcgjlzTLRKv4vkzLrkQ2KH/t2Codvzq
    8WYEgRXKBCrSsadOSU28rNtwrtHWxo0lq5SYxGPii8hali7bnEMAwMbjb3sGpws8ByIZPm
    pJaoqMvZhCXHDs4NptpygIXcXKZNx1fY1gomhMeELOTdrRoBQMuTWHnEa2nOUOpDrpVlZC
    kNCxq8N5hNUpFFnw53PnDvHy00kyjgHg5qTuNF89pE7Mc03SvRA1+NajiQQnazGg8QkQpN
    AljpMhI7GWcROuBqrAPQLeCgV3CiZNrBewOcre4u2f9VDZp9JZJpnEHKS0P062/AULFDIO
    Vx4MkbOOKwZ2ThXhELs9cX9Df3UqR9ftdi3EULfdOmFfua+xmfBn/V2ziTOLw2hE5NuDPd
    N3a6dvGDW8S1WdPWZ5LVURmXbO0DCDCPWW3ZhSlr1DdKxqhsw/SY4QJncHuw
X-ME-Proxy: <xmx:yCMUa762Ta4G7L7wjLvPhFsDx7cAuLr4OeWAfdg2-_271DgE7Yukbw>
    <xmx:yCMUa-desS_we3oUNeRM9awToeR-_tvtZI-0n2zBo-YxS26IsYV_OQ>
    <xmx:yCMUa45gbAdPzxuME4FOrGp8A9xRnVBVTQ8sKPlHL9psLffSJfN3aA>
    <xmx:yCMUa9uEgfZUobi-D3QlVXXTook6ZqCQh4Jx76zu2yVpOXGscUYC4g>
    <xmx:yCMUa9oLwrMVz5IoBdrG35lIYV6ZCuRIuREv04ZBo-uNOLelcZiMlJuZ>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 09:46:31 -0500 (EST)
From: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Date: Sat, 05 Dec 2026 15:46:09 +0100
Subject: [PATCH v3 2/3] media: uapi: videodev2: Add 24-bit Bayer formats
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-v4l2-add-raw-pix-v3-2-675e105dda32@ragnatech.se>
References: <20261205-v4l2-add-raw-pix-v3-0-675e105dda32@ragnatech.se>
In-Reply-To: <20261205-v4l2-add-raw-pix-v3-0-675e105dda32@ragnatech.se>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8138;
 i=niklas.soderlund+renesas@ragnatech.se; h=from:subject:message-id;
 bh=nanuVWKLJGqf2VTxxzav1qrcjdB5rLfVZjrm6aL0DyA=;
 b=owEBbQKS/ZANAwAKAQm0/3kE+U0kAcsmYgBrFCPAsQmfdWGcyP0RDamkA1v0R605/G4K3Va7d
 5wjog0tZSWJAjMEAAEKAB0WIQRwy9J0OLNPX3a0+3gJtP95BPlNJAUCaxQjwAAKCRAJtP95BPlN
 JBttD/432AJc+DScIRaL/1J/u7Fj4xxexBZhHHchX42D8UjqsEa8LMDPpYbP2j9Iuy/5aTVYgZq
 OtgVaxB9EPyU5tUrCUQZDbZEk7QE30QKo5rHlNeQzCoRtsCFeBt/23G6EsIG8S81p8w4BDRwcKO
 7g7Ab4ohVxjByxSsXNZuHw97vVWijN3GXvXwaFPHzJtd4mfCMidC2BstW+BYxn8IgxwAeBm3YBp
 T6v/rDaMCAI3iuVjd5a5Mb3uWS2OoAW3cqfVGoEzJ9yiOOUUTjHA5UvFmdmPAOWmt3Qagi/clW6
 povNSzPnl3qiCyWt8/FB7pKJ2Zz7hussyeLJV+V9fE9Ri63UudleBdbtlPgvTg9lT8xTiPF7UAS
 7PWmWsiwkaW2I17LKDaU3UrW/Lwi7tzAcEJeaL4iS86YvE+gaM+Ccer+//aEXpS6ch14sbsuYrI
 +yXgIN/qmdq1xQNqzT2+LFdN+fh27CkYC9E86J9p0nE8bS+Jq5jXP7O6ApjkpeUvwNUBsFnC2zt
 CkmoWZQurG7woWxusOnt4951GkYz9U++efNaKlUUFh+sa8PSRlrX0FD9VzqRIkkBorRK9LVVdjs
 u7zJhsTPdePMAsbRBHyMTpSODwiv69YRmQcqxBQ5cLOwhG8yM1Dx9FM14JjkISEpDkhueggylMe
 8m0ndXY2CLyu78w==
X-Developer-Key: i=niklas.soderlund+renesas@ragnatech.se; a=openpgp;
 fpr=9976695FE98693307BF360A2F1591ABD9588DA5F

Add 24-bit Bayer formats and documentation.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
* Changes since v2
- Extend documentation with unused bits.
- Add all permutations to v4l2_format_info()

* Changes since v1
- Use same table format example as for other Bayer formats.
- Add format to v4l2_format_info()
---
 .../userspace-api/media/v4l/pixfmt-bayer.rst       |   1 +
 .../userspace-api/media/v4l/pixfmt-srggb24.rst     | 103 +++++++++++++++++++++
 drivers/media/v4l2-core/v4l2-common.c              |   4 +
 drivers/media/v4l2-core/v4l2-ioctl.c               |   4 +
 include/uapi/linux/videodev2.h                     |   4 +
 5 files changed, 116 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst b/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst
index b93e66d6a27e..9d76def66648 100644
--- a/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst
+++ b/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst
@@ -34,3 +34,4 @@ orders. See also `the Wikipedia article on Bayer filter
     pixfmt-srggb14p
     pixfmt-srggb16
     pixfmt-srggb20
+    pixfmt-srggb24
diff --git a/Documentation/userspace-api/media/v4l/pixfmt-srggb24.rst b/Documentation/userspace-api/media/v4l/pixfmt-srggb24.rst
new file mode 100644
index 000000000000..f30089052de5
--- /dev/null
+++ b/Documentation/userspace-api/media/v4l/pixfmt-srggb24.rst
@@ -0,0 +1,103 @@
+.. SPDX-License-Identifier: GFDL-1.1-no-invariants-or-later
+.. c:namespace:: V4L
+
+.. _V4L2-PIX-FMT-SRGGB24:
+.. _v4l2-pix-fmt-sbggr24:
+.. _v4l2-pix-fmt-sgbrg24:
+.. _v4l2-pix-fmt-sgrbg24:
+
+***************************************************************************************************************************
+V4L2_PIX_FMT_SBGGR24 ('BG24'), V4L2_PIX_FMT_SGBRG24 ('GB24'), V4L2_PIX_FMT_SGRBG24 ('GR24'), V4L2_PIX_FMT_SRGGB24 ('RG24'),
+***************************************************************************************************************************
+
+
+====================
+24-bit Bayer formats
+====================
+
+
+Description
+===========
+
+These four pixel formats are raw sRGB / Bayer formats with 24 bits per sample.
+Each sample is stored in a 32-bit word, with 8 unused high bits filled with
+zeros. Each n-pixel row contains n/2 green samples and n/2 blue or red samples,
+with alternating red and blue rows. Bytes are stored in memory in little endian
+order. They are conventionally described as GRGR... BGBG..., RGRG... GBGB...,
+etc. Below is an example of a small V4L2_PIX_FMT_SBGGR24 image:
+
+**Byte Order.**
+Each cell is one byte, the 8 most significant bits in the high bytes are 0.
+
+.. flat-table::
+    :header-rows:  0
+    :stub-columns: 0
+
+    * - start + 0:
+      - B\ :sub:`00`
+      - B\ :sub:`00`
+      - B\ :sub:`00`
+      - B\ :sub:`00`
+      - G\ :sub:`01`
+      - G\ :sub:`01`
+      - G\ :sub:`01`
+      - G\ :sub:`01`
+      - B\ :sub:`02`
+      - B\ :sub:`02`
+      - B\ :sub:`02`
+      - B\ :sub:`02`
+      - G\ :sub:`03`
+      - G\ :sub:`03`
+      - G\ :sub:`03`
+      - G\ :sub:`03`
+    * - start + 16:
+      - G\ :sub:`10`
+      - G\ :sub:`10`
+      - G\ :sub:`10`
+      - G\ :sub:`10`
+      - R\ :sub:`11`
+      - R\ :sub:`11`
+      - R\ :sub:`11`
+      - R\ :sub:`11`
+      - G\ :sub:`12`
+      - G\ :sub:`12`
+      - G\ :sub:`12`
+      - G\ :sub:`12`
+      - R\ :sub:`13`
+      - R\ :sub:`13`
+      - R\ :sub:`13`
+      - R\ :sub:`13`
+    * - start + 32:
+      - B\ :sub:`20`
+      - B\ :sub:`20`
+      - B\ :sub:`20`
+      - B\ :sub:`20`
+      - G\ :sub:`21`
+      - G\ :sub:`21`
+      - G\ :sub:`21`
+      - G\ :sub:`21`
+      - B\ :sub:`22`
+      - B\ :sub:`22`
+      - B\ :sub:`22`
+      - B\ :sub:`22`
+      - G\ :sub:`23`
+      - G\ :sub:`23`
+      - G\ :sub:`23`
+      - G\ :sub:`23`
+    * - start + 48:
+      - G\ :sub:`30`
+      - G\ :sub:`30`
+      - G\ :sub:`30`
+      - G\ :sub:`30`
+      - R\ :sub:`31`
+      - R\ :sub:`31`
+      - R\ :sub:`31`
+      - R\ :sub:`31`
+      - G\ :sub:`32`
+      - G\ :sub:`32`
+      - G\ :sub:`32`
+      - G\ :sub:`32`
+      - R\ :sub:`33`
+      - R\ :sub:`33`
+      - R\ :sub:`33`
+      - R\ :sub:`33`
diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-core/v4l2-common.c
index 4850d22099c9..558adcf6675d 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -406,6 +406,10 @@ const struct v4l2_format_info *v4l2_format_info(u32 format)
 		{ .format = V4L2_PIX_FMT_SGBRG20,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 		{ .format = V4L2_PIX_FMT_SGRBG20,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 		{ .format = V4L2_PIX_FMT_SRGGB20,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SBGGR24,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SGBRG24,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SGRBG24,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SRGGB24,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 
 		/* Renesas Camera Data Receiver Unit formats, bayer order agnostic */
 		{ .format = V4L2_PIX_FMT_RAW_CRU10,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 8, 0, 0, 0 }, .bpp_div = { 6, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index 6630ec764245..daaa209fee34 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1438,6 +1438,10 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 	case V4L2_PIX_FMT_SGBRG20:	descr = "20-bit Bayer GBGB/RGRG"; break;
 	case V4L2_PIX_FMT_SGRBG20:	descr = "20-bit Bayer GRGR/BGBG"; break;
 	case V4L2_PIX_FMT_SRGGB20:	descr = "20-bit Bayer RGRG/GBGB"; break;
+	case V4L2_PIX_FMT_SBGGR24:	descr = "24-bit Bayer BGBG/GRGR"; break;
+	case V4L2_PIX_FMT_SGBRG24:	descr = "24-bit Bayer GBGB/RGRG"; break;
+	case V4L2_PIX_FMT_SGRBG24:	descr = "24-bit Bayer GRGR/BGBG"; break;
+	case V4L2_PIX_FMT_SRGGB24:	descr = "24-bit Bayer RGRG/GBGB"; break;
 	case V4L2_PIX_FMT_RAW_CRU20:	descr = "14-bit Raw CRU Packed"; break;
 	case V4L2_PIX_FMT_SN9C20X_I420:	descr = "GSPCA SN9C20X I420"; break;
 	case V4L2_PIX_FMT_SPCA501:	descr = "GSPCA SPCA501"; break;
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 85a32dee4e21..027c7c7a352c 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -748,6 +748,10 @@ struct v4l2_pix_format {
 #define V4L2_PIX_FMT_SGBRG20 v4l2_fourcc('G', 'B', '2', '0') /* 20  GBGB.. RGRG.. */
 #define V4L2_PIX_FMT_SGRBG20 v4l2_fourcc('G', 'R', '2', '0') /* 20  GRGR.. BGBG.. */
 #define V4L2_PIX_FMT_SRGGB20 v4l2_fourcc('R', 'G', '2', '0') /* 20  RGRG.. GBGB.. */
+#define V4L2_PIX_FMT_SBGGR24 v4l2_fourcc('B', 'G', '2', '4') /* 24  BGBG.. GRGR.. */
+#define V4L2_PIX_FMT_SGBRG24 v4l2_fourcc('G', 'B', '2', '4') /* 24  GBGB.. RGRG.. */
+#define V4L2_PIX_FMT_SGRBG24 v4l2_fourcc('G', 'R', '2', '4') /* 24  GRGR.. BGBG.. */
+#define V4L2_PIX_FMT_SRGGB24 v4l2_fourcc('R', 'G', '2', '4') /* 24  RGRG.. GBGB.. */
 
 /* HSV formats */
 #define V4L2_PIX_FMT_HSV24 v4l2_fourcc('H', 'S', 'V', '3')

-- 
2.56.1

