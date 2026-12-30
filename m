Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630630;
	b=wUXOzFnSk/sSagjKHxxNmm7sKUqejauQKqyavLHOWdT3DUoBJlOH+l6Zpb2OCwIV/Af2
	 lOUGj/TOo2QpMOyTe9SQVRvOBpvqfNDVFgr3UxPrZO5UIkW/rIBpyPqgqDikjt3jANwgI
	 h8U/1X77FjuUSx1VFwFe54L+i55gs49V7RewU7YaA/ZfGTaua78vU786dK7CZDMvViu3Y
	 nLNAHPaLhyVy0fLHL7OhydjnppaOXQslyfr3UtxXPOsGmAOwrdcJXSNONuKbmjDjeffbs
	 JUqvF9ogbcKSlvG18sb6LsKyka1qnjWlZEKG3dz6ibaCgAZ2Fr8aoYfWRNut0kdF10Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ymBbmC/KD4/P/ZmFeWTW4sxJEScaWd+GeRij5a0rTLY=;
	b=Ts/jE8zRsRGe4oVJftBLeHYNdk1mUSXdMxvVb8z7C73g3TPVOsUwHGq5WnCC5TjVoRls
	 7vuULHv5XCdIuxu4Rt09IID9wY3FUz5mInmDjUY53HNR7z588joJSZlfpDTK3KT0k/Hfq
	 NU7Sd+JIkYdhAOdIFXxdj+MZjSbj39taAkPLpZ1jm6VMdoF67DocjFK1r87oTXDVMxKgd
	 uDu/Xh1nLfiaNwwsLF9BTyM8mO1tq9+hdDnov/nCiu8VODmPj6txbqWHLLrVMhBAMOYac
	 5AYTW1a1ZAU9Dq1nQD+xTMCvrJbTw0Qj89ZNdQ5IoDyRxe+Ma6gpI25BFNdgZ0n0aEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyZVZJ1+;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5176F606A682
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5176F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyZVZJ1+
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso46920595e9.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630628; x=1799235428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymBbmC/KD4/P/ZmFeWTW4sxJEScaWd+GeRij5a0rTLY=;
        b=LyZVZJ1+viY/D0bB6g24UC8nfTAkf1EDtHYQK/OoI7sz6QmqRcngR6DQJdVVDyTpC1
         2GDpoC2wMNJWEuHFYvDneTK+LG48uhnyf1+6imbJkl7HHWdYot/H3Cgrq/yIZ7fdnXd0
         FswTQmJFEOPmaMqwFpDvqOgoZi2rtNdLFeig0WeOYTlaIZ5TOCG25YUFv6pLWJwSb+Z+
         s67nuDQ4ZQ4vtoo5/k4kP6zua8udMMy9iwQkMyteEatoiV9SC6Gxa5370whZjWRssYwX
         crydKQCYR2B9TbnBtXnMJ0ZOBX/aNlH2KjthdewtIMkJRF86T3jAlMWgh1gaP6/f25NQ
         S6Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630628; x=1799235428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ymBbmC/KD4/P/ZmFeWTW4sxJEScaWd+GeRij5a0rTLY=;
        b=xu6Ztbie4i4pRZP4wBU6nveDeFK92EpJkzX2xyKiMWVWMyE96r1/gItfJROrjTvH+J
         q6jtm94HdxHCB/QBmgS2InCrTywn5SkjmN/MyjhS5iSnTVV1SIThExJ1gb/793avWSwf
         jnfZPvWcNfhpZrO5Pb8O3NrOUxTEzOBHvyi1f9pYPIfpn2QC8MySxIDAO8UuFINTJpTW
         lL6XiXle79tJLn6hAeb6NY3L2sOT1+JpWDV8p1ARVXC6SC7VXi6R2/ad0zrDSVIUMgOK
         p2xG1a60uHI0YdDgtTARQmHAnH8M3fl0R93VbBRr29QsN7AEvlXlutTYynvwk5kAfvqz
         UA2w==
X-Forwarded-Encrypted: i=1; AL+hErEPdI0bIDelalmHDe88Jej3Uqux/zWWptnaK2W0IZhnSejpAoQfnJN+jmA9+JD7OzaT2f/o+mUdyXEQkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmFt+9g3C1uTyQ6abY2/ufJMxZ/KyDCgjLggwVosEDjGaDHHap
	tP1taVzjii/bGvYI6GdhDeV4lMhkUfFPdhSK15SxsMOUf28dsfTDgzjK
X-Gm-Gg: AZFdTZdSv9PvkJ4VL8OmFx5qOaHo4SKI9YEzjRuQT89oJdG+UaD/bv+Xnw9n1bBbS6K
	m7q93QJcsEowMFLn7uUC0N2dPtqqPelvfGFFw+ETp2VtqyoVZZFaRnS+qQkP+E1lVcxiTOS5cqN
	2RbIv28qGpraA1cUPAUimpErQ87FA2Kfg5un1M2FIqYnsOE4QPWTvjltZD8U8ywEEk0/gMRB570
	tNMFEvzovY/uqledskWeiX8znXQ+2kLdauNKKmmaGEi51Ki8h/j7hvjNG/rkuP+3uME1MjeU/sd
	LTwqbkyI7FxK/wqBB9hXy1MOX3HK7qSLRhpmWv1pDhIAWCfx0RTVhUJdj3RaTmJcb+0mEKe7IgK
	VCvSyqs6cRbuUiuYbIpscO52yRZVcY6pcO2xgEzwKDqLN+27w7FpFRnssKjV3NtcCcw8H6nrr15
	xofGgVpceCB7+1LpxwIMzs6XVxpRc3BoBGhFo9Rr+ZqpjjIUf7yjJZiW2x6C3mmvpVZGiJlli3B
	s3oVGy6F5CGb392GbebZBaMEvAUcjH57UWkdZk2WzdJLzWU6To7ev90KS80ea8Cj5rXxaHWmq/s
	zRAlfr3EnUR3vVTiQEowwHvgWhe8T9/a17aIGGz4pbFl/6KbVfIl3gp/qEn/t9tnUnQob5eyJ1U
	WqPB05/ydbkCIZ+kOnOTh2HmdPQyzhNc53fawobDfRUfu2edgBVA=
X-Received: by 2002:a05:600c:4e02:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bdcf8bfbb0mr439472955e9.16.1798630628487;
        Wed, 30 Dec 2026 03:37:08 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:07 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/5] media: rockchip: rkvenc: Add the repeated header control and constrained baseline
Date: Wed, 30 Dec 2026 12:37:01 +0100
Message-ID: <20261230113702.1817047-5-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
References: <cover.1794666330.git.daniel@makrotopia.org>
 <20261230113702.1817047-1-b2rancourt@gmail.com>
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

Applications written for other stateful encoders ask for the parameter
sets in front of each IDR picture with
V4L2_CID_MPEG_VIDEO_REPEAT_SEQ_HEADER, and use the constrained baseline
profile, which the stream writer already handles.

Accept both.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
index ab72dc0..f0a565a 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
@@ -124,7 +124,8 @@ static void rkvenc_apply_ctrls(struct rkvenc_ctx *ctx)
 	c->i_period = rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_H264_I_PERIOD);
 	c->header_mode = rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_HEADER_MODE);
 	c->prepend_spspps =
-		rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_PREPEND_SPSPPS_TO_IDR);
+		rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_PREPEND_SPSPPS_TO_IDR) ||
+		rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_REPEAT_SEQ_HEADER);
 
 	if (h264) {
 		c->profile = rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_H264_PROFILE);
@@ -617,11 +618,15 @@ static int rkvenc_init_ctrls(struct rkvenc_ctx *ctx)
 	v4l2_ctrl_new_std(hdl, &rkvenc_ctrl_ops,
 			  V4L2_CID_MPEG_VIDEO_PREPEND_SPSPPS_TO_IDR,
 			  0, 1, 1, 0);
+	v4l2_ctrl_new_std(hdl, &rkvenc_ctrl_ops,
+			  V4L2_CID_MPEG_VIDEO_REPEAT_SEQ_HEADER,
+			  0, 1, 1, 0);
 
 	v4l2_ctrl_new_std_menu(hdl, &rkvenc_ctrl_ops,
 			       V4L2_CID_MPEG_VIDEO_H264_PROFILE,
 			       V4L2_MPEG_VIDEO_H264_PROFILE_HIGH,
 			       ~((1 << V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE) |
+				 (1 << V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE) |
 				 (1 << V4L2_MPEG_VIDEO_H264_PROFILE_MAIN) |
 				 (1 << V4L2_MPEG_VIDEO_H264_PROFILE_HIGH)),
 			       V4L2_MPEG_VIDEO_H264_PROFILE_HIGH);
-- 
2.56.1

