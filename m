Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756840;
	b=3I0ZEWSNiO+DF5rUdLPEm9xLvgxtwoHp4WVw6Gqdkv1frkmfbYnMsAsillV+OjlInsLv
	 78LYlvrZ9DtkTd5tM+DT7V2tgGsLaAd7dPUDKV3cpOlHZEYSi5922WVXPKpE7LM4fMgq4
	 p7IzxYCfYWyhMnPBfA3ZJFN+RfOJw1HuBaWL1COo/7lp1umZNJLhQu3as42hsM0UxDNou
	 b2mAuW8YcWYMNGgf6BJDMZz7qngoORrp3NmArsFeX3mc/ybZ2eWq1005Ay7qXYkmGylYf
	 ZAWmQOzsTUDcvvz5F6EwlB0E9SMVu9JZPrwCEbNK5VQs/VMZa2poRO8ocLdZHyL9r3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
	b=sFDh62xGIaMb8K1lH75yziWJcrrJ6chbVf3PKbX+YKBbEqTpRZ7k+RpFD+JBGiKc7lmV
	 AGOu5rnJueZGLm18pAuC2wbs8YOpnve/LH0PYBPoczZFKusW3nTA58ZYBX6qxyJZRtypP
	 hOee/BsI6v7Ay0pZHHyqXVCpyVO+aYwrhrKUqtxSrb8CNehpHsNQnVFvKDbvdCrthfnyF
	 S0OFpH1W1nOO+r13OnIuDeJi9AhKmHAbYgVQoaktm6EU2Sr8tjM9NI78dRi8OlTXvDME7
	 VWCRNHoGv26xEjSiVwTILb+3uON2Y1QnQ2nYtLd63PgpOB+u3BAojW+32uKsz3G+4aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLRfewrA;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE10606A6A6
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE10606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLRfewrA
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so209081a12.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756838; x=1797361638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
        b=LLRfewrAy5ha9m7Ql3O9/Lc92+/SWHvCWTJVNxY0BN0wUI9nmbMTMTnbnDKbsAkSbH
         rNYK2ygMnjoUofjpMRRlu2qFLTkvmy8uak5ISRVbug16CE/fjTumeXsTEJjw+QR0r4on
         tCfgmuzBK4VwOOHVj9QncgL7vApaxzxxYl1ozaRvSZBXCVxaD5jOE1ycd5HOX4eFr0tk
         rMMHiZWJRvnCQWvngZj2Qn9BZ++DWZVCLpbiJUj0QO0h+dFQCuEXdADsaHos4Q+QlXZH
         TZqRNik5BLf1RHfVK7fZGl7nzb7nh6zvjILO1kKNOKK0Z6rmDGNz8HYxeMgiHmFAjCpZ
         h/vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756838; x=1797361638;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
        b=MOzyaxU+u3H3BUoFmZArd1bGLzfQ0E60xsgu8QZPR6S3Nrn1MxQ6iqgszmQlkw/aUE
         cKmbXtgW3aD8agMrsGxWj2/p3aV1lG/s/J+joINtGWFS9K1UfZHCzMUjrfJu2AzzJ79a
         2SSvoYUcea13w9HO68j6a4O86xGr+reT3Hv82xkjhe6lWzuRJZVoHaxDSzg0WK8jYWLx
         c8Li9zLFLHTCI41eGJMz17h7X0TGOvDArWpSAVc6FHgx1qFUnmgcO7kL2wkzr2f5KD3k
         R4ZohZisX7Io6WC9x9ZKvWn5aNGMCuu0E7rg7pv0dOuve5+6jAJLFUgTEHcu4KbV4NEP
         WWZw==
X-Forwarded-Encrypted: i=1; AL+hErGT6lYDqgzihZTAK6mxcSrlojdn6+20gdSj0JCGXVkc0tQwDWgihzOuW1m1LNo0I7TBt0Q68fbxU3dXmg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxUtRazijr437f91FKsNAMQroWOeccWdIe58cppK80adyUuYCm
	5Y5yb/1XU4u3YABWnTOro/qUKD12SQq8IZ/xUznYLRGYFTtyqUJWzlAy
X-Gm-Gg: AZFdTZcX6z5sPCjgnbIXBZnfZnD1QxJ30/S0FjOmTrb8rOF32bgxClLVo8IVM/5Ek1E
	X6NdfiY0xEn1dF4yVn6813lcpZdtYHNczFaELwyI7k24+smGN6zebve5Vjbdm/BypA3m6uRb4GP
	F6qfvM4PuB/JXH6yqjdjoOq1fuustn6tSFIVry3p1362dM4qZ8LGWv9vGhTQ2AdcZZumZiY8T6C
	xtWs6vKoZbSg6vbtOP6jCcTmnX/7H7V5abK699P+Q248gGnWY5SUhCjXwfZgP2zKqL67yJROKOu
	EuO/aBR87/LRa89+CLW0mXbPtAzlTdWM9HVnwd8olHEireQ17d9pK8+ijGpDaXm1IUb+WO68b5W
	pjGMAqMBQ4Q8+yztKN7meqErTDxMvGKxX7IHNd05pLHWnl5JvsLxSg5HRh3uElZuOBcTLQknL66
	B2J0WMFlSCGXo3X348obW7oxHUuqONKKe6eD1q1luue2wSijMggqac4350P0jktUXPq20NuZueM
	/JucJ+MVKQUBD29mgjhfYst3E/XFIHFNlkddzbqqWlpHWF9hMyOP87GOw9QnT906xG0HBNm2oNX
	v2D0COoO5+3L08YUTFHJTV/tPEhVlkl3oYvoXpxFX0Dj0hAmt8JnbAv6jvPifRR+cC9upmfg1Ky
	11ZQivRMwiQ==
X-Received: by 2002:a05:6402:4598:b0:6bd:817d:a840 with SMTP id 4fb4d7f45d1cf-6be65df1669mr60040a12.22.1796756838258;
        Tue, 08 Dec 2026 11:07:18 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:17 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 07/16] media: tegra-video: vi: Match fourcc against channel format bitmap
Date: Tue,  8 Dec 2026 21:06:36 +0200
Message-ID: <20261208190645.69219-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jonas Schwöbel <jonasschwoebel@yahoo.de>

Update tegra_get_format_by_fourcc() to accept a struct tegra_vi_channel
pointer and match fourcc values against the channel's TPG or subdevice
format bitmap, updating callers in vi.c accordingly.

This is required because VI supports different media bus formats with the
same pixel format, so only the first matching instance would be returned
without checking whether the index is among the supported formats.

Co-developed-by: Svyatoslav Ryhel <clamor95@gmail.com>
Signed-off-by: Jonas Schwöbel <jonasschwoebel@yahoo.de>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 1abb05518c536..ec4729ff3159a 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -88,16 +88,24 @@ static u32 tegra_get_format_fourcc_by_idx(struct tegra_vi *vi,
 }
 
 static const struct tegra_video_format *
-tegra_get_format_by_fourcc(struct tegra_vi *vi, u32 fourcc)
+tegra_get_format_by_fourcc(struct tegra_vi_channel *chan, u32 fourcc)
 {
+	unsigned long *fmts_bitmap = chan->tpg_fmts_bitmap;
+	struct tegra_vi *vi = chan->vi;
 	unsigned int i;
 
-	for (i = 0; i < vi->soc->nformats; ++i) {
+	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
+		fmts_bitmap = chan->fmts_bitmap;
+
+	for (i = 0; i < vi->soc->nformats; ++i)
 		if (vi->soc->video_formats[i].fourcc == fourcc)
-			return &vi->soc->video_formats[i];
-	}
+			if (test_bit(i, fmts_bitmap))
+				break;
 
-	return NULL;
+	if (i >= vi->soc->nformats)
+		return NULL;
+
+	return &vi->soc->video_formats[i];
 }
 
 /*
@@ -320,7 +328,7 @@ static int tegra_channel_enum_framesizes(struct file *file, void *fh,
 		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
 	};
 
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, sizes->pixel_format);
+	fmtinfo = tegra_get_format_by_fourcc(chan, sizes->pixel_format);
 	if (!fmtinfo)
 		return -EINVAL;
 
@@ -403,12 +411,11 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 	 * Retrieve the format information and if requested format isn't
 	 * supported, keep the current format.
 	 */
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, pix->pixelformat);
+	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	if (!fmtinfo) {
 		pix->pixelformat = chan->format.pixelformat;
 		pix->colorspace = chan->format.colorspace;
-		fmtinfo = tegra_get_format_by_fourcc(chan->vi,
-						     pix->pixelformat);
+		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	}
 
 	pix->field = V4L2_FIELD_NONE;
@@ -485,7 +492,7 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 	if (ret)
 		return ret;
 
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, pix->pixelformat);
+	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 
 	fmt.pad = 0;
 	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
-- 
2.53.0

