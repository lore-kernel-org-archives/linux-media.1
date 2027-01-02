Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887689;
	b=Tdhvw1kfXiJbvqV0330tskMxMaZEB8jr5RPH5dj2G7A5j+M/2IOq7IDEaUlr/eH78MgL
	 g/HCPDxqX3KGvlNdHuUsxlwaSVQwqC/9qoqw0chvBIcdhtAVIm/hLLKr66vyWpcZO/GYR
	 X/sZsY1ewauowx8aUt0MUXR61ARgO1JGUSuJf9B/hMjEAapgYLWEm3giWK81k20cmmlx7
	 6PgEi8Sez9Xjf7zd+pm0f6gwtYQjZ5UVU9zYi8TeZOYTx1DXt3mHrEQ26h4lyMXrXJqIS
	 vTtMwOsqoRVvnscgaya5CL7EZpwM7PG2HcRRWHeazAnEYTAHOjQoRnm+CIaX8cmK7fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+q/he4Oz/Y7IDCN8rs/7/KmyKb2wTJXcOEcxXD7ngdM=;
	b=4pEnerb6U7YNa9lq2NZx0AQwWngGrBufRsbWKJpn4Kn6KRMrL4KmAL71wPwd+F+HlsKq
	 g/I88mBk63q9KpLgOjX9wabpkHlwVZa62ysDkeOzlAlpW6Elsbq8l2o6v7xCOqO77qPl8
	 0aLdLSc5riJqvL+zlR+UcDyXzSxHuXWFaJ0fzOL4g+uEuyGxqTOC6ra1AOwLcTsUd6Ygt
	 nD2c+3WxRqXsN4rGcpn0pomBz6gL6mfCqgADb4G8FLBZOdoXpVtsjf00/o/uUrZHG+ztr
	 CayvtheY8k78CAAfwaOEI133s9TQCUGrvICAnYyHkvjoJ/owp2c4YT+rcgT5ZuBEicg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M33d4Bim;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F167606A683
	for <linux-media@vger.kernel.org>; Sat,  2 Jan 2027 11:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F167606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M33d4Bim
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso17731582eec.0
        for <linux-media@vger.kernel.org>; Sat, 02 Jan 2027 03:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798887688; x=1799492488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+q/he4Oz/Y7IDCN8rs/7/KmyKb2wTJXcOEcxXD7ngdM=;
        b=M33d4BimthzZVMKhNkzAzFA+f+bRjqoiBZauOxkhRucIlrWoiE+JQ1p8LjVlLIhqPX
         5bdjYcExlCWvya5AknoSqjTT1UljpWrsvu1x+M3UBX42c2btluDFXF5CFXXu/706M5w/
         LKIKhA94lMulTCdvBGMhFMo5E8ZR3Qr5UowGWZ8RtNCOwdY4OuIUfIWb4yZsHU9CQ9io
         oUPIWJDJ0PhYeSzggKovKpPHBIBYwKy/xntHrK7TGFMkeVNMx2K12sG72eyacFCuxpBx
         3biZSD+NAq8y375qG4ir2X+6PoJJzsPCsKtL6FgVJ2/nrvFhgHsT3cz2kcW/WyiwPd30
         RH2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887688; x=1799492488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+q/he4Oz/Y7IDCN8rs/7/KmyKb2wTJXcOEcxXD7ngdM=;
        b=jfhu98qhuUcz7WEIzjKBq5YAx54vl94Z97ywc4+0ma8npyTdbLwyfz4tknUHTZ6f6E
         aRCbhvV+m/tDBI1ZUoxmsk5DGomKlZaa2M10aBJgvbX/1FG+WmNL9Mbk+unBo9db9eRU
         CjXf/vbS8FF/nI98T9UoV2e1j5IxH51DzQDtR9IuhaqeBVtsH5RpbEyVK52O8hicvPry
         moazXGvv0uBeHvyQgLoDGTVexAJGdMKpSvXkpad44Is7a4oOgo0G2JfP6enJWHDFo+bl
         +s9MjXwlFY3LhdjsvgKwA3cFDU2F3xEhYHYTDE/bQANnfn9KOKuxXBqlMGYJDIcBKQWe
         Brmw==
X-Forwarded-Encrypted: i=1; AL+hErGepGZan23OzRNKZ9FXdndADzx+CsBGAwjMAmgr/W0g7gLqYNqqTzux42yQ4thQD17BEHyB9LDWTHiUOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGWSkzssqXY4vX/nt2rys1yd+ISrNUCLc8RGb5pzJKVIqoNTf4
	viHbjJo25up4AOCR5IIyf1OvJZ2fTgnKOR062RO5xwhVafdT1ENgtGM4
X-Gm-Gg: AZFdTZc3gK2ypQf/uQ9kGlAsfTzEbwXHaUB8IHsTZNQnPq0tB0AewEy+P2c5ZJw6x8C
	sGTe33U7l1AXEG2zHbzoQNAPUtnCxYRNOwXeybdJ0TSWcKg2edmzQOVMOPEtwybStICQUJTqxYc
	Oc+erdBF3MTk5rX7fduo1gw3HhCk4yRdAR2DsqT6bm8X0/qUdKSxv/K1FIPgbduqxzYXGwpt/h/
	eTg8ZTScpz4nX07TOVufbajwrtgVwqWIg8I8PIPVlDXEXAIIJ87aTjqUmYKt/Ti8pS28yXb8JBb
	c0YwR3qKnoJkzWezWVfYfL6yjdJl81vgPekhLWu43vsSLGCgPANgFPt2do3Yfnk+CsvayxqN7vA
	u7XOKsJ1iZ/NLdlP5Xslj+6iR8+MIkJ8LSb5S5iFT2AlRDMCR3NStDXanhqIYDo3apPKgOjtQdq
	XrXOcI2gDiLVvyI5hnwcfNOEXTLRDka+2yGLMegSdAJOobQDDpPLHDOzD9JQb6oqVQ0BD+AYvYS
	Rq6cqGwPNkEa5nxvw/mqCVWXNENhaNOaPDfitCdIVw6SR5OWlNowBclImu5/exrtVl3WSH44siw
	igxJVa56sV3wFLGiU0mx4ZToP64ZtVkGt6JibQcAUUxoA8dh4oBQ5IevybeOTdCwQ2oODtGXP7m
	dE/H7SSiei3sK0p5z
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr56584604eec.3.1798887688189;
        Sat, 02 Jan 2027 03:01:28 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm104554947eec.28.2027.01.02.03.01.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:01:27 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	=?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	Michael Tretter <m.tretter@pengutronix.de>,
	Artem Butusov <art.sormy@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rga: Fix swapped horizontal and vertical flip
Date: Sat,  2 Jan 2027 16:31:20 +0530
Message-ID: <20270102110112.158730729c893bbb@lapis-mainline>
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

V4L2_CID_HFLIP turns the picture upside down and V4L2_CID_VFLIP mirrors
it left to right.

Mirror mode X exchanges left and right, mode Y top and bottom. The table
of start corners in rga_lookup_draw_pos() agrees with that: for mode X it
starts at the right top, for mode Y at the left bottom. But the driver
sets mode X for the vertical flip and mode Y for the horizontal one.

Exchange the two. Users who swapped the controls to work around this have
to swap them back.

Fixes: f7e7b48e6d79 ("[media] rockchip/rga: v4l2 m2m support")
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
Tested on a PamirAI Lapis One (RK3576) with next-20261229 and two patches
that add the RK3576 to this driver, which I have not sent yet. A random
640x360 picture in RGB24 and NV12: without this patch each flip gives the
exact result of the other one, with it both are right.

I have no board with a chip that the driver supports today. A test on an
RK3288, RK3399, RK356x or RK3588 would be welcome:

  f=width=640,height=360,pixelformat=RGB3
  v4l2-ctl -d /dev/videoN --set-fmt-video-out $f --set-fmt-video $f \
    --set-ctrl horizontal_flip=1 --stream-mmap --stream-out-mmap \
    --stream-from in.rgb --stream-to out.rgb --stream-count 1

Artem Butusov found the same on an RK3528 and has the identical change in
his tree, a few days before mine. Artem, if you want to send yours, I am
happy to drop this one:
https://github.com/sormy/tvbian/blob/HEAD/patches/linux/tvbian/rockchip/media-rga-mirror-axes.patch

Based on media-committers next.

 drivers/media/platform/rockchip/rga/rga-hw.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/rockchip/rga/rga-hw.c b/drivers/media/platform/rockchip/rga/rga-hw.c
index 2e7ec8b7c20f..e6f6bd61dc4f 100644
--- a/drivers/media/platform/rockchip/rga/rga-hw.c
+++ b/drivers/media/platform/rockchip/rga/rga-hw.c
@@ -221,10 +221,10 @@ static void rga_cmd_set_trans_info(struct rga_ctx *ctx)
 		}
 	}
 
-	if (ctx->vflip)
+	if (ctx->hflip)
 		src_info.data.mir_mode |= RGA_SRC_MIRR_MODE_X;
 
-	if (ctx->hflip)
+	if (ctx->vflip)
 		src_info.data.mir_mode |= RGA_SRC_MIRR_MODE_Y;
 
 	switch (ctx->rotate) {
@@ -353,9 +353,9 @@ static void rga_cmd_set_dst_info(struct rga_ctx *ctx,
 	dst_x = ctx->out.crop.left;
 	dst_y = ctx->out.crop.top;
 
-	if (ctx->vflip)
-		mir_mode |= RGA_SRC_MIRR_MODE_X;
 	if (ctx->hflip)
+		mir_mode |= RGA_SRC_MIRR_MODE_X;
+	if (ctx->vflip)
 		mir_mode |= RGA_SRC_MIRR_MODE_Y;
 
 	switch (ctx->rotate) {
-- 
2.98.0

