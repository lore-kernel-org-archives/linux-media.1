Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630623;
	b=kb++MwQymmJnb8w5Kw7FWKxS+8Z54r3R6SwJY37YFXWkzNwAOtXGsRxIhlfD0h8gKwkh
	 0Z0dzdidcCHWOO0OdXjGpvin4pF911OfWQnZ7Ri2LMjZaUFhx5JufcxXkh9ZqHMqh1n3O
	 yTsWrooUs13lsolPB0BF1aPlTu3PhhAgVIo/02BRJMFeOQ49rTw4bhmZC/9k9RDe3G9wk
	 Is2gJVdtzwgPQi5JcsT4itVFSmLuLe5GL+9a4MPPfz8ReljIvJwBiCran3/aagQz0ccI2
	 2PpRIiQgWSyLQnCVAhyM+TfXXXRBXukG57mjdN20KpEWsR83W3GIPL7Zh6KfakYvFAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4U1aiW4CS2oUgBYZ7jhh5xhKf1hY4Awl9Uufz6+hvQU=;
	b=IZc5WXVDwKtaGuydRxu49zgtIIfAgYOGmQz5A0icLaiRfO/5vvz7WL0wOMXSQ36xkbhw
	 SGI1yTw6nznOSuNQ1FOSYzfW8s9/E/ip96e6xm3Dg71Pf+zWRMBn6sZddzFs4ZPUbm41l
	 HMR5yDJnjSGn/2jfGnFkD6tzphmdEnGvAuGXhggxO3VVP/jHFf6W/fRShY4YtDSUCvS0Z
	 yDkHRBHFfdpRqNg3W5iWe1gz49ksZIPFgjII1rk63tm5VFoQeDwWzhyEeJHUHg4bD3lbR
	 dv8yTBMMZRdx7qQAxN9+Mt1Abux5WoX2GccnjM04IfvkQ40YgbTgbbK+Sy46/KBVhgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvPenVms;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD3160A260C
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD3160A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvPenVms
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so1784595f8f.3
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630621; x=1799235421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4U1aiW4CS2oUgBYZ7jhh5xhKf1hY4Awl9Uufz6+hvQU=;
        b=fvPenVmssbieKjcXv/fxVkDdMdOkGrVgNlKG01x4nzEVzH8j8bZ/NOGHsrWQCzYYqU
         Ck/VO9USljfKwlY/AWG07PEVPFktEguG5ZF7Vw6dqiKISD9dEPbO7e+0so5r+cuUzkD9
         VDauEEJhmzMEztG1kW8A+088TMesGRHw1NIdzfNHrdQ3Ec5n0P33i+L914/Smg/d5oZn
         uwMs0xjG7HGt2h0qUWrGSHdccRjWf2dVvnbMyOz47BrOccSRdttkBQKzrOzRq6m2ywV5
         wINlx4y8G7NwxJ724u9GS3t/qhMVl89R+itfoIMjehpiBANTvgVRIfhutL5npLT8PxLV
         jNPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630621; x=1799235421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4U1aiW4CS2oUgBYZ7jhh5xhKf1hY4Awl9Uufz6+hvQU=;
        b=d7yBAg8rMZtIFckhDtCLsp//u9VcwK8O8YJHPHWor93k38cUGFK4F7mz8hHvCU9Bef
         XMhfJZufU+av5p5+lNMyaxp48CdvLA6SLzHaBF2Gwqic+lAVsvGHc0Dw1/a2uJOL6Y1C
         MZh3RlRwoc6K3Ba+Z5gPUk4KI0jO1taSgwF5V+YpFTNQOjxKY2ED4JZbMCY404h+8YB2
         AkKsC7WQ2TcPNoKY/RP/CY7hAVyxNkwMeRHUAnwG6nOgbT59HGdmB/5wogl83Ga+QWLM
         1CLyc+V72kfpSmm0q+9lsplbSRxnnpksHnTQmPDUYkUSPpqa0aBGo2fgQj6IW3xBkRNC
         5Sng==
X-Gm-Message-State: AB4q+uGGFuYP2hHx9KIKli91ImtJ9MWMawFVWcFRMyCDiyYExDMmH+jy
	UBI67v+TmscjVnMBe0n/bDA2zIFA/eSLPaDujE/lk5Ixj4Mdcfm0zA2N
X-Gm-Gg: AZFdTZd726QpV5yeHM3RfV/45Meo35ISNyQ0EjkCmsKhrCm9aX/Eq+Q3V70Q8HhZwFR
	q0ivYFzlDlOSjfXwMR6xO9Ef9DLwOIj+8ALb820cFzmGtY3U713cKJH+Adpu2koj0QmsxHCD/CU
	ba+JKx1lS8E7JC6WDieympv7dYO2tm7KRTnq9iERa346xLH6b6x+/bpAZNdPWU6orKEvpkQBO7M
	ToaSt/BQipkHXd4nYw1xcodxXS0bLrrsAsC/4KTJL2l7BXOtgiLmlAzzVsXXcGEQnRanDz4iHlR
	/6oRzQlRKZeCCe9n4TiKb6dRa7p2+nLwgoWAV6bL75IAUk4n7z0WB6EtxR8F2RO3w6N/cC4jG6F
	a1OcyaWpUpyUG46XaMNkSfGTJWgxm1ENc5jloxIcDx4rpud6CF5vtlKUlP7GqTCnwwZ5A0/qP+B
	+TBHz/0Xkn9ej5eDcjNYqsGBmafw8RDnj8gMeOhcId12S7orT6zUg7ZZGn2mIYwFtxERrHr9pBj
	cqsJVU4K6OT2r0/dCPgKCPwXVQN2K12b73QaDhvWZJ6Pe0JEutxRRjm0UexAQNUbiXUt1HeSW0l
	eqy9JFuSNGJ+oayxlmIzZp1ohe81JBSiROuwRv5PvRsy/uD5DC17HeXcwFtvMVdtEEKT/l1SpUU
	MWTCten6loypg6q+Js0Kz2NbYIN/gSwVDHsp8HKw+LRJVX38n8gIG
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr415829155e9.13.1798630620724;
        Wed, 30 Dec 2026 03:37:00 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm43038996f8f.43.2026.12.30.03.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:59 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	"Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	imx@lists.linux.dev
Subject: [PATCH 3/3] media: tc358743: Report the link frequency
Date: Wed, 30 Dec 2026 12:36:54 +0100
Message-ID: <20261230113654.1816893-4-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113654.1816893-1-b2rancourt@gmail.com>
References: <20261230113654.1816893-1-b2rancourt@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Receivers obtain the link frequency from v4l2_get_link_freq(). The
TC358743 driver provides neither the link_freq field of struct
v4l2_mbus_config nor the V4L2_CID_LINK_FREQ control, so receivers that
depend on it cannot start. With dw-mipi-csi2rx, VIDIOC_STREAMON fails with
-ENOENT.

The link frequency is not configurable by the user, so report it through
the .get_mbus_config() pad operation, as documented in
Documentation/driver-api/media/tx-rx.rst. Compute it from the PLL settings,
as done for the number of lanes.

Tested on an RK3566 with the dw-mipi-csi2rx and rkcif drivers.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 drivers/media/i2c/tc358743.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/i2c/tc358743.c b/drivers/media/i2c/tc358743.c
index 8c33212c0..bf63f752c 100644
--- a/drivers/media/i2c/tc358743.c
+++ b/drivers/media/i2c/tc358743.c
@@ -1777,6 +1777,8 @@ static int tc358743_get_mbus_config(struct v4l2_subdev *sd,
 	/* Support for non-continuous CSI-2 clock is missing in the driver */
 	cfg->bus.mipi_csi2.flags = 0;
 	cfg->bus.mipi_csi2.num_data_lanes = state->csi_lanes_in_use;
+	cfg->link_freq = state->pdata.refclk_hz / state->pdata.pll_prd *
+			 state->pdata.pll_fbd / 2;
 
 	return 0;
 }
-- 
2.98.0

