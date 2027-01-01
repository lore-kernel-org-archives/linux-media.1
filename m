Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762809;
	b=E4TFOIev9D5UyQgNcp5+4qXijMNQJICPIR0+k1Ot80ZIAI7NWAIfoxOAryQY2AkTfL2C
	 BcQGmZeEx+dUscb8JyVV8baLNz7TAdtM96cl0cuFhOJkDS8klqkn9qcddobMcmdjPiKXN
	 LmNl47J6LLd9vcDdX1bkPVHs0RDZBqeu+XdV06FglYIQZ5yJw9HfJVrcyXZjzOQuuWgoc
	 U4TwbVhRr3QaI0FXAElONxJiJtPIA3W13QGeHpL1jL8EaSoceH6I4Uw9gOgHoUDAJesm/
	 8y0FkewNsiU6PPGLWFXVfbHV9MX2t34Jm8kyPbyyRtd0/nNkzKPgX5U4z5jo27fkLnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hHr7h11hRpw2sy5oL6tXnfhyzhUQDafaNKifv3C0vu0=;
	b=Cs7lAgbQQI2EYUfNtHDnIQw+HfGuQpIfkTHBjwSPhU/uGZx+xtIBgE8nPvERHysS1GvU
	 oYMWKkh7gi3AjHadhGky7dWCYgrESLbeFIOTsW5Bzo9nm28J7HfrCTPv2NV1f72DBT1h8
	 B6Pza4c/5kJLtVjPpdWE3OsYhefiVlf365jFSYfs4BGHC3xx02U466EIL6xnmSFbzaGo+
	 squPq8U9ZCuhUA5yKe6JZQ9y+7Zozj4fdqaX9BAVbcVFLMeIHlAk3uiP2XvUVIM02xM4G
	 r9SXbv89skMA6v5dq78o7wO6rGQxjtVd75t+5wD3Zj+tJw8uMth25nfHCK9o7qJvS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stBEsm6I;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E7C606A696
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 00:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E7C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stBEsm6I
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so12551165e9.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762807; x=1799367607; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hHr7h11hRpw2sy5oL6tXnfhyzhUQDafaNKifv3C0vu0=;
        b=stBEsm6I1XnVie7MH4OJRxDwVL9vpuKNSR04Otz1WzZxvLZkFL3vBQSxxgaC6YZOtz
         kJkG2/YrLyQbsIJZPZJJZaycDgAsddNAhFTKYf+F17iZyos/XlovqXlJ9azObTn7nSEh
         VNZyf3CLcnZXXfGAX0V2w87+k4wpHMpqPQyXQbXuuZ8vGqeMcEhBCly8DtP7ld34wO8v
         VuwGkhf/N8u0yMpOImkCHpPW74AItnPRA9giIiyVR7/nzy+g43o5PiPzRN0BrLoiMK6e
         wxNa0iaPeEmHKhr2Feup1vOT++ZKZRn1rDBx1HqFbILy60kzoO/SCA6deXBBosE+ATIN
         wasg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762807; x=1799367607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hHr7h11hRpw2sy5oL6tXnfhyzhUQDafaNKifv3C0vu0=;
        b=bD9K77T5NsLwkV5ccGZnNKocRFMGm8A01qF2YGcuBFkqeO7lKDN9xMKjhfFSzm36uU
         IkNylYolauMi8G1Z99cN5QE22qKLPLqVQN2LLEg5hENQcjMHPj8EeXz3gOkBpJi70Z7W
         ZH3TmmuQHf2Yux/sYGllsFLdhL71XpxdamG/gtX+UuX8bbL6EDeze0EkPzCTx2ImKRjg
         nhCLWzZ2JF7/6nPdtftggQvRwW/MV3/4eYcbYzcsDgBD3z6SFh/+y0C7iqXKK92mFCIY
         4X8PFlehHw+I1tpuN2IgKVJs8yQJjKvgIdgC+70xNqoJgXVDtAUJOMc4Su1vRkirh/r4
         +HOg==
X-Forwarded-Encrypted: i=1; AL+hErGSNgSy0kEfRfa8deBFmq2Z3tFUGhPWG1YRvaBWg63+RpCuRe+jBg7mZDE8hom+YgOsf9nsewfZk4K4wg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwd67JXoBD2HiQ4ZfM3m8Rw7OB4JtqRW6JKH6JBmFfyjQCf1+Y
	PvVBz63zRZaGnRTU7IW2pJut5p9fnCJVY4wVQG2iYBndVtjGK6iMBkHng/dXoB5W
X-Gm-Gg: AZFdTZe+/K9STNmXSQZvHQcRtDFlMBKwSVTK6viSDynV+ohXVeTBBeFtkzBLhj5VjMN
	/GAKp48CFMd9p75FuL55f0bsuW965YruqcM/pcuPNoLI0D4FzJ7hcMuQINdYKV7E08lhnmvKIA4
	QS6KUm254DDgKAYo9JxzAeXWAoJmI2yU7Zybw+veMdOzPDNNOgQzRV3Av52M1afR24cnuLdX0K6
	Uix1TFSwC8GTkADwDfKn5Le1dD2fqVvR3p/IY5vL9cW1Rupvfx6UhkjUNbLLXcU5st50JmGtk4y
	8lCyVrvlLDZdpiVnjAZRKHQ1fXSyuYJb8fF+lKKMrwfnE34/Zo4gvfrilqx+PT+Om+/lcc7fxdO
	YLg0q3vIkzhmEnkxJRysk2zqrRSK25CLO1csWU4K/YFRCH75TsGlfD7i5uknnnXRyYGFA5bzYB6
	IPlSn5VNvppfFhy+drTQsbd8q3v5R4jr9vm37BGCDssAIc3EeNkmOn3H0YgBTvtBa4VL1I0Vn/W
	AHRAQndM87qPhpEIX7H9xlFD/nSdTq+zfg6gvYHbqfwHrNp9gqEe7UDQCZ+60yJTkBq8Xk5hN05
	OzAIiwVJlmk+MngCDqmuQMPFpUv2otCmk83es88SVAYBReyDS6fY7aS3WQ==
X-Received: by 2002:a05:600c:699a:b0:4bf:4898:2f17 with SMTP id 5b1f17b1804b1-4bf48982fe4mr47270425e9.5.1798762807242;
        Thu, 31 Dec 2026 16:20:07 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:06 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:59 +0300
Subject: [PATCH 2/4] media: verisilicon: Reject G2 VP9 frames larger than
 the decoded format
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-2-d4670d050f40@gmail.com>
References: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
In-Reply-To: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Arun Iyengar <aiyengar1990@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=1870;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=CWtNptMAiu4d15T8ZuuRSEGzZsPiDUpE97b/5jPbQgE=;
 b=vWNVYqs4kaOnMsBZ1MgBB4uPHk8zRJdOa6Ar4H/d5Z5F6/+wV0yKr5vG3F/TgPASUu/rW9sob
 L/kj6NMPeMQBs+gvdFI7FuhK3YPr1pTiRq5BzfPiff2IJH8K+bKt5/p
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

frame_width_minus_1 and frame_height_minus_1 of the VP9 frame control
are not checked against anything, and the G2 decoder is programmed with
them. The chroma and motion vector offsets in the destination buffer are
computed from the decoded (reference) format, so a frame that is larger
than that format makes the decoder write past the end of the buffer.
rkvdec rejects such frames; hantro does not.

Reject frames that are wider or taller than the decoded format. Smaller
frames, as streams with spatial layers have, are still accepted. This
follows what was done for AV1 in commit 02b3ccdb74a7 ("media:
verisilicon: Reject AV1 frames larger than the CAPTURE format").

Fixes: e2da465455ce ("media: hantro: Support VP9 on the G2 core")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
index 78100d1c7e..e2639acaaa 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
@@ -39,6 +39,14 @@ static int start_prepare_run(struct hantro_ctx *ctx, const struct v4l2_ctrl_vp9_
 		return -EINVAL;
 	*dec_params = ctrl->p_cur.p;
 
+	/*
+	 * The decoder writes the frame into a buffer laid out for the
+	 * decoded format, so the frame has to fit in that format.
+	 */
+	if ((*dec_params)->frame_width_minus_1 >= ctx->ref_fmt.width ||
+	    (*dec_params)->frame_height_minus_1 >= ctx->ref_fmt.height)
+		return -EINVAL;
+
 	ctrl = v4l2_ctrl_find(&ctx->ctrl_handler, V4L2_CID_STATELESS_VP9_COMPRESSED_HDR);
 	if (WARN_ON(!ctrl))
 		return -EINVAL;

-- 
2.98.0

