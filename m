Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252610;
	b=EDubPNTLzSH1qs9o0FtdzNHUnhZAv/Ro9HTGRP9IMPoeiNoj7oB8/loTQ5BofOG91k8Y
	 HKEPjCAl9beykViql0GZ20+OmQCzfORiezjiwm6A0q2yVnMmhMH1ZKZ0j00aVzXahsGmh
	 w5naRJwj7nKfCwIwdreps6qOe3+XeDzR2fiXa6TJaGyUDkExohcfTy03bvMiBmOFwm6We
	 rzNgDSR8v1e5aO+hJk/JBA7QCx/X+VZwP561y5XPQNVTIA6OQNo9fiKFYGbUiwOtU7O/3
	 oUD0Vj+Gln2fuSgklT9wuFnIKGfKx0M/b2b7p/qzczAWzbBvM2EXp/J7FpZZNB3MmUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qt6FpgVhtq8bWY4WaFvek0WId5PZ3GtllPvitMx419E=;
	b=dEGyuSyc/hBx5WdDO3lsJ05x8Ld5RMiOADJPzp036vPXfsF05JROOv7XWY9dTBQEueae
	 4Mbrn9u0iB1lZhPtNfxKwUKeeOCFq+n/cCK7Tzo4ozVif9xF0E50WwmwOcyN1ZFQ5t+Ze
	 HRImjz83JY0MTZErBqesgVWYJfz074UjA8O5Oq79xeB/EhEazeEwnbrTnoXJciC4OTSES
	 4cdVwLBCvI7RKzuwrZZlO3H7t5l276NNIKn5Xwhn0ohnySkjEW1VE8BMYoYKP0JMQtMIT
	 GEWCDCdgF6jCg7kpJOEkjtfDOb12eF1vrQ+aWlPIhloq1oUNqIA/wWQQm3cWSLZeJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWx4CeQ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48587606A68A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 23:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48587606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWx4CeQ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso185130f8f.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 15:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252609; x=1796857409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qt6FpgVhtq8bWY4WaFvek0WId5PZ3GtllPvitMx419E=;
        b=RnWx4CeQQIrJJ8biiei3cF4Cb6HeAiOqwdvURFOshL/36q7khLRlr1v6f0BVZHqflT
         OilQ+dh9x29vRD4QgSqimX7ly+n79P8Nz7Z3+Q8JJJ3wQgRS3x/GAUzmMJZVJrk0StRI
         e4vnOMHaIa7nRvf2C9kSFsxa65Pl+BRRvcqHkHZrH50v7JdSHlR5EHWRW1jDUIvBIlf+
         lSKK7QA8xsTQ1yLZzlnDl1qJXjXPIz28s3hrHa4BR7uVfGvBwFzpi6iMiBrh0aZcWpQR
         wel5/QAsJxNvgBRZ+CaNfoQ9ixT1nQyaWX1LwnLSSLH7mXMT02GVZJo5bIHjk/mUKns7
         Z1tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252609; x=1796857409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qt6FpgVhtq8bWY4WaFvek0WId5PZ3GtllPvitMx419E=;
        b=XHzvzww0pFxyWR5sQo/b7p0muaii5CwNtl9wqKs8LDKEpQ4icppHx0mGhz1IOCdHID
         bLKY6932ngQBiamH/IB9mRuNB7REpietXlfT/aBThhWTuV2BNMGglBSdSoBYPAigo9oE
         9eJhP2MTV9nRpSNnHmPyEWPPg26XPIsmV82CQaDvngtNS6ytXSAKw1UZdZTJMu76NH5o
         qvWzFfHSAR9LuTR2EQdMPqO3ZRr52zxC4jb+2AxoFGzFxDJpv3WocXM8Lf+QLbI+g38J
         S/W4+KPcoCkEMEIWlLWiCBhcuv/ZruIlPKDtTgCewmUEa4MCOfGIeQ9aogOwpq9O3nmq
         pGew==
X-Gm-Message-State: APuU4Z9BDD+f6I7E7yiFCa7bUNa+bx1xkA4JefVSkQXHJ2oqqbKUfEVj
	6/sMN7LFdFJT8GTqkGejafOKWl/+Fjfh7mZkA9VzNawh+ZkWaFzTy5tH
X-Gm-Gg: AZFdTZclSvx7L+hTv77AYD3A4GFUp4Kz3wZExsGLHhlLtvGOtFGNi/ff1uAHHiv3cUH
	ivdKpEfB4+lyzeN/MPinwTcogdgvrRxSLQ7feyHztTTpNcJHyUCekFQ7h718b+r0osvo9N8cnO0
	2vQubaWKEqQSpTOj/M6ipoSRtEJuKWxPU5a+iz5qtc7cqi9FGvGoqQ1XTQzt1o0TpN3DDR/bH0A
	CPEle9u2Tjqvfsp9U85RAorbtVee8QMsSXvXtBE4fPOoDB5kJ6I9AlLBsXMRqu6k8srH7nmYMZy
	hWhcCW+C1PrJOoUs/dkxaGuxjiYvtuV3Jdnbef47p0wx0RJVRmMf9fgDYr6q/2V2ZRo9ori+MhV
	E6yejQiXlp3pgOWkBBqZchnT1gifC4TYSPTnpjZBs6o0/qj9P7UBNsGu/4a/70j5kx5mjo9oouJ
	jDLatTVsaL2CXT6bxwGeahkmyEfrPGVHFVTRSBR+pPDnOGXwuLVbLSi88tT3Vzi6NSJRulDQKWd
	WnHTx6CfNOYZQMUKVoKye1v0u5vzCwP/rvhUK76jF47xMJ4DnLCt8lw9lnKncXuj5HRRUgchCSU
	dWA75C0RWmN/duGVjz0w71pyd9sGJsl186Fz0CMz
X-Received: by 2002:a5d:5955:0:b0:493:72f7:1d5b with SMTP id ffacd0b85a97d-4cf4c994b17mr220536f8f.29.1796252608615;
        Wed, 02 Dec 2026 15:03:28 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:28 -0800 (PST)
From: Gianluca Boiano <morf3089@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	stable@vger.kernel.org,
	Gianluca Boiano <morf3089@gmail.com>
Subject: [PATCH v2 1/5] media: qcom: camss: Don't stream sub-devices upstream of the sensor
Date: Thu,  3 Dec 2026 00:02:58 +0100
Message-ID: <26622f24a0976cffcba708f78dff43c5e733554c.1796251498.git.morf3089@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796251498.git.morf3089@gmail.com>
References: <cover.1796251498.git.morf3089@gmail.com>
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

video_start_streaming() and video_stop_streaming() walk the media
pipeline from the video node upstream and call s_stream on every
sub-device they find, including every sub-device behind the one that is
linked to the CSIPHY. That is fine for a sensor that is a single
sub-device, but a sensor that consists of several sub-devices gets
s_stream called on each of them, not just on the one that is linked to
the CSIPHY.

The MIPI CCS driver is such a sensor: it exposes a pixel array, a binner
and a scaler sub-device, and the scaler (or the binner when there is no
scaler) is the one linked to the CSIPHY. Streaming is started by that
sub-device and covers the whole sensor. Calling s_stream also on the
binner and on the pixel array is at best redundant and, as the CCS
enable_streams operation only accepts the sensor's source pad, makes the
pixel array fail with -EINVAL, so streaming cannot be started.

This is not specific to CCS. Other drivers that have a sensor on one end
of a pipeline, e.g. ipu3-cio2, rkisp1, ti-cal, ipu6 and rcar-vin, start
only the sub-device that is directly connected to them and leave
propagating the start request upstream to that sub-device.

Do the same in CAMSS: after the first sub-device that is not part of CAMSS
(i.e. the one that was bound by the async notifier, which is the one whose
host private data points to the CSIPHY), stop walking the pipeline.

Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/platform/qcom/camss/camss-video.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 0852eb6f1..93fb9b933 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -284,6 +284,14 @@ static int video_start_streaming(struct vb2_queue *q, unsigned int count)
 		ret = v4l2_subdev_call(subdev, video, s_stream, 1);
 		if (ret < 0 && ret != -ENOIOCTLCMD)
 			goto error;
+
+		/*
+		 * Only the sub-device bound to CAMSS has host private data set
+		 * (to the CSIPHY). It is responsible for starting whatever is
+		 * upstream of it, e.g. the other sub-devices of a CCS sensor.
+		 */
+		if (v4l2_get_subdev_hostdata(subdev))
+			break;
 	}
 
 	return 0;
@@ -325,6 +333,9 @@ static void video_stop_streaming(struct vb2_queue *q)
 			dev_err(video->camss->dev, "Video pipeline stop failed: %d\n", ret);
 			return;
 		}
+
+		if (v4l2_get_subdev_hostdata(subdev))
+			break;
 	}
 
 	video_device_pipeline_stop(vdev);
-- 
2.56.1

