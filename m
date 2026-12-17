Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502745;
	b=EK7HkIKMcrGlSGJQ/D2gEkoA6HQjRGf/kUqW1o6TpvUGmJc22cxwemOC8EV/890x0oae
	 0dVNkYQO9RMACPA61bxpU0W5v0xSUF3czqkq9QuR8eVJLfW1m6nfMx/Z6mvUaTShMffbS
	 Vhnq/J3LJt1Oyfa8luzBwjzjKmJml00nQDUXFYlPYuqXSGq8gpubDyLBQgxPwTKdyPW7+
	 N0iSug5iz5thFcfu1aJbzYMqAcUDo7tf1caiqZzggTF3/vDQamLyGUBsan5PXsSNXth4R
	 CliX3q2jXR9HtjyN9RZoJgZtjs/WCZL4yLCrlvEEpDCggZ/oVNnKDJYzMBE4RsxHzyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XNXzpXppX7J/aLIxZsYvBsasRqKORDnidtSXARhlLXI=;
	b=WRsiKP4D+/g4K9GcXRZv7MByfAWYC/fk5duD4NGw80l8C7JGO3dbFxevciu7BbH2e8qL
	 XkY1zpjrf3Pjmhf0kw7gceSHoNA9JL/qINJEsCtatRSIQrKYvGnyGzwh24VEiv6PmX5lD
	 G7kDR6Zs7yWrbA2pirUzgdS9tDhkufiZxSlvpj0k2+6FlHjeNzy5kZYXFsrFOrWa8Frzj
	 AWOBsoU5xGrgzp2TGqrwHflWK9U/YoiKwo3/DmNOE6uluMAO4tW6IS4/SGJVqTykoqu8i
	 1UtP/sMsRZiRVWuSVlaFQA2pDvtYvlKzh6e2qZyhXm/g9G67LI2A187BdmqssuQZKVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=nD6L1Qsw;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9531606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9531606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=nD6L1Qsw
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e07f81c279so484535b3a.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 02:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797502744; x=1798107544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XNXzpXppX7J/aLIxZsYvBsasRqKORDnidtSXARhlLXI=;
        b=nD6L1Qsw/p6wVkMs8bt9RzZbllYpRoM5RgQPjqv9Qu5Qv9Uk7oFocAVWjH1JjmAzbj
         2yDc6v31dCcm1tgY/YfyhWbmVV6uioBYRn2VHy4citSFwAovJjWvi48IN1VmgavGHK7l
         iLUk1AQO+lt/4/zoKusMeCsYLrDTLzEenggtpOb6EQEIX4UDtA9oX0bGZlJCUw4bHu0l
         e3/Og0l/gO3wxIe5XxL7ne2Xi7D8bInY5FNe0bPmgUkROG5BSkOQjo+/RtqOCyDuUZvd
         x88Jsm9GFgrAPfqHti/p1n0tJCZijykUM/lgLaZMNhMZ+gTKn6QrNqpbo0JyNmnAR3fK
         YiXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502744; x=1798107544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XNXzpXppX7J/aLIxZsYvBsasRqKORDnidtSXARhlLXI=;
        b=oDBKWtyU1DSzQgp3JDt1/xc1UGZdKbAnlLisXZgEhJE1xDUku0X3YeX69QlWneIfA9
         gkLNXNRFxSPwu0FW7caoflwyK8nkr3osyl7vJukxggKHRzsFH5gvcqkBWWK9Q77kQ9WF
         GRnNqlqW7ulDFtnjXfQlV80jqa3bDn3OHwf2ZxERcKEJqofDZL2CLtubyRtG6xuOXrcE
         0CAKxP8NNtktTmpWvxw+shOmylYmvHjgXm7GUkYhQ3yVki/aZheOAxiSWlN2KsGj3sYA
         TcU2H36J3eyUhzf4L4SsoOF7C8n0FAnm30LEwSRYgUl3c0O31dM2hjWPH8bwMOjHLX1N
         yuwQ==
X-Forwarded-Encrypted: i=1; AL+hErEeJKZNG2qscCGhQIBOkZpEmB8Tl14l8qtPmcqlied5rHNKm+gry5LmdfvpI/lHwZjIoElXT/gcQaxX7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVX1pQACm+J38m/y4XX6r/gpAD4vhSL1QhEr5QmsP9izuSUxvc
	7PuA9AmhdWcQpQmobrS04gmsUIeZCSQ3I095T8NVptk/YdJk6X9fv8ZO5xnHmRRG+EFW4UMtT7e
	36bqC
X-Gm-Gg: AZFdTZeor9On+cbAtfOV4/t9xJswCgrxKXXfAI/OwGodOJvoIZ9bLhYkyDI5BiHvYgK
	BmAiWGRFP9wBdJfVTzLp8m887PHR4jAb80zuzSY81yFPvTduHggx+0Hl6ok3hhkp/rMSZkqlTjx
	EDUK+JSX+/HVOcILYtlbSWKe9poE4qRNPGgAU3LWRlUw3PPckyEB62mZtyp8DA+XqWYW9HmZFLw
	WiJpw1fMY3zYRrqjeBYt+HnrMNtdq1fBfIZxfBBHvdde2Ohj0N8NpUwnFPzD7CXmfOeZpv5YZpS
	4McHK7a7/Cn3Zyy02Yeco1f6DbAM/nR/u6OZ4eAiYdfNlTb359OeVSeQ99cZzeASiAd7cS++RUa
	Z8LMU+6yKBLwcpZNHJduKdnuR4UUxTFQA8BL3ZitfdAamML7Usvj4hGBlzg+p8/1WRRhklzshQb
	iXjEqg4pWckGw8Scj7El6fndJaYSCe6PycaXVw1tGJTiNJtW/3dWZmaGqdjTHmvS0XfQJaRhgr0
	UsejKnklgmNxWgFW6hZVaF9f/QIKA7Nix1fTQXStxGZokYCV0GvGf+FlW93LUNnSGRAcd7KzCyE
	2JIrEMSEIreyO6EGdA86A3/Ce3P8+6ziH7sBQ12Xotxn4AfChJeGE4sp4A4yb00tUp5dFKu5aGi
	BhnWG
X-Received: by 2002:a17:90b:1c81:b0:3b5:9a2:c8ab with SMTP id 98e67ed59e1d1-3b97002e4a9mr1119134a91.67.1797502744019;
        Thu, 17 Dec 2026 02:19:04 -0800 (PST)
Received: from fedora.taild9c4b8.ts.net ([2001:df0:e1c0:3414::dde])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm2740347a91.3.2026.12.17.02.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:19:03 -0800 (PST)
From: Advait Dhamorikar <advaitd@mechasystems.com>
To: Xavier Roumegue <xavier.roumegue@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Advait Dhamorikar <advaitd@mechasystems.com>
Subject: [PATCH] media: dw100: require 16-pixel width alignment for semiplanar formats
Date: Thu, 17 Dec 2026 15:48:44 +0530
Message-ID: <20261217101844.113854-1-advaitd@mechasystems.com>
X-Mailer: git-send-email 2.56.1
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

The DW100 fails to process semiplanar input frames whose width is not a
multiple of 16 pixels. With a 1640x1232 NV12 or NV16 input, as produced
by the ISP for the 2x2 binned mode of an IMX219 sensor, every job aborts
with an INT_ERR_X error interrupt. The same 1640x1232 input in YUYV
format is processed correctly.

Report a 16-pixel width step for semiplanar formats, both in
VIDIOC_ENUM_FRAMESIZES and when adjusting the format in try_fmt, and
keep the 8-pixel step for packed formats.

Fixes: cb6d000fcaa6 ("media: dw100: Add i.MX8MP dw100 dewarper driver")
Signed-off-by: Advait Dhamorikar <advaitd@mechasystems.com>
---

Tested on i.MX8MP Mecha Comet, rkisp1 -> dw100 path with an IMX219 sensor
in its 1640x1232 binned mode, using libcamera. Without this patch, every
frame triggers "dw100 32e30000.dwe: Interrupt error: 0x4" and the output
is empty. With it, libcamera configures a 1632x1232 input and frames are
processed without errors.

 drivers/media/platform/nxp/dw100/dw100.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nxp/dw100/dw100.c b/drivers/media/platform/nxp/dw100/dw100.c
index 7787fdcdc67c..e5bb6777452b 100644
--- a/drivers/media/platform/nxp/dw100/dw100.c
+++ b/drivers/media/platform/nxp/dw100/dw100.c
@@ -37,6 +37,7 @@
 #define DW100_MAX_H		3072u
 #define DW100_ALIGN_W		3
 #define DW100_ALIGN_H		3
+#define DW100_ALIGN_W_SP	4
 
 #define DW100_BLOCK_SIZE	16
 
@@ -755,6 +756,14 @@ static int dw100_enum_framesizes(struct file *file, void *priv,
 	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
 	fsize->stepwise = dw100_frmsize_stepwise;
 
+	/*
+	 * The DW100 requires each input line to start on a 16-byte boundary.
+	 * Semi-planar formats have a line stride equal to the width, which
+	 * has to be a multiple of 16.
+	 */
+	if (fmt->reg_format != DW100_DEWARP_CTRL_FORMAT_YUV422_PACKED)
+		fsize->stepwise.step_width = 1UL << DW100_ALIGN_W_SP;
+
 	return 0;
 }
 
@@ -773,6 +782,7 @@ static int dw100_g_fmt_vid(struct file *file, void *priv, struct v4l2_format *f)
 static int dw100_try_fmt(struct file *file, struct v4l2_format *f)
 {
 	struct dw100_ctx *ctx = dw100_file2ctx(file);
+	struct v4l2_frmsize_stepwise stepwise = dw100_frmsize_stepwise;
 	struct v4l2_pix_format_mplane *pix = &f->fmt.pix_mp;
 	const struct dw100_fmt *fmt;
 
@@ -782,8 +792,11 @@ static int dw100_try_fmt(struct file *file, struct v4l2_format *f)
 		pix->pixelformat = fmt->fourcc;
 	}
 
-	v4l2_apply_frmsize_constraints(&pix->width, &pix->height,
-				       &dw100_frmsize_stepwise);
+	/* Semi-planar formats require a 16-pixel width alignment. */
+	if (fmt->reg_format != DW100_DEWARP_CTRL_FORMAT_YUV422_PACKED)
+		stepwise.step_width = 1UL << DW100_ALIGN_W_SP;
+
+	v4l2_apply_frmsize_constraints(&pix->width, &pix->height, &stepwise);
 
 	v4l2_fill_pixfmt_mp(pix, fmt->fourcc, pix->width, pix->height);
 
-- 
2.56.1

