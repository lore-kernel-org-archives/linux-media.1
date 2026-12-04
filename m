Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381500;
	b=q9l7BLnmRzU6Wh4IOUm0YoOzTh8OCodbynb+CyVhEvxd7ayXf0m09LhYN4WfdjtRGv8f
	 C5Oxc3a098BD0EYDg+0UrsrXQWQ/dHfb/nlUav8Fd/HfwoOA88RUGg/sEebYXa6uScns9
	 7VfmfI13OEIFR3dm5B0tAg7cHP6KbQIK/se8GFZCZ/tqgmCNjFibZ2UIaLvH3YmEr7gWD
	 9POSpv+vNoSKmyi1dXiqaHLDQcToxHZ3/jrrD4DXpCguHwhvuGwEDeQwAZz0SJBQfDQgQ
	 Lahshqvz8CXbWuS79/3GP4YWSptM5O4C45xnMZUA6ulL9v21BV23NsTj2oMh3wvNmtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RpfLOWvwn4Sw81+kUb+I/pmHrcilS6w6yVVATPuvlIc=;
	b=HNHDGaPrpb4u7j0sElOL8Ju91fpa6P0ZY5IlSm2oVw1xVMp8DQor+5u5ERrvvqjzMXfF
	 a3S7vkjvbLVJkWGL7OeE2yXn/IT0yaiZdPmFauTH+XiSVE9n46MPIRp8UqMpyIWBteJx2
	 aJQhXGNq2BX9tPa7irdEEqbztYHiIK+vX5d7UrHkXpXtO6JF/HvHhVm2GnO3BX+x1uTz0
	 MX6NhawshKtNZY9O8NChONfbNP0ib7DnZyQpavnyato/vDvekKQVJIx5EDvN/yZgKDrzU
	 mlykX6TF2AIYA2creaGcSoZpL+GGFzmQOWjRsKhi1/Z1Rg05d2M/JvNbI2xWPL1Jp/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvaA49kL;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF83606A68B
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 10:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF83606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvaA49kL
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so5165135e9.2
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 02:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381499; x=1796986299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RpfLOWvwn4Sw81+kUb+I/pmHrcilS6w6yVVATPuvlIc=;
        b=LvaA49kLDRoBUv+bVLcUsRFVOX5a4Y18HBk4TkPSwZYoWlSB9b+jUQGguolS2hfNu+
         MmmyQP30LBL7wSBoiPnBJ6uBikrwsZSoV9be40E5c884tLxRtijT1aDxZK3TIbK9IiFp
         +dUOU70ULbRAvnVGKRF5++DjJVe1ODe4PPrL5oTcDzx9vHk9CPo4QfIyNlj6eGkd5cFN
         vjJcbHbkyuJan3upfgfmxpEyEqrUW+kCZov5SBaqAxqJUn54BpaxeTUUvzCLMeGfCO/7
         kpgedFBPBjFeQRgp0Tvuuhvn7njxHlbGObWy0jM8lygJqZwQnz6xsFQ7/gGtTkWUuXnf
         abcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381499; x=1796986299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RpfLOWvwn4Sw81+kUb+I/pmHrcilS6w6yVVATPuvlIc=;
        b=H9M6iQOKCuS8kw4bmZZwSuUURZElO8DrieS6InX/VwBH8NO6DxbdxWQcacH07HXAc4
         6DgtDDQFq2sdes1R6Sxd1xgyhw/oj96r7GfXLeq/ocUi/kYWwEoizdbau3buwsRkpkzk
         s5yTg4u1EjW2vV1LrFdeefS82KVKQYC2REGRA41fZGShD+wMeH/BYXOwQlNRwlOwDfn8
         zRib3dlojqqg5oUdxXe68RCw8rVI9cq7CDIDegYK0BzJ2FJU/+ibRjDhIs1UKAOlS9KW
         5NFh1eIAXuMd89gLsMT9Y8djDMljjLNqFTwFBW9jEkHjoJG9raZPAviYSQUdFp7k6uYu
         fY4w==
X-Gm-Message-State: APuU4Z+g7sGxhdJ7kfNJxTxxN9/oGSsrFQeTlcZ8alFv8c5s8HM/FpVl
	BxfWvobCiGZxgdvtaDB/ov38w+Ocs81rgDI4byy0yVjv06+KB2bP9YDf
X-Gm-Gg: AZFdTZcSeTX4nfM0WqJVxSk4eSCZrkjvaGrNe25WYrAY6XiCT5o8Y72PAmh5gF/EGgx
	o+oT/Br4Is69IzU0/tHeyGnaPH7ua3A7Y272JkoGvopGAe2gCIWV86BmVsG9rxm900JV4tk8xM6
	0yQ8A4/JokNAPlzw9qfJfhHKNV3bdjFXxemK0AZhOdoxq/9KRB31AuiAsAA9oEA5bxO2wq8KOU9
	oyW2RQ+1sOMkF9tUMmf8xaGAypwrqmCfLrqU4UG2HUzjBWhLhRShq8XUCbyf72mI8YN1da6H8kd
	0QbkqBrSyDyvAr5ertY2BltO7/1CmsR/8Mr/zDHHKAmp7fMKkFm8hOUT96Kmv56Ox0c3ndz84OE
	ATS8pql0xsKyAP6uzbusYXP/wRYhPXw/YlyR2L66E9FuUDdVazL7xtuINSihsiE1GFde4WIWnPm
	BTQLz4aovtQwPaePeUCUfF2F0OXT9V1W93IOj8AcgVNrcvubB4xGbWY3oPKhfvc6+o+w0fhKyyf
	m/Y4KbsyTg/OFKdmyeDuIMebaeGXI/KNEc3LRYeqay/2HvcVByKjk1wsprU7zQJiEBC6Sifr8sf
	BJrexl5eR+n72HYx/7mo5+ypzBCmSs5eSXTETs//oVhasI+pTX5aH+UxyyqEh2sTl2ziZYWbwjZ
	Aos0Z+ccsfpsbD8rccWFZ4YSzyGqus2Ek
X-Received: by 2002:a05:600c:3b04:b0:4bb:d968:7cd6 with SMTP id 5b1f17b1804b1-4bbeb8bc0cfmr30118055e9.8.1796381498808;
        Fri, 04 Dec 2026 02:51:38 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm47632935e9.2.2026.12.04.02.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:38 -0800 (PST)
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
Subject: [PATCH v1 RESEND 2/3] media: sun6i-csi: capture: Add enum_framesizes support
Date: Fri,  4 Dec 2026 14:21:13 +0330
Message-Id: <20261204105114.23758-3-arash.golgol@gmail.com>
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

Implement VIDIOC_ENUM_FRAMESIZES as a stepwise range from the minimum
and maximum sizes supported by the hardware. The step follows the
alignment enforced by try_fmt: 16 for NV12_16L16 and 2 otherwise.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Arash Golgol <arash.golgol@gmail.com>
---
 .../sunxi/sun6i-csi/sun6i_csi_capture.c       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
index f55edfd0b174..3adb10b62857 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
@@ -746,6 +746,30 @@ static int sun6i_csi_capture_enum_fmt(struct file *file, void *priv,
 	return 0;
 }
 
+static int sun6i_csi_capture_enum_framesizes(struct file *file, void *priv,
+					     struct v4l2_frmsizeenum *fsize)
+{
+	unsigned int step;
+
+	if (fsize->index != 0)
+		return -EINVAL;
+
+	if (!sun6i_csi_capture_format_find(fsize->pixel_format))
+		return -EINVAL;
+
+	step = 1U << sun6i_csi_capture_format_align(fsize->pixel_format);
+
+	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	fsize->stepwise.min_width  = SUN6I_CSI_CAPTURE_WIDTH_MIN;
+	fsize->stepwise.max_width  = SUN6I_CSI_CAPTURE_WIDTH_MAX;
+	fsize->stepwise.step_width = step;
+	fsize->stepwise.min_height = SUN6I_CSI_CAPTURE_HEIGHT_MIN;
+	fsize->stepwise.max_height = SUN6I_CSI_CAPTURE_HEIGHT_MAX;
+	fsize->stepwise.step_height = step;
+
+	return 0;
+}
+
 static int sun6i_csi_capture_g_fmt(struct file *file, void *priv,
 				   struct v4l2_format *format)
 {
@@ -813,6 +837,7 @@ static const struct v4l2_ioctl_ops sun6i_csi_capture_ioctl_ops = {
 	.vidioc_querycap		= sun6i_csi_capture_querycap,
 
 	.vidioc_enum_fmt_vid_cap	= sun6i_csi_capture_enum_fmt,
+	.vidioc_enum_framesizes		= sun6i_csi_capture_enum_framesizes,
 	.vidioc_g_fmt_vid_cap		= sun6i_csi_capture_g_fmt,
 	.vidioc_s_fmt_vid_cap		= sun6i_csi_capture_s_fmt,
 	.vidioc_try_fmt_vid_cap		= sun6i_csi_capture_try_fmt,
-- 
2.34.1

