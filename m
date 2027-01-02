Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906647;
	b=GPCKAYWudyJYUUY4nxilLTYBJfGDb7GHkthF7QsPSPrXyRTa/ULzGjFeD/ehXH5UkZuW
	 cr9Rxj7iXJTEIi7hIYfMsdrOtODOFNm8vdo5DQ7QZYJlw5nkE7urkLF/5T7skjizSjILJ
	 tvxRpHZtMFfufEO54oA6044qzP5hQYJoZL4rUm08pPVkzpK72qDoIvSQDZg1Rm+brmyvq
	 tJYzg90BRywNxpJ+yFid9hoEApSez4x073LpL29cwekQwTK2Cwyi4VDM1yrpjaTKJ9/e5
	 qEBw1qIrbN2pPfzzyrej71f8xNTDzxu+6C1KhoM8+nOYEl5+qxVc4BuAutbMB5YUGAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=ox3vZsU/lL3Xe/E9rUjEcKD7JvqNhE6VTBjum9HPgRE=;
	b=efzEeAuZGANWaL89QSHTdtBQlgUxpbpQsJ+GzW7lWoqH9RYM31eEjf3q58T8adYcyS0A
	 VNWtaJgQ7C2zLlmTmlYvw4QvsvxgPIRm7F5avMzs+Uz5/1KFDcRj69SRwJZGORtp5aWkg
	 5tu/WQ3BxeWt5w4+YAH5Toib+aFAO0u8y9CZmC4pYahzh/S2Hv5TfyJQSRuTSo3zFV4Hv
	 wZxa7Xl1+7hLPX41K1N0OQljFu4S2ATsTn1FKXwQ/RPnThEis1rI3sEwvxBLBvsdU6T66
	 Lwt2m8SD5P8oDO4twvoLGBq4PnIZmrMbm3i1Z0GfkniKmKCPE6j4h1WOTd9tQAlUyow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0APuUB19;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C64606A31F
	for <linux-media@vger.kernel.org>; Sat,  2 Jan 2027 16:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0APuUB19
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-7321702c4f9so5223572eaf.1
        for <linux-media@vger.kernel.org>; Sat, 02 Jan 2027 08:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798906645; x=1799511445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ox3vZsU/lL3Xe/E9rUjEcKD7JvqNhE6VTBjum9HPgRE=;
        b=0APuUB195vH76RvJsolLoEVrKNQa26Dm5Jff2L6y/LB0v9Y49mXFxhfDNO5Znb1mau
         b76ByUBVaDCoh8xyhlKVRAh/pEnZaUDhRu34YNECc7XPC+8dyL+MAfGtdVx/7HZD+wdy
         8mo9zNCoSttVMuPv/OJYsg7nUlnAuvJ3IHsqYqRtr7nl34+sXuxkO+vRr3U/hf/vVwRh
         JgCSIKMqX/iYpv3b7mfBk4eUSjBKor7XEvF2cJxIe+x4U8XpWtEdqGxvNHmmsWCJO/X1
         A2sOPFuWrlrlol7Qj3oDcl+c5UrS71paaQ/Z0HCnM3/ONuz2xeWKZn5Hck67UhI+1vrt
         OMJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798906645; x=1799511445;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ox3vZsU/lL3Xe/E9rUjEcKD7JvqNhE6VTBjum9HPgRE=;
        b=MVO7DNcwXAFY/NHQi4PL2k2x3u/chbZZeaosZ9grSbDB2SzxJ1Yr9MYIpssA6nwQm6
         GXTLVYWAMKTSDMQ0Y+4JOhE7iq7KOOip17jeJMM4g2v2sAyEHg87FYiiTUAiRUhmKka5
         DihhoV7dnWM0oCjiCtRibQbyZIRPJT7fRy1gx3O/uBtXsM03RvGWPJRtc+4l63vNulRq
         hklIhhO9/LNAtwDuuI2F6W1oL1PxNl6arPe4dJlNhC9qp5m0i9Ju+NbhEjVnMXJfzas1
         vka3aZ2BhI7aDrLchH8nwW2yA9M3n7tFBI688QIlEoWiNaAQa4Nnc+lHIVkjjSRMclfD
         IE5Q==
X-Forwarded-Encrypted: i=1; AL+hErHP+mPW1oNrXaF0Q/lDmZfQlUJ9W6PpuaHS2KTO2Wce29BMsXK0kGwDIGb0xTyJ81G8OQ1cVjo0TZRxAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKyldap3M1bBg8Y00WfAQ0V40/4PbUVb7Ej51xTkoM3PEj7zLp
	KtDZal4mnZ+dWSBm2wpjiiez7HZjvKKFYHLJn5gEa85yiCvVGZusZlvT8BtNtZID
X-Gm-Gg: AZFdTZcGrYV4juBc9oMni6/St00voPwEI7b7nl7a5/L9LTnzLwMQNzR41vLuQraTEjD
	8G4MLD/n+JgJdX1yktXoOJAqSjzERLETAK1rbqlNgV5++bntF22h7eDxSOnhyxzJvtH8FCq8+ar
	bhVKnCjdccbVsk0eWQhqrpuvj8MEyLhDkfCLwn4BPJfLpSFMOGEUYekmiENGplMr7A3vIqOw6ip
	nMJgu+vHb34fiR9GckSvxVvgmr+q3sGc7SihG9aam2pVlfGYoFnVcTYLiUjkuNTTTksOpeTytzM
	BbxwxbYhv3o8BvRi7xj8iDdj46AeXkb4wMWXkuBhPcV+AMlbyI/c5o3YZqWDBjpAht6shIDg2fW
	igMFofIHkxp/y2SFbjmm0AeUzvvX6xF3eEC8Z4GfjEwKD4Gqq7vtdcV3wdlUJq9EJ3tDhEY3wyc
	4MnA9j2Ev6IJXkiL2Pqq2jnPzhMr5MM20OQAL2CLCvbgnEGQxKwbpIN3Bj8ujhPnJjs2EjTPTCz
	kjHgr81vD+weGG6gVPDsa9boJSUQc9tZ2cH4drAdwhNOUA2dyFEByrNi+TZHAAfWZuOfIzLkCoL
	9iZnq8HnDBYObgfKmU5ihlcd5mvEgeITzVZPoeCOED8uEYuLa6P07hZSfwGI1OlWx3Ygl25WquT
	unJu942e5OVTfw+7+Tmituw==
X-Received: by 2002:a05:6820:160e:b0:724:7e34:910c with SMTP id 006d021491bc7-73ac6583758mr19995373eaf.40.1798906644999;
        Sat, 02 Jan 2027 08:17:24 -0800 (PST)
Received: from [192.168.1.149] (174-20-107-34.mpls.qwest.net. [174.20.107.34])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm29371416eaf.8.2027.01.02.08.17.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 08:17:24 -0800 (PST)
Message-ID: <f405626d-55dc-4893-909c-910131d2fb94@gmail.com>
Date: Sat, 2 Jan 2027 10:17:21 -0600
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
Subject: [PATCH] media: i2c: imx208: Report the pixel array rate in the
 968x548 mode
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ping-Chung Chen <ping-chung.chen@intel.com>,
 Andy Yeh <andy.yeh@intel.com>, Tomasz Figa <tfiga@chromium.org>,
 Bingbu Cao <bingbu.cao@amd.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Mehdi Djait <mehdi.djait@linux.intel.com>
Content-Language: es-ES
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

From: Tim Helgeson <timrs2998@gmail.com>

V4L2_CID_PIXEL_RATE is derived from the link frequency. That gives the
rate on the CSI-2 bus, not the rate of the pixel array, which is what
the control stands for (Documentation/driver-api/media/tx-rx.rst). In
the 968x548 mode the controls then give a frame of 33.31 ms at the
default 569 lines, where the sensor delivers one every 16.655 ms:
frame durations and exposure times computed from them are twice the
real ones.

The pixel array is clocked the same in both modes. They share the
clock settings, which make the VT pixel clock 19.2 MHz / 2 * 80 / 10 =
76.8 MHz; the 153.6 MHz of the 1936x1096 mode, whose timing is right,
is two pixels per period. LINE_LENGTH_PCK counts periods of that
clock: 1124 in the 1936x1096 mode and 2248 in the 968x548 mode, which
is 2248 and 4496 pixels. The driver has 2248 for both.

Report the pixel array rate, calculated from the PLL settings, at both
link frequencies, and 4496 pixels per line in the 968x548 mode. HBLANK
changes from 1280 to 3528 there. The 1936x1096 mode and the register
writes do not change.

An AI coding assistant (Claude Code, model Claude Fable 5.2) found the
fault and wrote the change, its test and this description. The author
reviewed them; the tests ran on the author's Google Pixelbook Go.

Fixes: d953e3cb4adf ("media: imx208: Add imx208 camera sensor driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tim Helgeson <timrs2998@gmail.com>
---
How the constants came about. The first posted version had 1124 for
both link frequencies, the content of LINE_LENGTH_PCK in the
1936x1096 mode [1]. With the pixel rates of the driver that was right
for the 968x548 mode and gave the 1936x1096 mode an HBLANK of -812.
The second version has 2248 for both [2]; its changelog does not
mention the change. On the fifth version Sakari asked of the two
constants "Does this generally depend on the link frequency?" [3] and
the answer was "in a nutshell, yes" [4]. They stayed equal. The camera
configuration ChromeOS ships for the board uses the 1936x1096 mode
only [5], which may be why this went unseen.

[1] https://lore.kernel.org/linux-media/1531206936-31447-1-git-send-email-ping-chung.chen@intel.com/
[2] https://lore.kernel.org/linux-media/1532942799-25289-1-git-send-email-ping-chung.chen@intel.com/
[3] https://lore.kernel.org/linux-media/20180914114131.jqq737k3qug2tdff@paasikivi.fi.intel.com/
[4] https://lore.kernel.org/linux-media/CANEJEGsP7hYtpEVpJrDSjUML_Xja2kj4+oFb98S2ZXn8C+CLNw@mail.gmail.com/
[5] https://chromium.googlesource.com/chromiumos/overlays/board-overlays/+/7d77e5f894012e5a3fc5953053c380b6b00af328/overlay-atlas/media-libs/cros-camera-hal-configs-atlas/files/gcss/graph_settings_imx208.xml

The clock. Read from the sensor while streaming, the same in both
modes: 0x0305 = 2, 0x0306/7 = 80, 0x0303 = 1, 0x30a4 = 2, 0x0301 = 10
(also in 0x304e). Of these the driver writes 0x0305 and 0x0307. The
atomisp driver that was in staging computes the VT pixel clock of
this sensor from the same values (it takes the system clock divider
from 0x30a4, where 2 stands for 1) and names 0x304e VTPXCK_DIV:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/staging/media/atomisp/i2c/imx/imx.c?h=v4.14#n737
It reports that clock itself as the pixel rate, with a line of 2248
in all its modes. The 1936x1096 mode here has 1936 pixels in a line
of 1124 periods, so one pixel per period cannot describe it; the
driver's 153.6 MHz is two. I kept two for the 968x548 mode so that
the rate does not change with the mode. 76.8 MHz with a line of 2248
would give the same times there. The mode tables differ in 0x3050 (1
and 2, OPSYCK_DIV in atomisp); the measured line times are 1124 and
2248 periods of 76.8 MHz, so it does not change this clock. I have no
data sheet and do not know how the array is read when binning.

A smaller change gives the same times: leave the pixel rate at 38.4
MHz and set IMX208_PPL_96MHZ to 1124. It was tested the same way; say
if it is wanted instead, or first for stable. This one follows
Sakari's remark on imx471 that the control is the read rate of the
pixel array:
https://lore.kernel.org/linux-media/amhfibBuw6N0usWl@kekkonen.localdomain/

Tested on a Google Pixelbook Go (Amber Lake Y, IPU3, sensor INT3478)
with Fedora's kernel 7.3.10: its own module, then this change built as
a module from the v7.3.10 source (applies with an offset of one line;
W=1 and sparse give no warning from the file), then its own module
again.

With mode, vertical blanking and exposure set, 600 frames were
streamed on the ipu3-cio2 capture node with

  v4l2-ctl -d $VIDEO --verbose --stream-mmap=4 --stream-count=600

and the first 8 left out. The measured frame time is (last - first
buffer time stamp) / (last - first sequence number); no frame was
missed. From the controls it is (width + HBLANK) * (height + VBLANK) /
PIXEL_RATE, with the width and height of the format. In ms:

                     from the controls   measured
  mode       vblank  before   after      before    after
  1936x1096    42    16.655   16.655     16.6552   16.6552
  1936x1096  1180    33.310   33.310     33.3102   33.3103
  968x548      21    33.310   16.655     16.6552   16.6552
  968x548     590    66.620   33.310     33.3102   33.3102

When the mode goes 1936x1096, 968x548, 1936x1096, HBLANK is 312, 1280,
312 before and 312, 3528, 312 after, each with minimum and maximum
equal to the value. PIXEL_RATE is 153600000, 38400000, 153600000
before, in a range of 38400000 to 153600000, and 153600000 after, with
minimum and maximum equal to it. LINK_FREQ is unchanged (384 MHz,
96 MHz).

v4l2-compliance 1.32.0 -u on the sub-device, run in each of the two
modes: 45 of 46 tests pass before and after. The failing one is
VIDIOC_(UN)SUBSCRIBE_EVENT in every run; the driver has no event
support on the sub-device.

Not tested or not known: the link frequency on the bus (96 MHz is one
of the two the firmware lists for the sensor; ipu3-cio2 takes its
timing from LINK_FREQ only); other machines; a user-space program
that uses the corrected values. On this base the file was compiled
only (W=1, sparse and smatch give no message), not run.

My patch of 2026-12-19, "media: i2c: imx208: Update the exposure
range with the frame length", touches the same declarations in
imx208_set_pad_format():
https://lore.kernel.org/linux-media/35b67847-1c44-4769-bbcc-cb2692992cbc@gmail.com/
Each applies to next alone; the second of the two then fails in that
one hunk. The result has "int ret = 0;" and neither of the two s64
lines. This one is the fix, so I based it on next without the other,
and will send the other rebased once this is applied.

On the AI assistance: the assistant noticed the mismatch while reading
the driver, traced the history above, wrote the test script, the
change and this text, and ran the tests on my machine. I read the
change before sending.

 drivers/media/i2c/imx208.c | 62 ++++++++++++++++++--------------------
 1 file changed, 30 insertions(+), 32 deletions(-)

diff --git a/drivers/media/i2c/imx208.c b/drivers/media/i2c/imx208.c
index ea7d102..72a0845 100644
--- a/drivers/media/i2c/imx208.c
+++ b/drivers/media/i2c/imx208.c
@@ -28,9 +28,32 @@
 #define IMX208_VTS_BINNING_MIN		0x0230
 #define IMX208_VTS_MAX			0xffff
 
-/* HBLANK control - read only */
+/*
+ * PIXEL_RATE control - read only
+ *
+ * Both link frequencies use the same PLL settings. The VT pixel clock is
+ * EXT_CLK / PREPLLCK_DIV * PLL_MPY / VTPXCK_DIV = 76.8 MHz; the VT system
+ * clock divider is 1. A line of the 1936x1096 mode has 1936 pixels in 1124
+ * periods of that clock, so the pixel rate is taken as two pixels per
+ * period, for both modes.
+ */
+#define IMX208_EXT_CLK			19200000
+#define IMX208_PREPLLCK_DIV		2
+#define IMX208_PLL_MPY			80
+#define IMX208_VTPXCK_DIV		10	/* not written by the driver */
+#define IMX208_PIXEL_RATE \
+	(IMX208_EXT_CLK / IMX208_PREPLLCK_DIV * IMX208_PLL_MPY / \
+	 IMX208_VTPXCK_DIV * 2)
+
+/*
+ * HBLANK control - read only
+ *
+ * LINE_LENGTH_PCK counts periods of the VT pixel clock: 1124 in the
+ * 1936x1096 mode and 2248 in the 968x548 mode. At two pixels per period
+ * that is 2248 and 4496 pixels.
+ */
 #define IMX208_PPL_384MHZ		2248
-#define IMX208_PPL_96MHZ		2248
+#define IMX208_PPL_96MHZ		4496
 
 /* Exposure control */
 #define IMX208_REG_EXPOSURE		0x0202
@@ -110,8 +133,8 @@ struct imx208_mode {
 };
 
 static const struct imx208_reg pll_ctrl_reg[] = {
-	{0x0305, 0x02},
-	{0x0307, 0x50},
+	{0x0305, IMX208_PREPLLCK_DIV},
+	{0x0307, IMX208_PLL_MPY},
 	{0x303C, 0x3C},
 };
 
@@ -198,27 +221,11 @@ static const int imx208_test_pattern_val[] = {
 #define IMX208_LINK_FREQ_384MHZ		(384ULL * IMX208_MHZ)
 #define IMX208_LINK_FREQ_96MHZ		(96ULL * IMX208_MHZ)
 
-#define IMX208_DATA_RATE_DOUBLE		2
-#define IMX208_NUM_OF_LANES		2
-#define IMX208_PIXEL_BITS		10
-
 enum {
 	IMX208_LINK_FREQ_384MHZ_INDEX,
 	IMX208_LINK_FREQ_96MHZ_INDEX,
 };
 
-/*
- * pixel_rate = link_freq * data-rate * nr_of_lanes / bits_per_sample
- * data rate => double data rate; number of lanes => 2; bits per pixel => 10
- */
-static u64 link_freq_to_pixel_rate(u64 f)
-{
-	f *= IMX208_DATA_RATE_DOUBLE * IMX208_NUM_OF_LANES;
-	do_div(f, IMX208_PIXEL_BITS);
-
-	return f;
-}
-
 /* Menu items for LINK_FREQ V4L2 control */
 static const s64 link_freq_menu_items[] = {
 	[IMX208_LINK_FREQ_384MHZ_INDEX] = IMX208_LINK_FREQ_384MHZ,
@@ -583,8 +590,6 @@ static int imx208_set_pad_format(struct v4l2_subdev *sd,
 	s32 vblank_def;
 	s32 vblank_min;
 	s64 h_blank;
-	s64 pixel_rate;
-	s64 link_freq;
 
 	mutex_lock(&imx208->imx208_mx);
 
@@ -598,9 +603,6 @@ static int imx208_set_pad_format(struct v4l2_subdev *sd,
 	} else {
 		imx208->cur_mode = mode;
 		__v4l2_ctrl_s_ctrl(imx208->link_freq, mode->link_freq_index);
-		link_freq = link_freq_menu_items[mode->link_freq_index];
-		pixel_rate = link_freq_to_pixel_rate(link_freq);
-		__v4l2_ctrl_s_ctrl_int64(imx208->pixel_rate, pixel_rate);
 		/* Update limits and set FPS to default */
 		vblank_def = imx208->cur_mode->vts_def -
 			     imx208->cur_mode->height;
@@ -839,8 +841,6 @@ static int imx208_init_controls(struct imx208 *imx208)
 	s64 exposure_max;
 	s64 vblank_def;
 	s64 vblank_min;
-	s64 pixel_rate_min;
-	s64 pixel_rate_max;
 	int ret;
 
 	ret = v4l2_ctrl_handler_init(ctrl_hdlr, 8);
@@ -859,14 +859,12 @@ static int imx208_init_controls(struct imx208 *imx208)
 	if (imx208->link_freq)
 		imx208->link_freq->flags |= V4L2_CTRL_FLAG_READ_ONLY;
 
-	pixel_rate_max = link_freq_to_pixel_rate(link_freq_menu_items[0]);
-	pixel_rate_min =
-		link_freq_to_pixel_rate(link_freq_menu_items[ARRAY_SIZE(link_freq_menu_items) - 1]);
 	/* By default, PIXEL_RATE is read only */
 	imx208->pixel_rate = v4l2_ctrl_new_std(ctrl_hdlr, &imx208_ctrl_ops,
 					       V4L2_CID_PIXEL_RATE,
-					       pixel_rate_min, pixel_rate_max,
-					       1, pixel_rate_max);
+					       IMX208_PIXEL_RATE,
+					       IMX208_PIXEL_RATE, 1,
+					       IMX208_PIXEL_RATE);
 
 	vblank_def = imx208->cur_mode->vts_def - imx208->cur_mode->height;
 	vblank_min = imx208->cur_mode->vts_min - imx208->cur_mode->height;
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.55.0.windows.3

