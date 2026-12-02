Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252612;
	b=CQBsOGjHsNWFcqcyd3JQBTG6S7+tqQKIOe+lu6wDBFo9WhGZZB2LL1zy9Y9jjWyx3kdb
	 M4Ir92EBrGlEDsyhkr5Bk6ekBJeTcKehopDmw4cq9/3TAqlhVE8VsuXKRzKLAlb10wCk2
	 3ylsH+d/AisqChztkzwO8edMYLypNcn1uCgiepIXL9FN7By2Dma2o/crn5s/jgK0O9B0j
	 aO878ytTGfhg5MtCAx8ocHwQZmI8qW5gKgKvPRZ5WKt0Jj42fj8wDvgkkC+f2bzDkR9Bj
	 pimBlm9nb0SzGLD6pu9QN7jCxXNK1utpYBpSWTwUD303+cljesBSH0dF1MpadL32kjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
	b=1H8VA+QXfcksb8CFdom8ZomrS3Pk0muXH3tlJxi/f2Emy8F5Z7sMe3x+MTtvsRSufsFU
	 hVg9skX47mxN/RkdeIsTRwnHr/y/oMAAmljl8vYqFDSbdXCG/iPNifN6jPzLXPcbleURn
	 706HxmMMAMjvVVXfIGqAiLwO5eyVpme99gRlMwjTNfUcLn/nCBZ9KEy/1vEg9sNhrf9r4
	 dmo3MBilBkRXuz+ciuslXdhnZix7BLVLJIY+4TzGtF22rvj1XqKSHjHxOq7BfZqOTCbkD
	 VfrT5YP3Y+VKD4bf+OOBUZud8XqhXoYi4d3pW679AvdQaoSo+CHTB1p55LnsWzbDO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lczwm7Su;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF91D606A68C
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 23:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF91D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lczwm7Su
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a42b34e930so12165450f8f.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 15:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252610; x=1796857410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
        b=lczwm7SuXNadfUdelGgzz+VCkBdL0jHgTH5NKAm5/9NKdvvjxS2+T6E4epHt2IRLPh
         iRFFAcKMtyVB6hY4MGLIw5itTN/I8jIc1xFWr3onrMUfi3en/fYueEeHu6aREZtgRNeb
         1c0xhBWnWykCscbl+cu47zinBynhjqJ1awcYAE0ICGaFlbGcAd+EaNerEPVIrRKX7Hr3
         9YLjRtSx0CFLUNvcWSb0b5R+jMvc7K7pRqhrEXCishLuot4kkFPV6V6wgw08vtyI6EMY
         ntOHbQnlRnsExuItRyj6sCYqIWfMLJp8FG/TlsyJgvaYIOUA3w2xM+1ExNo3kvgA+78d
         PG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252610; x=1796857410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
        b=WxG++IqNFwV9IJVtyGNwjACGPWjQuUP21mWUbKoVRemSstQoh13AGzawmrqyWaWWb1
         qpkfIvQjEnLe5kesSqff058hm8HjE0PP3ZG4qd8EJ0j1tAtTKE/cbpGPPhBIw/VtWnjZ
         5U9BtSr4Cq4ZOpjYYRxk460fsZsfB+YADENRv05RX2hPFqzlME98H93UJAsJ7gMYuWJV
         mYWenKH21VOJw6Qg353/FhLaA3+YYbVJMFFqmM6Lji4Ovvdcimp2WWB0iItOFVI12nkm
         ABkxTCyr5XdI983+4/U67BNKEhktp/dPS2WAOkYAP3HSm/ZAczNu+87rBvbds+Ks+FDI
         8sXg==
X-Gm-Message-State: APuU4Z/ZxvWAQdwN/FW0nqP5mY232+2vYAfhyO/MLWumiovwFkwuGGnR
	EdQoAsNgWEv85IFuFfMdwyzdeUQ8CMZ4aB+yPcxKUzed5wJjPvtks12q
X-Gm-Gg: AZFdTZeG+mlUqBUb/Zg3lneZGbVHQKtgsukGK2lCmMRYMTS8/W8WtO2qr12gW7qncRZ
	jbXRCbJFzsjfVu/1UfgbL8dtcP3bqsjuYgFilfTSEi6AV/wCV0097S1GGYybpbQ69RQ9X22xkju
	OL++cW5KJEkMooqZjxqkgJitC28sPxMSKXVb8OzRy9A4mKq+Mg/CmkPSGkGgBpuQXbRSV3vVWVB
	4fQi9dY57dkrpm+J36EczHVbiBuFoVn7VU0wDB5Uv5MkTLr7aCTLLjvJsvRO6CEU9W1d2fOWPzd
	rjZWwUtorbj09NekAgPahnS8UXlw5dRS7TQJgczHC8dGOydGI6cfJ+h1W163RgRHRIqN+dLY/OW
	FeyEXB9OEDPF5jtkIjfHgNCEf43I2eL2Im/3e4f9/xtSt2o0SRRcOIoXzce5xs4ZNdHfihbFC8E
	w5hkfZkuC/NP7AQ8qCqJVyS/FN+rcUa/7RT7zUfKRhHj6iQTFWoFcNc5VwS0VRRTby8M8Pc1QGn
	yHeTHr1HKE3D/Y1qKy3i5mSjxdSOSX3LNMVICTAQ7yy7tccRkeen6+DrhZn9WSgdsx3+13yvz1h
	1HeKgjY/aQhD/aVMiwZcJ81k9CSqKVOeHx8LSAaw6MBDJFBhK9BoCz9A9cOurA==
X-Received: by 2002:a05:6000:2506:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4abb47b0f64mr95538215f8f.37.1796252610257;
        Wed, 02 Dec 2026 15:03:30 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:29 -0800 (PST)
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
Subject: [PATCH v2 2/5] media: qcom: camss: Look up link frequency from the sub-device on the CSI-2 link
Date: Thu,  3 Dec 2026 00:02:59 +0100
Message-ID: <5d19d927b932406078059b4365a796e1c49f141c.1796251498.git.morf3089@gmail.com>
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

camss_find_sensor_pad() returns the pad of the first sub-device found
upstream of the CSIPHY that has the MEDIA_ENT_F_CAM_SENSOR function. This
is the pixel array for a sensor that consists of several sub-devices, such
as a MIPI CCS one, and the link frequency and the pixel rate are then
looked up from the controls of the pixel array.

The pixel array does not have a link frequency control, and the pixel rate
it has is the rate at which pixels are read out from the array, not the
one on the CSI-2 bus. The link frequency used for the CSIPHY clock and
the settle count and the pixel clock used for the VFE clock rate are then
derived from the wrong rate. On Sony IMX376 that is 800 MHz instead of
400 MHz at a 500 MHz link frequency, and the kernel warns:

  v4l2_get_link_freq_ctrl: Link frequency estimated using pixel rate:
  result might be inaccurate

The controls describing the CSI-2 bus (V4L2_CID_LINK_FREQ and the CSI-2
V4L2_CID_PIXEL_RATE) are those of the sub-device that transmits on the
bus, i.e. the one that CAMSS has bound. Return the pad of that sub-device
instead, as the other CSI-2 receiver drivers do.

For a sensor consisting of a single sub-device the result is the same.

Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/platform/qcom/camss/camss.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index c54185c93..cf86bf04d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4513,6 +4513,10 @@ void camss_disable_clocks(int nclocks, struct camss_clock *clock)
  * camss_find_sensor_pad - Find the media pad via which the sensor is linked
  * @entity: Media entity to start searching from
  *
+ * The sensor pad is the source pad of the sub-device bound to CAMSS, i.e. the
+ * one that transmits on the CSI-2 bus. For a sensor made of several sub-devices
+ * this is not necessarily the pad of the pixel array.
+ *
  * Return a pointer to sensor media pad or NULL if not found
  */
 struct media_pad *camss_find_sensor_pad(struct media_entity *entity)
@@ -4530,7 +4534,7 @@ struct media_pad *camss_find_sensor_pad(struct media_entity *entity)
 
 		entity = pad->entity;
 
-		if (entity->function == MEDIA_ENT_F_CAM_SENSOR)
+		if (v4l2_get_subdev_hostdata(media_entity_to_v4l2_subdev(entity)))
 			return pad;
 	}
 }
-- 
2.56.1

