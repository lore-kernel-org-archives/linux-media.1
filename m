Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710183;
	b=TUmBe53jB7Hw2Wn41e+v8O5fKzAhZN07ovHYBmH+BWKLGFfpRv0irCUOAEJBpDnlsRpe
	 i2JzvmSs2tzXOObX60MgQ7rehR5TbLpHhnLUgxMhu024ClZtpOVszPyTro5FXC0JbRbbX
	 LwohtXoof1jx+JsizN1uyDJnJ+71cyGLKXg3zj9uTRpS4eJOdiAgPrMlbC/F7UC6Rmh9X
	 n8bXC9TNacyJelIa+z+4i95LnVXgpu8VpjBU7KhSojybULiBHT1Pk4ec0s1Fg/9p/OjKS
	 Zf7BMmXrndYeFVDVneSG4AJ7vjT54pvT6j+WVK/3x26VoEfgD/tyuBO+TKsCdWZNJ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=sKZpraqJ7A9HLMKOQ/WAkOdCHQumK64b3/VsJhzmqak=;
	b=g5VMSg/7Qr36fk9XpNUMBaS54T0HBdP1vncGiqhxHLUZgGVZ7Dm1dGKl4mzlQW0Zhxum
	 Lfs4IuVU/pfGbIOnyyOVsxYRzrMl0KAJ1HwKfgUhsBGKfJszf291UiAiAPBJRe36pqWv3
	 hp5ZMuaZd2AsymHbfJwZd4qz9v9CmIRaSAU70ddJ9OdMuAuTUEwp0wcKo7+i/HA/5gkb8
	 0N95yrw+uudb6r4/jm46cdyT3fkv0Wgz8ANRfXlo6ixtYQ6GUhjrF6aFZMvE+TTzluzyy
	 ZM0iUWkrKQDt8tXPD/Amwmx1XUPXADNdrHgd7oPDDwt/BVxm7CyJXNhcTKttQYYJ6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Iq7Ze3wb;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05CC606A6A4
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 09:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05CC606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Iq7Ze3wb
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso2520715e9.1
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 01:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798710181; x=1799314981; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sKZpraqJ7A9HLMKOQ/WAkOdCHQumK64b3/VsJhzmqak=;
        b=Iq7Ze3wbB42m/gM/GjnYrPmccLU7geJNnULObmfdsRi15vfmyUAc2ausqt5KESCNWD
         XtUMB+8RKX40xbjXtDVHcEf6XtYiVUbcqUK5rxJgLHn+rh5BFgP/ed5k+NIZdAPxHXcp
         +XLOxtwCm2cdo9UV+4SR1KCxy+9AWKAEAZd+E+XblgfPCPgDK34O5dA3/qx7YkIBOb9q
         74u5eqPNsxeJoHg3yZHN0JMhwY5DoEjtqxeqjJKkps5Q6rd4ExHTq7xild+4wqVaLcv1
         ENhDITYHGAqzRSJu8KjMwCousr44TvKObu5HkrYVPXK3DlZYaqFXKynLbZHEEgNoePzu
         n7mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710181; x=1799314981;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sKZpraqJ7A9HLMKOQ/WAkOdCHQumK64b3/VsJhzmqak=;
        b=Igkta8Evnj4ReV5nC4fRWphw1Lb+wYStSV1VcK94UXCE3EXEgcg96kVXWrkfxHrVnA
         5AC8SCamA82j1cAsuUH52baTxlBqVvDcrCKtONdV4zONgVRVEcD50UEy0Tks9FudwTn0
         411TaeF9m7pAH7xmJqrFc4YH6qtC47yDZbFjZ0GfKCCq9nn5Qd35ogWysCax8S0YCqqa
         m3QrjQFfRUjjEc5RJ26jEHe0GLASkCktWAXCZ3xliYmuqK/BimB4E4pd5QsPTPrWj2ii
         BVEH9I8WNWNFa1Z+ynLkwbhkm2uSFoO8A52uJLSXWVID3XkjYzBY4qbrIGs7wXHai+dx
         DSTw==
X-Forwarded-Encrypted: i=1; AL+hErF3Nz/QGBrsdkNIM9/tBQbEuToUJjfCFpgfcS5BPzWZ5EFd2WWUTfYskkUvhe3u28lHBqkfTUeLwP26UQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPk7Yr5IPUfisW3mhuavBzEORV7rmgGOAPeL7TH2V3b2s623oT
	520p2KIRntOC2+mvPpJnFxT2cxqDMJtlHGeHLX5OUMJeEE1+Y+lXpHgLDMQOlWrvQpp49BP0fiK
	SlwJGAlk=
X-Gm-Gg: AZFdTZffEBN4PpaQmTBj11NQWZuwROoxrIu+s4Q32N4ZX29iozE95LL4sGJHATkfGYA
	rjVUfa4yJGOUAgRGPEUZ3qhaQi1Fs7N3xlo8tlcdhQtpeTi7OPODpmv6XVM7QiR157N5Q4KGD4g
	Nx1J/knAHNVdAUuS32wF+mRKjWQAmefaHS3GGzctWW/bl05k6ynHy7zVM9Lpbci/+mokklhY8wo
	2QfGwW8Lke/LhOfMAhS1kHhmPoRTNnNM/rA8z8IEb17T+gZFai4VQWIihVT72g2h9CB1tQGjcbD
	FEBKrCJVLevJh83eREDjMT8PYWGmgDqlOXOTklhxw51Q6oAqNQVUXugghgA2H0vKYErZEPaiK1p
	TKMYqwiKjp4WdtSPEP7DT75k1j9u+3NI2lfpGvK8dFnRNdFC6L34vpDj1Gaw3Fg1Huq69JGJidA
	eVn+mwN/25H1/TLP/id3PVBOlk95yhXlmjviAVcZkBY64Tw1jJtA/s72RvcadrwnCMVQW87ghXA
	TRe2rNzsy5TALr0Z2EPml/Bnw0ikBZcKOI5xqn2s+0DcCdienc3VqryWUkhdveYwuUv4TO+A3sJ
	9jNbnW9RXHX3zD1TBiY5TcY89JW/5eJy5E0KvLApJa8pklaYzRRAhJAfBugTCQ==
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr467295865e9.17.1798710181245;
        Thu, 31 Dec 2026 01:43:01 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm399895295e9.1.2026.12.31.01.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:43:00 -0800 (PST)
Date: Thu, 31 Dec 2026 12:42:56 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Antti Laakso <antti.laakso@linux.intel.com>,
	"Sapre, Sarang" <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>,
	Manik Bajpai <manik.bajpai@intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH] media: ipu6: fix error code in ipu6_isys_stream_start()
Message-ID: <azYjoMc-kIbeJqzS@stanley.mountain>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The "ret" variable is zero/success when ipu6_get_fw_msg_buf() fails.
Return -ENOMEM instead.

Fixes: 801ed6d7b5b4 ("media: ipu6: Fix releasing resources at failing streamon")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/media/pci/intel/ipu6/ipu6-isys-queue.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/intel/ipu6/ipu6-isys-queue.c b/drivers/media/pci/intel/ipu6/ipu6-isys-queue.c
index 4a14d91c69c..60b51924ee5 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-isys-queue.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-isys-queue.c
@@ -262,8 +262,10 @@ static int ipu6_isys_stream_start(struct ipu6_isys_video *av)
 			return 0;
 
 		msg = ipu6_get_fw_msg_buf(stream);
-		if (WARN_ON(!msg))
+		if (WARN_ON(!msg)) {
+			ret = -ENOMEM;
 			goto out_requeue;
+		}
 
 		fw_ops->prepare_buf_set(msg, stream, &bl);
 		fw_ops->dump_frame_buf_set(dev, msg, stream->nr_output_pins);
-- 
2.55.0

