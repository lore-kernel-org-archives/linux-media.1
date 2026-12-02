Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224675;
	b=1KBoc7ey2BT9wBaMpwmFZVnp9auXogDt6g/Sb/tXm46UHcttJNvWuC5A1RNXMy/0GhvT
	 lYdKXHyF0BWtukXBLHCMazAt6K0CvmCCZrKJuiZ0FqjkcfpcAfFqt4dnGmG5cSFSLkmIH
	 t64szZIRGtnsM3mpV4nruooljquV+/wc0SxWOKWwSG8Uce0ItObfilTsgXPfoWRLF8sk7
	 FhBsgRGn74DXoRdAhp2WTAVSV1nguS4ruyZRpOJWG5js3bAmkFz+PC0McoPADXkDoud/W
	 wej6IWVskWOftlSfurl9sIW9276r1lssnHuYC82VGvpfuEPE3AzkVFPhNBaH8jSVLRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
	b=y2DoObYD0IEULHhXGgKoq/EP4mPjwfE1daFin5zfbsAZ8DeR2qp5KDhNIyXEn0bc4Mwh
	 ottycdOjJDroiJTXBUuurq0zIm0OVMEg/g1lbBUcUZyXGuPWREn9Tj5Kh7WRyHzYY89je
	 nbj7+BdfNgvS1eDr2XKnA/wtzeGJfvQjMOQz6dLcXZN4Zsm6zTgd5p61JxHCX2GjEPsaJ
	 Gtu+vm5zWr9tJe0DItrvaN7NaQG/w71JH+8/QvsRmWe9M/3r0AOZyBMazORHx7zbGsp3/
	 81RX5vMr6K8/QSKL8pMs9t3ZySXBP2eSZoIfKv+eR2MvThWJI4/PF2/cYAVsG6XGH7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SekmYhy4;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F59606A323
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 15:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F59606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SekmYhy4
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so24453233eec.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 07:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224674; x=1796829474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
        b=SekmYhy4mexnBquSLGB6Eh7PaJTa9XEffoezU29gG/S8gxHwBKKcOBXzCBhOMC4bp5
         BO/XakO1gWb/fjpREaytN4dTfN/NuHMR6MRDfphwyiU5rTnpgoXmPo1PJ3NyyuyK5jHc
         rWz0VQbEoiIMuc5lakTcENeVPMUwkr3ywCz75yiC8Z+S5OASI/Ckd/z9+odImnLpDmX6
         gEvjgDVyB/1r4sVfk8zcm1/3/uTxMLR0QreT4/BcINqfIDVZngHdguX2f1doSOGUEwn8
         316ZvTHAVxBbkMfAPHY/SCuj+wu6B9NL+sJ1tMuY6K/UjvTrwrrH1NhtDFUejTHTbBzX
         i9cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224674; x=1796829474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
        b=h5/qvQhOlDBVIH/F27tVG2Xf30swaD1RRYwXtwe3f/N81DpwBcjwq71uNU55IivVgY
         jr1fCi8fQwKowCO+G15eG8P4mTjxwz1pjwM3ATwcz3J9HU+8x9kiiRvaAzNIHrlWad7w
         ME4NLwuHyBIoQhXowAxWuYPfI0gADS7xNkAitflCphaEeMNyMCYpfylmu76rmXz5AmWY
         QH8GxeG0hFkvapSjpwvMbEt+nwdV/eSv6cfg++L9uZpA5UB1nsXh9KNKkeyiEkkpz9UY
         FYy193/nOT5/3GtHr1M91fnP5fGdXVfhGRulyypu1eAtAcIGs9Jw4tNHIbZbrhVvjfgt
         FQeQ==
X-Forwarded-Encrypted: i=1; AL+hErGPJNjiUk+oAlOISFYKdDbZe1fsuGL0vzbPGO43MpFuFtrCU5XFwflkmpoobv/odd0baJdd4R2abZPF0A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/JOUxuwth/v9iCLC1iNUjauNCo2q88mgDog6AT2h5V/C209Y5C
	Csgpni1LODV48lPKP7XKOYcmL3FbEmFYjPrtO2o84BppDKKccA9rVtq/
X-Gm-Gg: AZFdTZeXQpdKDau4YpMkQoFzsn4JuxUrUBIZEagllhN/+sIQMCtu24eXNn97cQ+1aKT
	WtDxpOonk1cyfAuFl0j9XSgiyATohi/kbrATTgLJ7lYT2djFqBqgKZBGho0KUXOkAK/x6wktQsm
	pLf5yzyEnkYb6baimHGYHiE8uHDypLUk7L/kdS4DkUd284FJqQA8no161dOzUsgVaNymz6m7Hv8
	8QnzQ8COrXi2UpCvmEVneabZSWDjaR7sgJ1MaisPkfEmT/oQxpxigUcTbKAEEF5xpunGZM1lgQH
	/3noz6RM1DI9YZFaRvHIhbzBqArnnip4Jl62nyzEnhdDR6fxPE+DaYVcMQ5qFvZNPSrIz/pFMvB
	o123ybmkKoi5EeAGzLVPFJPsl7iFEtHTc8CD6YtJkB6oRQ0xlRdG5GQPhGVFkJio4Tc9rz56tCU
	6A3A3sPqDzT2o0MZGpu1K7Mt09DN6JU/HUKGjWpBGjHPqniDxGbIkpm8egfBKT4e9LgHZp6iLSE
	5ZdsRaIxPP0fzrtIBndpumLSzyzSfsLCckk/MXj+Mbzs/Fh7OIJpjPlo1zpDUj+LSfLddKlE+qg
	8LzaucCSvN3FCGSV+B73mw4xd4jFn8wFf7Q9EJrIbfGkRjkq8MEpSaYrFGUsyEo+H/s0qU46t/f
	1IC4dv9FwvO9IAw==
X-Received: by 2002:a05:7301:4298:b0:387:3b28:1b4d with SMTP id 5a478bee46e88-3873b28275dmr319006eec.9.1796224673976;
        Wed, 02 Dec 2026 07:17:53 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm83959681eec.18.2026.12.02.07.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:17:53 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Thu,  3 Dec 2026 00:17:18 +0900
Message-Id: <20261202151718.694973-3-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
References: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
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

risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
full, but the rppx1 block handlers that call it do not check the result
of the write callback. rppx1_params() then returns 0, the remaining
register writes are dropped without notice and the truncated
configuration is queued.

Record the condition in the write descriptor and fail
risp_io_params_buffer_prepare() if it was hit, instead of adding error
handling to every write in the rppx1 block handlers.

Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core-io.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index 5c6018491160..a5f18aeb1f28 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -501,6 +501,7 @@ struct risp_conf_dma_write_desc {
 	u32 *buf;
 	u32 base;
 	unsigned int count;
+	bool overflow;
 };
 
 static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
@@ -508,8 +509,10 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 	struct risp_conf_dma_write_desc *desc = priv;
 
 	/* Bounds check, 8 bytes header + 8 bytes = address (4) + value (4). */
-	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE) {
+		desc->overflow = true;
 		return -ENOMEM;
+	}
 
 	(*desc->buf++) = desc->base | offset;
 	(*desc->buf++) = value;
@@ -534,6 +537,7 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	desc.buf = cpu_addr + 2;
 	desc.base = io->core->rppaddr;
 	desc.count = 0;
+	desc.overflow = false;
 
 	/* Fill params body. */
 	ret = rppx1_params(io->core->rpp, vb, io->format.fmt.meta.buffersize,
@@ -541,6 +545,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	if (ret)
 		return ret;
 
+	/* The block handlers do not check the result of the write callback. */
+	if (desc.overflow)
+		return -ENOMEM;
+
 	/* Fill params header. */
 	cpu_addr[0] = desc.count;
 	cpu_addr[1] = 0x0;
-- 
2.34.1

