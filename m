Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252614;
	b=hyqOq37miY2WfCTosc7N6HXgZBz3bxAcyaRrx86VPT6L99ZF4cyH0IceFvLK7yxIPoLf
	 tO4cZYI/bDXrE5AdFokGPCkl5BWWYEZ8yLthTg6CUfv//6RWApnUVE5gZj7PW0TUWzM6+
	 TlsxWlBcMswW3Ft4kTtD4OrKQHbEFtFFdK/f1d7UAD4k6/US4p8ZBNZLmYWnDxfcpxf4E
	 QhFgBMS1bpCU6DwJVmudZJXILJ56v3tQTxwnxSp1uJwephtwy6mBM8CzoCF7ChPIFYv5X
	 uCC/OEK1I650icBSz+3OF5eKG6IAgfVtvCdS/DE1A2QnKnpEerodqurTl13bH78tIKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
	b=VG2BYsJLjrxZbzkEPHii0zZNgUb/obzmZTgjzKuQjrLWtAAg5tVyvIsIo9Dl3FyIiQoL
	 dxD317yUJ9gYtV+JLoIF/YoivOvqdVaAR8HoB5zAXzZ8WviJbrUuTs/iniEkX1m/hnHOW
	 THd9z034wZ+ar6CGjoC7N84rbCYT1g0WJY8rA1Xn0/o/+tXGfhFZ3tGg2fP8xQ0BKjyxG
	 z8Cn199VZSDRaLo8SKdff4+7+J+ppsg6QN/RafwItSk2z6CDLMs1/OQufSby43a5qumkc
	 bytU+TQAUJGkuHOvyFrDhze4vlg37xOdNYtBud5Wvd/lTC3upOVAP1nfvvpAkXspOGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JidamSwU;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAFF606A6A3
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 23:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAFF606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JidamSwU
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so12228956f8f.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 15:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252612; x=1796857412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
        b=JidamSwUw772kmTr10ZjW9ksikTNlLW/mka9GINWlPL2+Y1t5tjojtFCh810lUsrBm
         yvC/nJfWn3rNlg9JRWiJmZ6/sI8MoV0gJqa06nPaTPCKjyaj6rGrhtbt/o8QoXwpZqav
         zCIdhLQWmEM9/clc9Oyc0svB4OpdrA0hdUrW2pQDuPCK/rUbkUByrgW0n0/mvbqs0KmJ
         fr/y04Xuf6tyhkfBT7XgSxVpRTENMGS5rD/ri8B4SiOhtYiwXGjBp206BSY/hCU3YI5c
         5SyX1F7cN8ZF2548DOe2zyhc3SaiAr1+N1ePronRXCGEHjOpa7+N/FSwMFDN2UEVzkvR
         6skg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252612; x=1796857412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
        b=vvwaMBZAvvww3tX4P6FrADWfXfm6r1TJ2Dyk6dRnfZMWB/MJeIfWowneB/zD3BTJac
         eExxu/CoG0E7DJrxNjjPnL1uYRgUCmUGPgCaFiupnFAwXP0W2A0Vn067VshwWTwennxj
         p9EUEdmRPkoKlk2U6Eou8lPcQONvlTivKNRpFi1OHsZz2GA1Q5CbMvbgCrRT96F/KKb6
         gMD6z/JCY1nh2wkCPmbtURsZPdwBNn0aAuw/XkugiumGDdYwi6h4mAc8dBvUmEpkCIdX
         NnUe1QW9kof+1iB4joj1yxUBk2VWNNDRYUK/iHw/LUefOXD7udFWzau1l/6E8r5X1Zp3
         T5UQ==
X-Gm-Message-State: APuU4Z/mGhGKF+ftMcBDYZK+u/gApiSUXDQWN/v29FfN0hsFsgWo19AI
	Yg/MZ6A/60ps/h1YEN+1kBXYbuq0iqxpswCMJ5+n7rOsrlNNisnxdNX8
X-Gm-Gg: AZFdTZeguFvZpzH1L2PFqetxHspOMu8mMTQU15X/a/7ONg67+Z+1SpDvl6PsUaSdh97
	kqZTFHQsOAkeCxRg8S7GxJf7nHzIQ8vYgI9GSTNXkN38L3QnHkK/z5PjpUPOnfCNbOkHRpEHOPm
	/07Z7cL/MolaV9qFbLm52eolCdwskgu1ZwsQ5geGH64V7RN7+eupwrrfQ9GujGIIkh84zmDWH0+
	+u4kmOm21a9zkUPEBqBtanHLEXWpUlOMZ5eKkCYMaHbFxqJAcAVhcVnAD18M6+FNUAKFlskWyoS
	3lZabRmBHBT8/eCbXmKQlh38d1RShknopzK/PeCIMo7lqOuQP/VojZ94sJEWwiu3TSMS/oIqxmY
	DD3L4mf+bA/rOvB1LoEboLu9ZjPLrFxmXAUoGvniIZeV0tMwkAyiBLtzMLcUIHERI3TPI5UIIbE
	NX3IFlaMb88dVAi3o45z9sFctK4Lfydap1ax4jgVIYtedXi36CeOo4kayLRH1ZC7NXv4u8WOQxT
	9TvsFhhctjC9Yr5y/mYFNDO3ZQgDdbgsfEy68cTXm5oEmFwIm4125gKJaJrrVLgNmtLzFS9yavC
	hPN/oVKcmD/b40KjwA8fW6Xs5gRthggnASlh/nv7IAYYZgg26Cb23Zgdq1eaTw==
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr63497820f8f.23.1796252611894;
        Wed, 02 Dec 2026 15:03:31 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:31 -0800 (PST)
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
Subject: [PATCH v2 3/5] media: ccs: Store the format set on a sink pad
Date: Thu,  3 Dec 2026 00:03:00 +0100
Message-ID: <affa20f865cd641d8fb38a72762594360f487ab3.1796251498.git.morf3089@gmail.com>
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

Setting the format on the sink pad of the binner or the scaler only
updated the crop and compose rectangles of the sub-device and its source
pad, the format itself was never stored in the sub-device state. Reading
the format back returned the one set up by ccs_init_state(), i.e. the
size of the pixel array, and the selection rectangles, which depend on
the size of the sink pad format, were bounded by it.

Link validation then fails with -EPIPE for any readout mode that does not
output the full pixel array: the scaler's sink pad format is the pixel
array size whereas the binner's source pad format is the binned size, and
there is no way to make the two match from user space since setting the
sink format has no effect.

Before the sub-device active state was used, the active sink format was
stored in struct ccs_subdev (sink_fmt) in ccs_set_format(). The switch to
the sub-device state dropped storing it. Store it in the state again.

Fixes: d8bca3ed1d70 ("media: ccs: Use sub-device active state")
Cc: stable@vger.kernel.org
Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/i2c/ccs/ccs-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/i2c/ccs/ccs-core.c b/drivers/media/i2c/ccs/ccs-core.c
index 1cc435085..a4af27de5 100644
--- a/drivers/media/i2c/ccs/ccs-core.c
+++ b/drivers/media/i2c/ccs/ccs-core.c
@@ -2275,6 +2275,9 @@ static int ccs_set_format(struct v4l2_subdev *subdev,
 		      CCS_LIM(sensor, MIN_Y_OUTPUT_SIZE),
 		      CCS_LIM(sensor, MAX_Y_OUTPUT_SIZE));
 
+	*v4l2_subdev_state_get_format(sd_state, ssd->sink_pad,
+				      CCS_STREAM_PIXEL) = fmt->format;
+
 	crop = v4l2_subdev_state_get_crop(sd_state, ssd->sink_pad,
 					  CCS_STREAM_PIXEL);
 
-- 
2.56.1

