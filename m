Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320513;
	b=mCo6rCaDWBlwL6d2PPvC+2DYWOQgl3FJmq/t0QUjjIXpbWEvqngOruZWwK5CVynKNqq6
	 7BNjU5NHsuoeKpXfPrQl8IqzkC4gc7no+8iOKKwQ87KZM6rO2l4R7+WddWMx8QtoRN8uc
	 uzs3oP4FQIAui3+S7jqSUpwm6ctyFXGI885hvOlnbAx2XbjG5GLD4poE28hOXzqMsJ864
	 oRMWcbaym4pi5TvRndSs7enJxXLSew5tMnM1fdulK1AvxnWWuYd8VNu/IdNjLKFFlPf8Y
	 79JNP3zKr3WZ3lXHV1rVZF9Z/6/v1A1N12LoJwFotV2RIJsbTm6Z5lMOnKlTfwBEGmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+MknDB+FPR+oSUNLEGJRMr4r5Db/DsNwbiO4iAXm52U=;
	b=OHCoKoQx8kqbB3OSGzdZZ1W3QBaviEjbo/CCS+g6r5I8c1tlW7uHNW5aOu2hCfa1ZXMW
	 17GcvJ0mapKmXo7CbK8j8ujr4j+yATy/kigZDyY2PnXkhN2GijT85/ufho3pK0Zq5R1vR
	 Mlx1eheA31LYvkuDvB+8oDLNMuBkfSpWUCSOxeIMr3j3PNyR+sxpXdmETMxfMkfbeQCD5
	 MaqNclfT46on0sAZ1wbuMSiya2JOQF1rDzDZ9MAgq4xXll9bqQ0B0BTJQ5zKLYm7pF4zK
	 wsW1cW1jPEnOwJY1uqxYMWG86lbg2qj0/ITDPXmzvAj9NT8YkOa1OzdsspXoRPiSsNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s71P9/o/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278B6606A68E
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 17:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278B6606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s71P9/o/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso159043f8f.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 09:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320511; x=1796925311; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+MknDB+FPR+oSUNLEGJRMr4r5Db/DsNwbiO4iAXm52U=;
        b=s71P9/o/qJ6fZO0aOjDumUDlnXlZkekhDplwRRex2ScDFDmbxe6INbkyu6/FwiOogu
         AmprndLTAA9N1hkoeiFH0eYMINasbxjtpmaiDgLWf0It6Cut9fhfQWRMTTOlELMVmEXl
         cRJuGtdwyVacu/5Olnv3qHQI6dsyzPRJZJUe/W23G0twiIE4a0KSIJAp7vG4NSPg5WzF
         qs4bu9x2aqtcxDIWwKMp4y+4PEHhjsSjss7D51p94/eFt+9OJACKbKEfmaMt28tzhuRO
         AKSfn1kikmiLL28YbI5KbYXxsdFytxevhDYTrzKJn37yBOnucGqWz5PNeVbVb49kMiFn
         RjiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320511; x=1796925311;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+MknDB+FPR+oSUNLEGJRMr4r5Db/DsNwbiO4iAXm52U=;
        b=VBi86R8X8a4afgdwOF5y8ucC1jmN8ZtOpm8C7KdsS0jrVE67sDp0Sz2z9TBaAvfpTL
         eBw/8J67q3pRu0RkSQ7untZFSYGIJMPf51JRBOwUd3xJgZHbyncFqp0yYo/mUPAArqe5
         ksug5oHa5lb7Ug3gtC6RNhcDfROdkkFKdFRs7ZuLa46zNtbPMW7PKEElJtMN1+vFjJWQ
         tZr+O6NN7SuiJI7xRS8p8nxPlHyC5a9iKVZJ6dKx44g28HS79tJrzjVfdK3I/xjupWOD
         F4hqPuuN9p2m3LFoOhTvLNS4dq86iddHJm2xudfjo8O03NujLKuDTwL8eT9cUf6uPqvG
         9SyA==
X-Forwarded-Encrypted: i=1; AL+hErFqBc3YwjBiUSz5WcJGDJ+p3ihWGnM/1H1x2ylTM0WqMKN+8FRpeyAxB6Cdjxx6eJOCgU+8dvTJr46jFA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8d9oQnA5NF0HLDkeiOpuZdh3JhT0lsKr8VKaWVz/x5n9dTLEs0
	2BCG2iloZYyLkI7grOgjGNIsSEDWnV4nlNZswt7BF0GbtfyLVECNqOPk
X-Gm-Gg: AZFdTZenmHfJ5Dyen24zCBeR2AxyCgMWLBbI9NENmFsxH2iusUAi25nN3aH+9TZ4tkJ
	v/bkg7//KFJu6JwsOf+y9H5JUrZfn+JsaTKuci3reXBE/aWg385TnlaOS97kM4SimRSKF5bg8cu
	hk5tZzlz7cn7rcLSkueZ7+bZeMQQD3XMcfCYXasoJN+KsoTiezl3otkAzjw6AE33NzaYsdBOIez
	akd8BonMmAA51TUWw00fzRUNmAMeirUErRfSSA9CVDRIlQxKScavgx9FWu2X6UlHCOxToRfeT6n
	sem/FPmDzyU0H62zuOoHtuEdT8ePr/o+kHkp5FIy6cM79Z1nzJE2HL9hFQ131p9JQzzo2aVg7sI
	IgXUaj91EA0ARFz/EJ08Ev5cyhvYgkm5sKzUF+4mDlanf20UpqIcDUWBu68tQwg5F6PjV0klNRe
	GTIwDpfYU4kS4VE2/9i53t5RyRjH+kDu8v5TRWMhIJFaxgXjP7Z67wJTIDa0evHlydhBC3kcwGS
	7xFoA9bqgO0hQBetGkcnwRnqbgCu8D9KgT3MHDJ6HKbL556BI1rV3qrXcBvz4/cnOb6r25yzfQd
	afjfqNtbmINBkPpiDocAEyFZV2zOegov5Ar9hFtdCC17OSqQr8dogElQNRio0SUpx0SMKw3JYXE
	AA414AtbetUcAf+6yq6oKiNOfqAJTcbdsEtqR3eaBnQ8akI8YdDl2qm3SII4YrK4ApuQw
X-Received: by 2002:a05:6000:2881:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4b80908279fmr50772763f8f.50.1796320511327;
        Thu, 03 Dec 2026 09:55:11 -0800 (PST)
Received: from PC-Marco.local ([151.59.145.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm486985f8f.53.2026.12.03.09.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:55:10 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Thu, 03 Dec 2026 18:55:01 +0100
Subject: [PATCH 3/3] media: i2c: ov8865: Allow fine analogue gain steps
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
Message-Id: <20261203-ov8865-fixes-v1-3-2bedf7e05579@gmail.com>
References: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>
In-Reply-To: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320506; l=1643;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=ZaPZG8/6XXl2w3LjFnO4UasGDKRmZpjHIfs5QfXhHZ0=;
 b=XYgTtQ0LjhmoYacvbBbsddwv8ClNGISJkGOftFvuE8FR0x5IGh/h2oucHDlU197SJltVEZHQ0
 Fzj7EeVWyyqC2Iyj78u8mJVVdfUmBs4bBAw3f2EPgUWdrMfRpaILPFw
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

The analogue gain register (0x3508/0x3509) holds the gain with 7
fractional bits, 128 being 1x, but the control has a step of 128, which
limits the gain to the integer values 1x to 16x. An AGC can then only
move in steps of a whole stop or more at low gain, and it oscillates
between adjacent steps: on a Surface Book 2 at about 2.5x-2.9x gain,
libcamera's AGC gave a luma standard deviation of 1.4-1.7 with a step
of 16, 0.5-0.8 with a step of 8 and 0.03-0.10 with a step of 1. On a
Surface Pro 7+ the software ISP stayed at a low gain in a dark room
with a step of 128, and ramped up to the maximum with a step of 1.

Set the step to 1. The sensor resolves about 1/128 of the current gain
(1/64x at 2x, 1/32x at 4x, 1/16x at 8x) and ignores finer codes, so the
finer steps stay monotonic.

Tested-by: irishchug <75328733+irishchug@users.noreply.github.com>
Tested-by: Firas Sharary <29305778+T-Caster@users.noreply.github.com>
Link: https://github.com/linux-surface/kernel/pull/181#issuecomment-7225079329
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov8865.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov8865.c b/drivers/media/i2c/ov8865.c
index e85e4c974..0977f2b3b 100644
--- a/drivers/media/i2c/ov8865.c
+++ b/drivers/media/i2c/ov8865.c
@@ -2528,7 +2528,7 @@ static int ov8865_ctrls_init(struct ov8865_sensor *sensor)
 
 	/* Gain */
 
-	v4l2_ctrl_new_std(handler, ops, V4L2_CID_ANALOGUE_GAIN, 128, 2048, 128,
+	v4l2_ctrl_new_std(handler, ops, V4L2_CID_ANALOGUE_GAIN, 128, 2048, 1,
 			  128);
 
 	/* White Balance */

-- 
2.56.1

