Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442708;
	b=E+umCeEHzM7T8AxP6aVnDGKidzxQkLzQPGA24GVFLTQNf4fGOxZCt19w1BurJH6Xki1b
	 OTe+6IU1OZp3cASJX56rpu3qT51KJkZg4Z2Y0g/4v26GQiO8Qwvu505ofQg0Mo3Cr7Q+e
	 SfpjljVK8UUA6Im5Xb8OGMhhnkmjIa3YZJaLQJIr/Iw4wgcnt4tPWNWFC+KSYq3VzPEzu
	 JYxTdgatCx5NpPMFZKyZjjiH1/SfPAYtwfW1CyUyQFXnfDlk+Txxb/WcjWOdoAR/inyUl
	 FbJyEZxfy2pgYMWGuVQx71oLBbs9NAU++462bOQ2JWrZ/w42Np6D/uB8g1L+JLCr1Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lNfUIhJQMtzW70Z3Daf95ESTmLEu6oVzGEUqF0y80cI=;
	b=pu0KF5yOdVGmukAu0znu6sSt0MsRldVHyEvn/higCnNriJOpEFrmY8R8CvrgIB5iBlvY
	 3IWwM48jL/+/4NzqXuZck6xr4OaCF5weTpQekYhSmm4Ww6mVbOxy4bS5V4OmH9qZF0Fy+
	 1h15XvdQzpTPxEmrmgdSiYbbmIOx73nB/a3zqzcuWEF+uej+G6vFidqav6ELUQP5u1prT
	 KW0698pkEDYQSI8L3791fMkGB2+Pt4ooVz7dx4aJ+0v02BylojTaI9YHXieOIUmqX2leA
	 FIpTgtfSSpEDuSjhhovfmZry1vPrrKTTkspyKM/pV4Sj6vwb3BKoE+qbFyDTHTDUoaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FhMqd8h2;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1E8606A339
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 17:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA1E8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FhMqd8h2
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2825141eec.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442707; x=1798047507; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lNfUIhJQMtzW70Z3Daf95ESTmLEu6oVzGEUqF0y80cI=;
        b=FhMqd8h2f6hNqavovW9LByuL/TBUxYly+531C1ss2roupUFoYgRMl/b6OrAxMebSYa
         1tqnpyLb3SVQSozbBivjBRrGRyxKffzGLB+69keFG0bGBqphN00sdkBnOTsDb8KYVO9f
         6w21rS9Z4tGhH69M2tZRWqMKYggc+SIymkXnBPyeME0AKmm5CvXlIpv0DQLMmk4K4yEh
         /FuQpNOZBZWS5gJD+34E4LUDVJO/an08bW7jf8V2PBHIudviBT8M8e3rgqBlYdy9UMrt
         8qMAiI0Hv4Rx+15Vmp24X+wDDujCesHLBBtf3AUyBwd9TQHBazALSQOv3cTZg1cjaDiq
         gpsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442707; x=1798047507;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNfUIhJQMtzW70Z3Daf95ESTmLEu6oVzGEUqF0y80cI=;
        b=txUvFqhVrVntxyN5HGkuAMHtPqhzdM+8Ji/oUKAGWzbbSD7Ps5Xds3PVFMdWGHz3yW
         rgqcdNwhmS+JYtVjLa6zQer70wrrBCEg2m2XxXJakD1nE24ZxLGltzdXSEkKeSRmF3vb
         neEAf3DnWK+j0vAG0CzGKjyglr2p4MRFkfr3sPIdfEEcqMRhbZ7f1M3IvNnB07VWxmZ0
         pg0/a1NR5KedJJkDefUeD2jyW2kf+D/dBgcB3dME9J5aK0m6aI/jLqUaOtOaldxvIhWm
         Gbw9Lmu+lHqxBqODXBjd/H+rQV2fZYxiuf29jrPgDtuIckj8xgbNfNamXhFnZ4bOC/4Q
         OUXw==
X-Gm-Message-State: AB4q+uGZZIXL3k4AQjaApdXlvH53HKyha56dNr3/1CN7m8QeVDJsEc2I
	7lSYvMSMzC4Ld8hi+aO8GGNchtfk2G0Ut1LPQtNhLGulkPbCSQnUoM6S4q4ooQz53X0iCrqhdfZ
	D4Q==
X-Received: from dycpz3.prod.google.com ([2002:a05:7300:fe03:b0:387:4a1a:cd69])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:1913:b0:386:9ba8:2864
 with SMTP id 5a478bee46e88-38a53bcb67cmr4796591eec.0.1797442706613; Wed, 16
 Dec 2026 09:38:26 -0800 (PST)
Date: Wed, 16 Dec 2026 17:38:19 +0000
In-Reply-To: <20261216173820.59433-1-elkin@google.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216173820.59433-1-elkin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216173820.59433-3-elkin@google.com>
Subject: [PATCH v2 2/3] media: amlogic: c3-mipi-adap: clear src_pad on error
 in enable_streams()
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

When media_pad_remote_pad_unique() fails in
c3_mipi_adap_enable_streams(), adap->src_pad is left holding an
ERR_PTR() value. Although the V4L2 subdev core currently prevents
c3_mipi_adap_disable_streams() from running when enable_streams() fails
on a single-pad subdev, storing an ERR_PTR() in adap->src_pad leaves a
poisoned pointer in device state where disable_streams() checks
`if (adap->src_pad)`.

Reset adap->src_pad to NULL before returning -EPIPE as defensive cleanup.

Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c b/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
index 1ffb54221b5a..ec8d3e7ef967 100644
--- a/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
+++ b/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
@@ -450,6 +450,7 @@ static int c3_mipi_adap_enable_streams(struct v4l2_subdev *sd,
 	adap->src_pad = media_pad_remote_pad_unique(sink_pad);
 	if (IS_ERR(adap->src_pad)) {
 		dev_dbg(adap->dev, "Failed to get source pad for MIPI adap\n");
+		adap->src_pad = NULL;
 		return -EPIPE;
 	}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

