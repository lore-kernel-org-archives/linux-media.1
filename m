Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381497;
	b=398Q9Ltj5UW8LAILJhDU+AADLDm3EGCxGlaUMzL5XZ+81XmTz1HWLlWjuH6/vcOxZwjP
	 V7z1RHFgMOLsY/0zgRzCqxOMEJ8sK6dhzu6ynAJxElPkgWDyoIVDmAuxpjqEsQtE4DC8O
	 w+djGfGlxD3VgqfS2kFl+5UOYbwomIZqM5K9bDuXxcZxptYG4e4NZsUqscqu8OkF5WXPW
	 OkeqNj3RCXQuv2HShjs8NHborVtM725J/IrI2QBT2PoOGQcuFa48jg6mA2buBbp/YPz3a
	 NRcCMY2NfVnolKuEcNmI7BzisBgtRJWkKHsUlaMCVKrB7QB5ypFYKQ/EYxkosMjteWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HE4aOaMM6rfgfLxamiGTUaP3vk+wjNz3+/pqgNF8zrA=;
	b=phdz8C2MGduwuQz9A90zpaHpamf3ncn2if8td08VwonTCZywXNhaowkKgK0PdD+XTKnL
	 /dtz94jfk4pzCdi74/cg64rCrCdjW6Td/CnJLkRNV9ewFQaVgWssGZRpuLJdr5cuEKOs+
	 10Jl4kMIfYXxZpeVmRdgA+BFXecrTidov5PAabv4yY/io83ofd+GCc0PGyTlAg9iiRmDu
	 f+CsfqpMXmmqp9QJxbYzAoZBHvKmqkCzbYWytgmJuH7/HRP8/qkcg/UVZK6bhENM+TMJg
	 GX1v3zVfIwYajqoN3TQTqQqQAVZGNxyRdYbW7d+55QvE6SwwaENYk7m/eiAEpykVPKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWp8KRLU;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A96606A68C
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 10:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A96606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWp8KRLU
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so652765f8f.3
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 02:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381494; x=1796986294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HE4aOaMM6rfgfLxamiGTUaP3vk+wjNz3+/pqgNF8zrA=;
        b=HWp8KRLUluNE2GoAL86Dcq1Ap6kULT16lHUFhreyjy23Y7TYgPlkVZ8I5or0jWDEV8
         VWpHkpBj0PgXlYDD1ofBpsVTni2FTezcCwTLa3yPlQzxLSvH3A4wGfbr/uQs+gnkPQYf
         H6xES/+onak9kY1fweA9zITxKDu7JQ1hXOiw7QSt3r58fwxSheWtmfVMYXeVxkLQOimV
         hQQMPHk+XeeqvUdz1bThLUa9w3XE0MW2Uiw6OGb52YKDsU0U4pitgIdfObp0sFYvXmbK
         Ds6s54l5KnPb0YhfIGDUP2urIWIB7Y81PvS0ZFlfY6r/Wf/uWlWk6Iy1U8aLTmva+U7/
         2FNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381494; x=1796986294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HE4aOaMM6rfgfLxamiGTUaP3vk+wjNz3+/pqgNF8zrA=;
        b=Sxfv/McbHq3hWz5Lr90/7gga+cRjQFVp54ZmYDVqgrJMEpqIAULLyTO2u7KisX6+yZ
         Fr+Yn6Om9pCfZyQ86tJqEFTsveA3aQhabvMe5J0LpfX/EZNAuSzz/qah5gawXwokYP1+
         aX9cqUM8nhKlxJY2HX06UqVhRJe/zPKDI4O21ybglJbuW6eoxkId7g07/tbiMzfbKHW3
         hjSo+ho/+EGxN4cz4LY4w8UKtB31mJGTIr0IFZdF1/wFqdwqqrVGwMyO/XjOu0Kg/pmJ
         VEDkBFl9+2CgvdcqnBRVRmBogXAZU17w6nOHwsf6iNIgzGZf8SzhdS8uyM2I6DVrMQ53
         qRVQ==
X-Gm-Message-State: APuU4Z/w+mBF3zaCVk8kLu68fP9cCZcC87b6rUKWyGm0M2JC1m4jn0X5
	eWqK4bevWCJMs+ikVDt93LKz3UcnksGFZdNRhiX2JlQOTu+O1xsAHF8X
X-Gm-Gg: AZFdTZdtviYMHdJ+TP9qqg+kr+EWkQPBWs3YFeOQH+NBo6vW/y6dN578DkEBsnSC4PS
	qbKlG5/Bq9r/B2TUGjecZO/TBrt3ZlvMwFcJmXXPydw8afQsstXDeKvyKJnwn5xtGUcduVds9+G
	VOSvPMu8bYcAwqvSkN0GDTbRtWcpkPBDhyhUQ8kfUe4SsD7l+5mKX7w/ukFckOFQIQAznWlW176
	Y7TR6kIT9y7pxCW9Np0KthvSJZR73SmQFqyhe6/L1Lqt1r+p2iKV7BC/yiLV2+bFLURZOcV+Bki
	U11l4gmEuASLMxIzS6uzP9wWW8ND9MtFoFX7CDCRkr1lvsAsVT9YyE2+6kzJK5O5AB1IlIkkdaZ
	nuqv+UOefAklnAjf4qH65l+suwFCNng0FPHNWml5RLCfk/bBPcU+zuy07tygU0u+JwVPIKS42SM
	8H/28CmRcJzrHEs6DIBeUlseKJAk6sdAGXeiShIDLHVrQciA8WtEmQXooTnM6THv4+MwypWsz0c
	whCjJDATIID+mT0r5DdJubzjaZcaZ5awLWRzanMoFxb4sWQ/Kx8+WjyeJIACLEXu4nNAFoZwtnu
	eY0nV3g67b5sN6qOjWk4gA9ZRFkBFUIlLbfwNIRgOovn2XLFvZNc9cyad9n6cHWGPJythkiTooq
	I7ASvvu+TfySXMYMvwk0yleNzc92ZUHQt
X-Received: by 2002:a5d:6f13:0:b0:4be:385b:afde with SMTP id ffacd0b85a97d-4d1ebe8a7bfmr2864880f8f.46.1796381494161;
        Fri, 04 Dec 2026 02:51:34 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm4886344f8f.37.2026.12.04.02.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:33 -0800 (PST)
From: Arash Golgol <arash.golgol@gmail.com>
To: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: yong.deng@magewell.com,
	paulk@sys-base.io,
	mchehab@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Arash Golgol <arash.golgol@gmail.com>
Subject: [PATCH v1 RESEND 1/3] media: sun6i-csi: capture: Align size to 16 for NV12_16L16
Date: Fri,  4 Dec 2026 14:21:12 +0330
Message-Id: <20261204105114.23758-2-arash.golgol@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204105114.23758-1-arash.golgol@gmail.com>
References: <20261204105114.23758-1-arash.golgol@gmail.com>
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

The NV12_16L16 format is made of 16x16 tiles, so both the width and
the height must be a multiple of 16. The format preparation always
aligned dimensions to 2 pixels, whatever the pixel format, which
allowed sizes covering partial tiles.

Select the alignment from the pixel format, and do so after the
pixel format fallback so that the final format is the one used.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Arash Golgol <arash.golgol@gmail.com>
---
 .../sunxi/sun6i-csi/sun6i_csi_capture.c       | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
index d90abba21309..f55edfd0b174 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
@@ -41,6 +41,12 @@ void sun6i_csi_capture_format(struct sun6i_csi_device *csi_dev,
 		*field = csi_dev->capture.format.fmt.pix.field;
 }
 
+static unsigned int sun6i_csi_capture_format_align(u32 pixelformat)
+{
+	/* Returns log2 of the required alignment. */
+	return pixelformat == V4L2_PIX_FMT_NV12_16L16 ? 4 : 1;
+}
+
 /* Format */
 
 static const struct sun6i_csi_capture_format sun6i_csi_capture_formats[] = {
@@ -665,17 +671,19 @@ static void sun6i_csi_capture_format_prepare(struct v4l2_format *format)
 {
 	struct v4l2_pix_format *pix_format = &format->fmt.pix;
 	const struct v4l2_format_info *info;
-	unsigned int width, height;
-
-	v4l_bound_align_image(&pix_format->width, SUN6I_CSI_CAPTURE_WIDTH_MIN,
-			      SUN6I_CSI_CAPTURE_WIDTH_MAX, 1,
-			      &pix_format->height, SUN6I_CSI_CAPTURE_HEIGHT_MIN,
-			      SUN6I_CSI_CAPTURE_HEIGHT_MAX, 1, 0);
+	unsigned int width, height, align;
 
 	if (!sun6i_csi_capture_format_find(pix_format->pixelformat))
 		pix_format->pixelformat =
 			sun6i_csi_capture_formats[0].pixelformat;
 
+	align = sun6i_csi_capture_format_align(pix_format->pixelformat);
+
+	v4l_bound_align_image(&pix_format->width, SUN6I_CSI_CAPTURE_WIDTH_MIN,
+			      SUN6I_CSI_CAPTURE_WIDTH_MAX, align,
+			      &pix_format->height, SUN6I_CSI_CAPTURE_HEIGHT_MIN,
+			      SUN6I_CSI_CAPTURE_HEIGHT_MAX, align, 0);
+
 	width = pix_format->width;
 	height = pix_format->height;
 
-- 
2.34.1

