Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903895;
	b=Hz1T/5DO6cudsvac8v1egNVaRgNWAg4swGj/xZozfwDKOZKgwNPJ7O7RXjcJDYABWL/y
	 pzwb3vqpu6OQGrDBL8qEJDVF7jtIN/oobJL9GxQaJl+jimyvmDIfC+GFjj7kJOP7j/4Z9
	 DVsc5hAWhIadVpCdVGbUlTNR6WkLhk4pyJQFgix/JkkfG+R1mIIBHnf5PbcPYCckv8Yes
	 1HPyoLbzeiquDcdX8lRAyppEMlKGlAVlp4QwhxGY9Wux4cb4t7wbA+xCi7k6Ymzwz6zU/
	 jgEnkOJUYr+hb+KN5oh+qoNwxtPMPir7SKfClJv+RNh5G8IM0LBQLpOzvC5kAa+harg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7vEZGdJ3YKBOvTAHUrObU0IATVNK+AfDtOWFDOWed3s=;
	b=LH88jeOpIV2S0mEXugM4TI3F95ZeKoPSXXU48BuiE0IYOcMs+imaoz/+9CzDgOiopfyR
	 6Tdg1bsRjGTR0H7LQNE4qUClzrxpC3NR7uwnoXVLi2TTNC3mABEkgCewmi29ycOTIwoVc
	 mvxCD0tfL/MMp5PG+KCf/b0MuswHmixqcbUkPh/U93LKdTyIfB5O7VE9rxHR8hu++Mkgb
	 w68KbGTVuhhXsMeWZEVdaKPBweLJz2M7UuEGGbqP14zVh63bKnL2GGExFYtG2Sdqvlm6i
	 9pFz8LZJg8ST+rPTcd8TSCjT3UOgHqeKj6iyBJW1mNcSff2PU67eX2xML1zPh/ZpmxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1CvF7rn;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0198606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 01:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0198606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1CvF7rn
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-582f369f7fcso154387b6e.2
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 17:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797903893; x=1798508693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7vEZGdJ3YKBOvTAHUrObU0IATVNK+AfDtOWFDOWed3s=;
        b=S1CvF7rnFqLgv5Fzv9YuyZ4q9gsDVyzN+4yf9+GQj/u3YKO2L6gw+SN4K3+NmmZCDx
         DkxNhtZ91yYuX08TegbEQ4YglTbTerhlfLTmgnnhe+G5BnGCGyomuoa/1NhRwjI8nyhO
         XaqTrxa/vyRzM8EEDBSW9U9Oqcb01jXCyRZqlho3QC3DCL7prCo8MT53A43ZuSIt231p
         lNscvrgjwJANpIqS14urbnwio9v1qjV5uywqeOWVlMW4/dNQ3A+Si5PJ9LZg3zv2mGbN
         pbh8l1Wfha6phh7kTnrShwBmiLt9h/9QLe2qDH8FwCF5BPnJSRVn4oLlL0PZ5+Tc/CZo
         +bWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797903893; x=1798508693;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7vEZGdJ3YKBOvTAHUrObU0IATVNK+AfDtOWFDOWed3s=;
        b=QjDkmDxwTRaXQazrGlTrJanliuX+Cq1p6lc6h6gbV146sbjfuVm8jTrw/X5gUIfbVM
         LwvNWcS6+W1TjAebwHrinJH4ca/147bleoKK2521BOGE4vV3kPeVlDRdFzIRq1i/EL3D
         fjpifd0jXaLtmMctgzHBvGakPGEdb0MOA6d6S57jkQXNzpCZNj+uxdx3tFFEajm1O9mf
         rpCvqr/rHLQ/m9ojzm5xpXq2RRpVVso4Qfr/A7C/3T3mUsBUzbdnMeXLjc9HSNZeNrCe
         zH5aHzxVhfn5QQ2tQcryQFcWosRXOlHUHHrZqW/IgiZosOejnqRU0csWb+fvLU/yHjNd
         x3mA==
X-Gm-Message-State: AB4q+uEacFoY5KfcjUMp+oVUtuaOB2EW5y02Mxqn5XY2Iw2UmcupRZOZ
	w3+a7UQ7+37rjVhl4n8Jvd9yygzMvVnGgSI7S91XZJWFM1VGpJvXwamf
X-Gm-Gg: AZFdTZeCE/hEhUuJOLO/bkHlSq1uI7JVzQtfqehi1pmVNw1aMxccVPRcgRDot+z5UbV
	WdJwfGBBaeUzX+vEWwwJ/emsKwu8XU8fF7obYUxqrqeuWM17zWtuKKUt35i8Fon4uuctMHPk6Q0
	RHH+oS1n9XRnlxW/VUAzQR1FTl2eN/k6QgeHioMeYpDAhyJ+z3LqSwJQw7wF3el4+PXp56XRhri
	R6TEEVa4JquVNDAG7wSxdBp28KsUUtiCuVVl+4YgxuKEhOXOrfEOZofV+0c/YgQk2x43mwJ8GyZ
	jbf3+8WocKVpMu+MpTGuXcLaIBUe30ojM8IZ50Tm/5wRu1N1fzz5YU3xiXalj6uhQIt6IH2ocBG
	rfy/jCk/vj6pM7W4Sw08FgJIROSsl1hU1cFWLYJlrbLlVLTbj19Bb07pk7V0juNaSGPzT2qx9ZD
	Y5WbzGMLwHPY0NOrd5Z3rqhLVqW4CpsdrpPmUyOZLzAx87idd26iv5G+o3P0MbjCUbScJIvg+re
	zUaUiyXb8kR4jt8iarSnw2RGcTKq/iCaaqBpUjKxoApbA+QvjRNtNtExObe/6BXTU6GvgRQfszX
	lbGF+z/Rt+phQLVmL3xN38SC9zKqY5XZ0fcIBsglmlvwwB3bNVd8HiGQQoFRhsv7RDSARmtaKtp
	XzuyRomoBPaASRmFIMb4QZtqolA==
X-Received: by 2002:a05:6808:30a8:b0:580:3c18:ff19 with SMTP id 5614622812f47-589a451e398mr496419b6e.24.1797903893457;
        Mon, 21 Dec 2026 17:44:53 -0800 (PST)
Received: from localhost (72-8-80-131.grt01-oa11.grt.ne.allofiber.net. [72.8.80.131])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512097ae65asm8379704fac.6.2026.12.21.17.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:44:53 -0800 (PST)
From: James Thomas <jamesrocks311@gmail.com>
To: Nas Chung <nas.chung@chipsnmedia.com>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [PATCH] media: chips-media: wave5: Limit the decoder to 31 capture
 buffers
Date: Tue, 22 Dec 2026 01:44:52 +0000
Message-ID: <20261222014452.254843-1-jamesrocks311@gmail.com>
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
Content-Transfer-Encoding: 7bit

VIDIOC_REQBUFS gives an application up to 32 capture buffers, the default
limit of videobuf2. If all of them are queued when decoding starts,
wave5_vpu_dec_register_frame_buffer_ex() refuses them, because it only
takes fewer than WAVE5_MAX_FBS (32). No picture is ever decoded:

  vdec 130a0000.video-codec: Framebuffer preparation, fail: -22

This happens for example with

  ffmpeg -c:v h264_v4l2m2m -num_capture_buffers 32 -i in.mp4 -f null -

Chips&Media's own API has the same limit of 31 frame buffers
(MAX_FRAMEBUFFER_COUNT), so keep the check and don't hand out more buffers
than that. vb2_queue.max_num_buffers can't be used for it, since videobuf2
doesn't accept a value below 32 there.

Tested on a StarFive VisionFive 2 (JH7110, Wave511 decoder), with patches
for that chip that are not upstream yet: with 32 buffers requested, ffmpeg
got 0 of 90 frames before and all 90 after.

The problem was found and this patch was prepared with the help of
Claude (AI).

Fixes: 9707a6254a8a ("media: chips-media: wave5: Add the v4l2 layer")
Signed-off-by: James Thomas <jamesrocks311@gmail.com>
---
I could only test this on the Wave511 of the JH7110, not on a Wave521C, so
a test on TI hardware would be very welcome.

With 1, 16 and 31 buffers requested, the first 60 decoded pictures are the
same before and after the patch. v4l2-compliance 1.26.1 gives the same result
before and after (without streaming tests):

Total for wave5-dec device /dev/video0: 46, Succeeded: 46, Failed: 0, Warnings: 2

 drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index 86bc36e..d49b71d 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -986,8 +986,9 @@ static int wave5_vpu_dec_queue_setup(struct vb2_queue *q, unsigned int *num_buff
 		sizes[0] = inst_format.plane_fmt[0].sizeimage;
 		dev_dbg(inst->dev->dev, "%s: size[0]: %u\n", __func__, sizes[0]);
 	} else if (q->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE) {
-		if (*num_buffers < inst->fbc_buf_count)
-			*num_buffers = inst->fbc_buf_count;
+		/* wave5_vpu_dec_register_frame_buffer_ex() takes no more */
+		*num_buffers = min(max(*num_buffers, inst->fbc_buf_count),
+				   WAVE5_MAX_FBS - 1);
 
 		for (i = 0; i < *num_planes; i++) {
 			sizes[i] = inst_format.plane_fmt[i].sizeimage;

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.43.0

