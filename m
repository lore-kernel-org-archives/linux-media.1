Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763948;
	b=4rGqeZGENRRVc5NL+7R0/nae09RgwxdrN/o1nra53U8HYovjx2zqrsGdKub+RNl0/zHw
	 zL0C5p2tWHN1HxfdWHC+MTb7DkDlGtkI1OLbrwqSsv6l30t85uY5myUb+R7cQrxsiEcmr
	 N+o4nGbcEN7zd6iZRfSBPlUTKOMjNBRL7fZa+OU3wWoQRngjo7bZo75znvbLNPzZUiRCe
	 jsVFZXVmpsCse/bvpGYvn4F32nQjTHUUdn6tkTMm1ZiwA5D74W1JfioQ9AJBzgbkPZxpd
	 MiGouJT8TSPequ/BaHFPadHmsEit8z0GDlfTfhbAmZ+lY5pya8p6frdIpDmwy3SsU9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=lq+xqnCa3ddbz3I7Cz1QxA1MubYFvJv/GZ1KCuYrBS4=;
	b=wqU8xy/tmSObXpTBIHEbe/OUe7ddN+4Ww8iRiDHXonIEdxlpBOjM1Gi75gZxyaIrxLbC
	 1ZrZVryxM5/qT+Z+x2ixDs6l89oUbpwyX4dU+m1eFPg7BdVnsyh66Z142T4Z8jvoity/U
	 6+gGUgtbtFBx/6xRaY9w49RPS0v8vJlxjRAnLOkR5sRihpQCk0AP+8oDpl82HOX2kD2Z/
	 +xtngC4AvRo4PFPKFELC1K9hUJr3mF9GPpNZ/+xr8mSbsPsOrYP4To6iil15aaEhKFMtp
	 ckD072B00UMX63NVmURp0yf33jTpecQtf+yoHMNwBC1XKp1HcobFfBFOnCkUUpKIp1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTiqlicm;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4457606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 00:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4457606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTiqlicm
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f16b711e33so2835012f8f.2
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798763946; x=1799368746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lq+xqnCa3ddbz3I7Cz1QxA1MubYFvJv/GZ1KCuYrBS4=;
        b=JTiqlicmbcjKiBTmXQzKQY+DRo8PihYpnWwCxWDrkUAFewLLQK94tLQ76xedR0CdWe
         wLquqkjDGH7ApNiBmJvnGFB0inmxP4eMK3mjS0X9zHRVwrXhYFU1JxsnuljQx5TEXb2y
         X3ziYQ6dVz6ipc6kzub95o17I4wK3iPB8w+yIM1EVztDMGOnX9HFHEtyXld/U6eGIvTt
         fimi9wpaMm0ARUICP9+asyMErdeoIa+D5xSkIsfAgJSgJYPQYHlqgaXl8V+8oJeUJWJE
         cvaEPoajW6RNRZQXaNky9oOnLGBPmbu3l5QXJ90C5J2c5E9RlnAg/fOBGBtgJXjlxpeM
         koWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763946; x=1799368746;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lq+xqnCa3ddbz3I7Cz1QxA1MubYFvJv/GZ1KCuYrBS4=;
        b=mfbPM/0inSGIDazM0JKmSK4bztWMtC59PB7qxSj3wJc9VESlrhAmdxxjVSSQsVBy1r
         FzdF+P2y44sPImbo2jRBt7B0eBYfWBHRoUkwe47u1/YO/frGUPuevqwGwdrt4cmud0CL
         hVHWkCbOcheC3bgIP6l0tmB7EZ+wdi644XQT4ZJ1RBNfm1781YSM7ZvwS6vnPiE7bP7z
         7N/e1I8UksPWmvZehsjPatXr5xiCLz7lMe5hMsAXi6qcDMu/zGK5rQZ1YGPIVrT0PnB0
         8CQDyCzQ9O1WqEMDNcpKeCwjNbNIBxpxJEbLn4gFg3iv6SLvy9zu8PVeh6+ZBduakD6E
         mXtA==
X-Forwarded-Encrypted: i=1; AL+hErEhIYi/K2VUOnQZKqSRybgo7y3wUprURv21xNAbYmrKmytsdwvuDW2pyoku77YCMn5cnPCzj0zLe1a3AQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHw/7OcebfvKMYQjP0bblQTjUwiqOBlYelOXxQjmslsIzDI9+q4
	aYrpzHHjdXuXRuW4X9SO5uHu6WkLSikQvJ4T/+hDvaZiBi7F+mBtCpEJ
X-Gm-Gg: AZFdTZfbh2EUDEL6VXGKUQCR72gMEauNivYmBmz+vLwCz7HQxi8AMyhMT+gV7PESfOJ
	8TJnnIiGB8knbzNpS/Vzu46aceADac8lXTiJCtsEnKqH2VPHA9fTcKaSaid9SRzxV1hG059KAHv
	61xGKo3Q9KFJGZRFyTKajVtF6f+M8RvU0F5tSG22oA9Px5O8oobxA0PaS/wpQnpNeJhadCZcuHg
	IKmXGuP9L6NstpoJ3jWRSn3P25tX6TaEIjYmYxhokrHFUhuTcrrgdIRbI7qlHGkjf16xuZgA/2p
	SSq2iL4/dC3hH1x6gmziC5uJX0qk4nPx5JwNpn1RVcE5EjSbmYj8cgUWO9V9NZNq5VDOkNA7cPX
	WBeyiqLbfosBFo2WARAep6L3bMqKKr6+8eWQSyAhsxcAns8M/AUPLUhfuvF9vWngW0IfQ/p1UnX
	tDkWEDgBSY5YUOPdmtjl+/l6n37Wqd9x4ZMMfvhI/BziBivAZI/uEWZ2nkhbW2jaxw1gU7NJG2L
	69N836NDdFWfuexetgSTBqnHXNj3fXk1lmggGOWK44X3LUUZWfZ7JdMtlLKMclWjXA1YRIZaL6b
	nKedYvL588fweawIBHcG4MdDcknPvLQWgFErO8lAqYP8Zwu/w5HDCjTpiU0MtZ9GDDZLrGr1JD1
	U06t6APF8+VRNwagvaM0A
X-Received: by 2002:a05:600c:3ba1:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdcf8c956cmr456407935e9.14.1798763946074;
        Thu, 31 Dec 2026 16:39:06 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm907823515e9.8.2026.12.31.16.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:39:05 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND 4/4] media: verisilicon: hevc: Check the tile sizes buffer allocation
Date: Fri,  1 Jan 2027 03:39:02 +0300
Message-ID: <20270101-hantro-hevc-tile-bufs-v1-4-310481145de4@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
References: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798763847; l=1373; i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id; bh=ziV+pa1KYAiTKs5TnGZ7cZj09J0+ZuSFhzLDNMylDFU=; b=oURm1P6MhGRWVi46Gc4230Tr8EwAZy7wVkuh+d4YqL1ZFLzFf2Yuiv+mGeVpStT8HV0RGqzT5 CGioEkEqeFDA/f1bg13KF6mcxicTvXTOtS4ToGcwxg9Znu/8WfyaEoV
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519; pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
Content-Transfer-Encoding: 8bit

hantro_hevc_dec_init() overwrites the result of the tile_sizes
allocation with the one of the scaling_lists allocation, so a failed
tile_sizes allocation goes unnoticed and leaves tile_sizes.cpu NULL. The
G2 HEVC code then writes the tile sizes through that NULL pointer when
the PPS enables tiles.

Check both allocations.

Fixes: d7fe48e8d99e ("media: verisilicon: hevc: Use alloc/free helpers for auxiliary buffers")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_hevc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/hantro_hevc.c b/drivers/media/platform/verisilicon/hantro_hevc.c
index a3d161ae93..e5bdfbf3e4 100644
--- a/drivers/media/platform/verisilicon/hantro_hevc.c
+++ b/drivers/media/platform/verisilicon/hantro_hevc.c
@@ -224,8 +224,10 @@ int hantro_hevc_dec_init(struct hantro_ctx *ctx)
 	 */
 	size = round_up(MAX_TILE_COLS * MAX_TILE_ROWS * 4 * sizeof(u16) + 16, 16);
 	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->tile_sizes, size);
-	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->scaling_lists, SCALING_LIST_SIZE);
+	if (ret)
+		goto error;
 
+	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->scaling_lists, SCALING_LIST_SIZE);
 	if (ret)
 		goto error;
 

-- 
2.98.0

