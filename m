Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943192;
	b=IIN7AupYSuPmdopi1DBT9nt9n9sve291mmPqxAToEVCUJPKC5xaRz2psjfWHTNX2aOZS
	 /e+qtoeUJTWqYgG4rIHPuu4uYKqcddzQWqROi1uXKmDxcLUG5AT+JqriSu1jKOxVWrnl9
	 GuLAll7hnHsuC4WxtLe2Js3JG9KiFhAXdnHVoJbWaJs1ed7Kr+vdra88v5ayjbSwCQucc
	 TNa0Ibtl0ikpVssEFRS+ns+yRvnt/zOcEbhunVAUXMeNdKdR1rp0jgZVs7fu1qsDNwMIU
	 qJwCawTvDVqtI2rsL61VBDek4kUMZPzQqN+uHe3KlfSTppYuPri4jma9f9OnOUXLxxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=;
	b=mg1G43f+6fpDces0pSLnPM0/DBfYEUp0JN+tXdZ9WQvhga9QJVWBd+ACpXrHPak//v2b
	 bG4S+HdtxcU+dETLkfqufjlH1xvubPuftJ4s0isVE+xTn1k4Kn6LEcJtVGjDloT9ZVah9
	 KVb72PBSrWeV1XNN9Y5LZhqpiT573+QwswIeP6fpErPDdmKsUEt6FtvnMwBfwpdZvUQSU
	 UDAhLL9MPyQe5gcypNU9tY07c5G0BQ2go+dGjUofFpoGzTJHUeWxAOmOHOhxLq3vj78WG
	 Ik7Wg1jC4lx+1BCJu/as+72xZ91lqSzmKgfp6RT9x774Q7E0bSQ13vA/QOO/0+BKsPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJIiGFxN;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3180F606A336
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3180F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJIiGFxN
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff4679153so514890f8f.2
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 04:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943190; x=1798547990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=;
        b=pJIiGFxNZFCDlXKxT64JtOpR7PHeGZm2+p+aCtkNCxKYaudcjsS3Hgqo5s9lZ5IodX
         PKraKa4g4efo/yZwNCr4O1uMnJcMRCzoljpaEok/MGVV9npd/xFyWzr8smbdn0YKPRJk
         iR1nvncy//muUV5sDSRNMyMhTlDotZodxepWcI2ehdi/Z4y+kI9zgoH6Ko8ACQ1XxPUS
         FGl2TV7o4YXi81+U6T9DnSkbG3aBjzKbeoGivBW3rpQsrki5nYepLz36+GYoanYeCTFq
         w3mfDGs1pvtP5N7i/GAcdgNMkrwvBC8mk0Ou1G74goB1IG3mc3ShCVTp/jwo8OxCbbJT
         nNMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943190; x=1798547990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=;
        b=M1Exn3lz6jJM5Su3P5BdOCzecmbV5Pan4eN6XyPnadS9oebbktzbPiJ67C1rq17vDM
         Nq7vVFAVHA6mKiPXWU9UHhP6Zf93oJ7tMuCbmpUTRJXmWqxZq2J8X2rzS/MHPcA8wiN1
         abFqT8DDSU/sJPnQA8rK1uVB9ecjvmeC0GbwovM3VMFf0tODaMjAWJ28p+u2ojU6fk7y
         yTiiNgBRpld2KoI+8cE4rlBDKt8JFTQm7sIrt13YMVlUpxkSkqajn4GO6jQ+pWzv7cSG
         6P7H7ekibXSikjSkW7xks9ojJttbTJ0MDU2kFaKYKTBZNRlthmmhTDYOY8sYawYzYV9B
         RGLA==
X-Forwarded-Encrypted: i=1; AL+hErE7jXqaIdJqFI4pEfekjSvyI8vRz7MxUjfMAgJEOlZ9/Mk+U5dufd3a5JAbWLpbakdfx+PABetgHWmLLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uESIkMk2nZJw5Qj2QXbXA1H25fa0/EPDHOeQiTqLGgalOiTXwBj
	m/cEHqA1ypzO5iBySWMw4ep1HpsRGe7r/VeIjP56Ypos/IZ4FEs9Ibtp
X-Gm-Gg: AZFdTZdzZgafK/zYukaQOHYQQQkdTKvAey4KuxwaGUFqeyxR80UbSzWJUl0oV2kDmpV
	3bCp64Ct/pwzL1dOzdHO1UkTP5VD2ytHWakOpd7Z4uvT5+4kvuZUWzbVRw0PWh1bCAUXA14Ia+N
	/MkDuvNH1QrbywCJtPR3oeUYK9N3Q5+Fc7b55gfoqXKmVTTO2XDXFI7SYT9Yq/ha32VuOM3QWhq
	YdX7TmO/QCt0Ju5E5wsSQ7MjtvT+Ar0y4w1AnP8kImcn3isj9VdhFoZLtrXDO+rMy2P2D5x7U0t
	0L+r9jQ0z0hGD6AL8PA1qMBWhx1ZdQ+jfNn+5EHh+D3IJyA09XwXAQ2fVfnC9Ug8zWCV2ldRNhp
	sD0B7XTU4WXCI5NYHKlYu5bYCB24UXaL14ogFjRTcwp87XDr92ciHMs0m7CbqPfdwc4vxHeYD71
	aXRLtyUkO+r5tFrllauFlyncZrXKdJLeK5q0caZHGXDNcRPTT2jvhhVFF+TR9AjzRDlueOf3CC9
	PBhX040trPOJ8HdkJjMDx/qkOkN0N0J+WATer46OxcxZvstjoSe7bxsxbsvbNliR/m+NuiiZsvF
	KGk0tpJRY5sMMMh9spKM8CecGdZ11ZyXnhX6sN6Bmp3HUaQOyIdDUh1l9O6ViuRYyfKUxxTA6LV
	a8qoJ5RbXHM5Q2O71w4rKmP5Q9PSjhk6Ik8UXQn4sAgNU9qK/2dpGo4g=
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr38752155e9.6.1797943190482;
        Tue, 22 Dec 2026 04:39:50 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm296568765e9.7.2026.12.22.04.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:39:50 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] staging: media: sunxi: cedrus: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 13:39:43 +0100
Message-ID: <20261222123943.32535-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Align multi-line function call arguments with the opening parenthesis in
cedrus_device_run() to match the Linux kernel coding style. Some lines
exceed 100 columns due to long V4L2 control macro names.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 .../staging/media/sunxi/cedrus/cedrus_dec.c   | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_dec.c b/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
index 9f8b0555b..48bcae4e3 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
@@ -42,48 +42,48 @@ void cedrus_device_run(void *priv)
 	switch (ctx->src_fmt.pixelformat) {
 	case V4L2_PIX_FMT_MPEG2_SLICE:
 		run.mpeg2.sequence = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_SEQUENCE);
+							      V4L2_CID_STATELESS_MPEG2_SEQUENCE);
 		run.mpeg2.picture = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_PICTURE);
+							     V4L2_CID_STATELESS_MPEG2_PICTURE);
 		run.mpeg2.quantisation = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_QUANTISATION);
+								  V4L2_CID_STATELESS_MPEG2_QUANTISATION);
 		break;
 
 	case V4L2_PIX_FMT_H264_SLICE:
 		run.h264.decode_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_DECODE_PARAMS);
+								  V4L2_CID_STATELESS_H264_DECODE_PARAMS);
 		run.h264.pps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_PPS);
+							V4L2_CID_STATELESS_H264_PPS);
 		run.h264.scaling_matrix = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SCALING_MATRIX);
+								   V4L2_CID_STATELESS_H264_SCALING_MATRIX);
 		run.h264.slice_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SLICE_PARAMS);
+								 V4L2_CID_STATELESS_H264_SLICE_PARAMS);
 		run.h264.sps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SPS);
+							V4L2_CID_STATELESS_H264_SPS);
 		run.h264.pred_weights = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_PRED_WEIGHTS);
+								 V4L2_CID_STATELESS_H264_PRED_WEIGHTS);
 		break;
 
 	case V4L2_PIX_FMT_HEVC_SLICE:
 		run.h265.sps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SPS);
+							V4L2_CID_STATELESS_HEVC_SPS);
 		run.h265.pps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_PPS);
+							V4L2_CID_STATELESS_HEVC_PPS);
 		run.h265.slice_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
+								 V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
 		run.h265.decode_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
+								  V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
 		run.h265.scaling_matrix = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
+								   V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
 		run.h265.entry_points = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
+								 V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
 		run.h265.entry_points_count = cedrus_get_num_of_controls(ctx,
-			V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
+									 V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
 		break;
 
 	case V4L2_PIX_FMT_VP8_FRAME:
 		run.vp8.frame_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_VP8_FRAME);
+								V4L2_CID_STATELESS_VP8_FRAME);
 		break;
 
 	default:
-- 
2.53.0

