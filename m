Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702603;
	b=D+5DLEdm1jr7N/14yxzr6/v1jtN0J2huvc1gQXh8BpuS+pm99RBvMkBqNbNc6lMPowgj
	 adm9SZp3yydgd8G2jl1DCA9l6AKaWoEk9yV5APsOGoqi4ld4DJQZwD/iDnyRYCV+ynUzP
	 JFOzmR5xo1qG7nVfTGqnUN1Ia5d7sSIOcfe4cMRAnRVh+i8P61WkgMX0g0+FwJVQ0cSka
	 9n/DpiJowiEgFV3R855fJt4g/vgcK6Em/OlpmgcxMK/8em6SRX5DesFBf8LtPdrfIIATD
	 Sf4o+MyYlkfCkuLepPNYXwSiXkQ4bRz8U5SvbpuJjvlaCAW7CBx5kuykNTmMz1M2BVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=LLQwHvSCX1xdlrqZw8foPH8A/luJRAL28PZuhSoaLMw=;
	b=hq70ynwvUonJlXio6SYOG5dks0YOl7ztEmdMa0/2vGzy4Xrbjm0T+FSobB04Y57bMlS9
	 JXwbuBz5qzR7owhkVhWxUbp/q85WXvQBWOcr4ohZdPFLslc9+wPSBCEeO/yXgpz6BmTYl
	 qk6JW+48fzir6XmcLBn9hdE1uREabBDij1JxQslt2+2A3Ly9rLL8ob2DK/CADhfOgQDT6
	 yQUhW/yqvmXJQsBoogAGrk6wRLH6r+k0ztwmmsZyrQhTq0WvH2NoZK2kCwvFGnXmyqTSI
	 CwXOeQcMDPot/+MFQckVARgJa7QY0TFE98qq9HVmmFznPXxucdLJ9DRrf78i6NHB6cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXaGSrPJ;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0B9606A332
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 17:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0B9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXaGSrPJ
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4d3dc583029so1849139fac.0
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 09:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702601; x=1798307401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LLQwHvSCX1xdlrqZw8foPH8A/luJRAL28PZuhSoaLMw=;
        b=VXaGSrPJk+6glZYTmHTtmp1J8n5LEDgRYAfYsQxEAsWhb8bbMhd+idb3BfHJzaHL+I
         HOVXvZZnSRP9xMjg7xFdiqLUsekHcgEXX9JztaeUZW3rwxexvCIAXuOa+lEj0Uyqf4zr
         Sehrd0tlvGUPmYTG5oqRlToA7TuOxfetHx81SvOqzK3V8l9LrqACLpzEKuT9tdM1Jwn3
         IhXOMHG6ipI4hH0L38E2m5CyEf7uUxkAG0iC18+pWj8iEBryEKWS9BPCyUlqbnSbghkN
         SEhEz3Q3Yyhi0GO68X9FxHOGp9NWIliUX7SG7AOrfdmem1yMztfSCP+hYc3IsvVrC/jB
         rrug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702601; x=1798307401;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LLQwHvSCX1xdlrqZw8foPH8A/luJRAL28PZuhSoaLMw=;
        b=YxrzXQ4KqpWRyRDJR9IX+6aLZgecZnDbav14hIc1GwQRTn/T4OvAgkuF+wzW5StvSa
         Xo/6tDXKVAsz5orRUA1/6HdhCFHkQkS2QEfJ+i8k4lJBa7HpB6CwXFTBv5CrvjeNFLtY
         IaaCZ/Bpoxo2xAEsGDi9lgO18UZHd/fvU9v5CBqmoIQ2TQ3ZbY6JlmL1JfLYsmzKvfgB
         UZMIHKgkzfsB0iC5DuJdM4EstnTtI38f9MBpy84ttqLTP6KGgHd+pnbWDa4BioSadwvK
         zhXVjZElzpy9CYrRXX1GJEk7zAr9y7l6Mm5jYNYZDeLozAH2m/0pacHcq0wDT30Bk8fp
         yLFA==
X-Forwarded-Encrypted: i=1; AL+hErFgW96PNCyOFUHp+k/pr1C4Pk1r4hg35Q0fqH3tFmsBMGzyzVY0coDyzOzSpSua9Fl344t5wfvJWw3atA==@vger.kernel.org
X-Gm-Message-State: AB4q+uErqUI0juSXmN7H7/XzuJpysUsSF7Vr2j7ACCVK6Qo1teizH4ht
	s5HLB1A44rbdC7vVSDVTeqT6CyTq07LYqQb7xKlc+4cEWeG8GEGp3oqD
X-Gm-Gg: AZFdTZdwEv289j4rTjW2pzFbCkqICQKNYZOkVNat7/2pkc4xYhzbGiBjHfEz5AzT5Y8
	FZF+T56mGxE3IewUZCfWDMew3Lq6azrCzEvelwOoJjgPQ3OeSc2hdM9E6hUpVvyYyugsnyWsBhp
	UAuiZR6e7oFpLnR28MPwV0qc3BVySo1icKrhW5R4JwDCfMx201+KigLzstyWZ365oDMe1Wxpceb
	zqpwXHHdWeJhhsGYQV7/B9vmCuJjYwXRI8GWZq4qkjf2iHdXGjIj6kgWgp9Z7f3jfM58v+SunYh
	aH5gILs3Gw9jXyu3ikfFhnch53wSwJUTdQ3DswFfP+vvyWOUohb3LPR3OGKPiZ425Trstm0f+7/
	TLgSJ9wmJPPORMQGfRDdPbvQNtvKLSbXEfBkBAf40gr2gntRlzfsnyI8M8a+86IMGwwEOtUXdgP
	RmDZRDn3W5HydA52k39MRNMROldPNTPojKHBhKRGW6t0VW4uYclJGWs9NpyMdQx5QUOX9mopgao
	5RbHPzF5RJ78VqOHh9HssET6rHNKkyUpo2suwzepwuc81Vbq2wnzQb9lhb+2WYdygRsGyZv95QJ
	hWauRaTAxNpqgnARsfDA17X4ZOagMpLMGG9Yboq2YbutNhSJXOel+JDIM9Kzm+2mlh5onLXknuS
	hFg9zpUzdvUNDz6HnGIxR0+5h
X-Received: by 2002:a05:6808:16a7:b0:567:e971:200c with SMTP id 5614622812f47-585425e8c38mr2012816b6e.41.1797702601147;
        Sat, 19 Dec 2026 09:50:01 -0800 (PST)
Received: from [192.168.1.149] (174-20-121-108.mpls.qwest.net. [174.20.121.108])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58566f058ebsm1519621b6e.16.2026.12.19.09.49.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 09:50:00 -0800 (PST)
Message-ID: <35b67847-1c44-4769-bbcc-cb2692992cbc@gmail.com>
Date: Sat, 19 Dec 2026 11:49:58 -0600
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Tim Helgeson <timrs2998@gmail.com>
Subject: [PATCH] media: i2c: imx208: Update the exposure range with the frame
 length
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bingbu Cao <bingbu.cao@amd.com>,
 Qingwu Zhang <qingwu.zhang@intel.com>
Content-Language: es-ES
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

From: Tim Helgeson <timrs2998@gmail.com>

The maximum of V4L2_CID_EXPOSURE is set once at probe time, to the
default frame length of the 1936x1096 mode minus 8 lines (1130), and
never changes afterwards:

- Raising V4L2_CID_VBLANK lowers the frame rate but does not allow a
  longer exposure, so in the 1936x1096 mode the exposure time cannot
  exceed about 16.5 ms.
- In the 968x548 mode the maximum is still 1130 lines although the
  default frame length of that mode is 569 lines.

An idle sensor is enough to see it:

  v4l2-ctl -d $SUBDEV -c vertical_blanking=1042
  v4l2-ctl -d $SUBDEV -c exposure=2000
  v4l2-ctl -d $SUBDEV -C exposure	# 1130; 2000 with this patch

Update the range of the exposure control whenever the vertical
blanking is set, as for example imx219 does, and when the mode
changes. The latter is needed because setting the blanking to the
value it already has does not call the driver: both modes can have a
blanking of 21 lines, and a switch between them would leave the old
maximum in place. The default exposure does not change; it is below
the smallest possible maximum (552 lines).

Based on a patch by Qingwu Zhang and Bingbu Cao from 2021 that got no
reply [1]. Unlike that one, this keeps the default exposure and also
handles the mode change.

Found, fixed and described with the help of an AI coding assistant
(Claude Code).

Link: https://lore.kernel.org/linux-media/1631529599-2276-1-git-send-email-bingbu.cao@intel.com/ [1]
Signed-off-by: Tim Helgeson <timrs2998@gmail.com>
---
Tested on a Google Pixelbook Go (Kaby Lake, IPU3, sensor at ACPI
INT3478) with Fedora's kernel 7.3.8 and this change built as a module
there (W=1 and sparse clean; the hunks apply to 7.3.8 with a one-line
offset). Raw frames were captured from ipu3-cio2 with v4l2-ctl, gains
fixed at their minimum, about 100 lux. "level" is the mean of one
frame, out of 1023.

Control ranges, sensor idle:

                                     before       after
  default (frame length 1138)        max 1130     max 1130
  vertical_blanking=1042             max 1130     max 2130
  exposure=2000                      1130         2000
  vertical_blanking=42 again         1130         1130 (clamped)
  968x548 (frame length 569)         max 1130     max 561
  blanking 21 in 1936x1096, then
  968x548 (blanking stays 21)        max 1130     max 561

Controls set before streaming, 1936x1096:

  frame length  exposure asked   before            after
  1138          1130             1130, level 93    1130, level 95
  2138          2000             1130, level 95    2000, level 119
  4138          4000             1130, level 93    4000, level 174

After the change the level is linear in the exposure with an offset
of 64.

968x548, frame length 1569, exposure 1500 asked: 1130 and level 311
before, 1500 and level 391 after (frame length 569, exposure 561:
level 190 and 189).

Controls changed while streaming, 90 frames: blanking raised to 3042
and exposure to 4000, then blanking lowered to 42 again, which clamps
the exposure to 1130. All 90 frames arrive; level 94, then 170, then
95. Before the change the level stays at 95.

v4l2-compliance 1.32.0 -u on the sub-device: 45 of 46 tests pass
before and after. The failing one is VIDIOC_(UN)SUBSCRIBE_EVENT in
both; the driver has no event support on the sub-device.

Rerun on Fedora's 7.3.9 on 2026-12-19 (imx208.c is the same file
there; W=1 and sparse clean): the same control ranges and the same
v4l2-compliance result. The light was dimmer (13 lux), so the levels
are lower: 67, 69 and 74 for 1130, 2000 and 4000 lines with the
change, 67 for all three without; 67, 74, 67 while streaming.

Not tested: a build of the base itself, other machines.

Qingwu Zhang and Bingbu Cao are on Cc. If you or they prefer
with their authorship, can resend that way.

On the AI assistance: the assistant (Claude Code, model Claude Fable
5.2) found the cause, wrote the change, this description and the test
scripts, and ran the tests on my machine, the last time on 7.3.9 at 
my request. I read the change before sending.

 drivers/media/i2c/imx208.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/media/i2c/imx208.c b/drivers/media/i2c/imx208.c
index ea7d102c7..e5ff5497f 100644
--- a/drivers/media/i2c/imx208.c
+++ b/drivers/media/i2c/imx208.c
@@ -38,6 +38,7 @@
 #define IMX208_EXPOSURE_STEP		1
 #define IMX208_EXPOSURE_DEFAULT		0x190
 #define IMX208_EXPOSURE_MAX		65535
+#define IMX208_EXPOSURE_MAX_MARGIN	8
 
 /* Analog gain control */
 #define IMX208_REG_ANALOG_GAIN		0x0204
@@ -282,6 +283,7 @@ struct imx208 {
 	struct v4l2_ctrl *pixel_rate;
 	struct v4l2_ctrl *vblank;
 	struct v4l2_ctrl *hblank;
+	struct v4l2_ctrl *exposure;
 	struct v4l2_ctrl *vflip;
 	struct v4l2_ctrl *hflip;
 
@@ -431,12 +433,29 @@ static int imx208_update_digital_gain(struct imx208 *imx208, u32 len, u32 val)
 	return imx208_write_reg(imx208, IMX208_REG_B_DIGITAL_GAIN, 2, val);
 }
 
+/* The exposure can be at most the frame length minus a margin */
+static int imx208_update_exposure_range(struct imx208 *imx208, s32 vblank)
+{
+	s64 exposure_max = imx208->cur_mode->height + vblank -
+			   IMX208_EXPOSURE_MAX_MARGIN;
+
+	return __v4l2_ctrl_modify_range(imx208->exposure, IMX208_EXPOSURE_MIN,
+					exposure_max, IMX208_EXPOSURE_STEP,
+					IMX208_EXPOSURE_DEFAULT);
+}
+
 static int imx208_set_ctrl(struct v4l2_ctrl *ctrl)
 {
 	struct imx208 *imx208 =
 		container_of(ctrl->handler, struct imx208, ctrl_handler);
 	int ret;
 
+	if (ctrl->id == V4L2_CID_VBLANK) {
+		ret = imx208_update_exposure_range(imx208, ctrl->val);
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * Applying V4L2 control value only happens
 	 * when power is up for streaming
@@ -585,6 +604,7 @@ static int imx208_set_pad_format(struct v4l2_subdev *sd,
 	s64 h_blank;
 	s64 pixel_rate;
 	s64 link_freq;
+	int ret = 0;
 
 	mutex_lock(&imx208->imx208_mx);
 
@@ -610,6 +630,7 @@ static int imx208_set_pad_format(struct v4l2_subdev *sd,
 					 IMX208_VTS_MAX - imx208->cur_mode->height,
 					 1, vblank_def);
 		__v4l2_ctrl_s_ctrl(imx208->vblank, vblank_def);
+		ret = imx208_update_exposure_range(imx208, vblank_def);
 		h_blank =
 			link_freq_configs[mode->link_freq_index].pixels_per_line
 			 - imx208->cur_mode->width;
@@ -619,7 +640,7 @@ static int imx208_set_pad_format(struct v4l2_subdev *sd,
 
 	mutex_unlock(&imx208->imx208_mx);
 
-	return 0;
+	return ret;
 }
 
 static int imx208_identify_module(struct imx208 *imx208)
@@ -886,10 +907,12 @@ static int imx208_init_controls(struct imx208 *imx208)
 	if (imx208->hblank)
 		imx208->hblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
 
-	exposure_max = imx208->cur_mode->vts_def - 8;
-	v4l2_ctrl_new_std(ctrl_hdlr, &imx208_ctrl_ops, V4L2_CID_EXPOSURE,
-			  IMX208_EXPOSURE_MIN, exposure_max,
-			  IMX208_EXPOSURE_STEP, IMX208_EXPOSURE_DEFAULT);
+	exposure_max = imx208->cur_mode->vts_def - IMX208_EXPOSURE_MAX_MARGIN;
+	imx208->exposure = v4l2_ctrl_new_std(ctrl_hdlr, &imx208_ctrl_ops,
+					     V4L2_CID_EXPOSURE,
+					     IMX208_EXPOSURE_MIN, exposure_max,
+					     IMX208_EXPOSURE_STEP,
+					     IMX208_EXPOSURE_DEFAULT);
 
 	imx208->hflip = v4l2_ctrl_new_std(ctrl_hdlr, &imx208_ctrl_ops,
 					  V4L2_CID_HFLIP, 0, 1, 1, 0);

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.55.0.windows.3

