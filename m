Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639470;
	b=NQCI+rjJIvtCaTFKVc5DE654ll/HN6VAni8oY8tvY2T2XFs6JccTE9kGj0ljA4jaEG1n
	 bE8ZaYKKpnuQQdZ0gBpOUYa7soJ73ufUMRHARdZ4j7LYDe2tTKJpxPzB0ueRuHkmEuPrb
	 dE1bRfFujSa5pWfUWcYtKRpXcMVzKY03SQC2O4W9w+AliL4WXS3e9HhLrxMTB/2LnYAOW
	 Jd99m0dCwBbD+cg/VVXO9x+Vv0gG0TWhdKb/1PPYyv2dQstAMrBopTre9uPibMymq4n/+
	 xtWy1ldODxWymGc7koPg6Ar6lPMogafY7MzM1iQ+/mk+kz465sNEdxh63M6LRiGlRzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
	b=VMoog6ob3Us0BNgpDlB58PXGe57TDsMyDtjxgFVbGREJwaVduqEXFfeWuQQPo+8lebNT
	 dk32S13xruUCCUz2RUJNdogln+SsHIBtXKN/HAhPbGf0y59GI//ygNvlav45lmQFFIyVv
	 mTR5wAQm1S6OfctUZ/KJHVYg5KpQQg3/6kWhyxE2uSmlfQmWvD9DOg9rSaOfzYsSeaY6k
	 kuDFbSB/Jj4RGi7dtcncoNJc/ABUwvX8sEwBu6d2ApQGVjFXYY8djewmN2aYMSciWcn2W
	 X0ys1CpoGW/IeqJCrf5qH0BYRBzzLV7P17RuGlvR7cmOMOf9P691QnM3Dx0JjRbId4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjvag8Ku;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC3A606A683
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 14:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC3A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjvag8Ku
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso44877685e9.2
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639468; x=1799244268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
        b=Zjvag8KuczIo3NxdxpMlcNEFRsy/sFhPwT0bll8rLddTglpD1kSo452ZcKyjnAgZyt
         00le/dCaTDBkMZQrnQOfmuIYZvBr4OtgM0oAssCrtRaEa01wzgmsldrOP31AvbcMm34s
         O2GN0d7rfIXqj9AS9MmUYfGufvUzijjIh0m6tVVYVvieEyP2ZceHACYqq91fp9FZ0oAA
         rV7EzOZsMRtHBzSEtPwgravkTPYt1Izcd3CpEJTAaVVZsagrDgtlE6EOZsB5IbeFpGVJ
         CjPLu70Xp3SxRP6F4fUp3HPTcjY7PEJh0/oIsRZDl04kCWEf1gP2EYlWgQZExVpmwJTQ
         FaKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639468; x=1799244268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
        b=VOO62SNJo3y7IUj2SYPihwmrLLq6nGKMkuY1GH486neCeA5UdvySzyywhlYIL0efAk
         Xt3e9Q/4SmNCdjwqE8zRprBXB6QeMDawuQJoqwCBkjhWkGhl+kQ4tvhYa3tCbJ0a5XAA
         10uMdnSS8pFjWqnS5ixEoNJIzRS1S+kyx/a/BE2zIbCR7KeyvDowjBP/Co+5+Dp2RxgT
         YgG1O23fXx6Jh7DUX3AZpN75i+1O8LXo5Je5cdZLF3DQ2fS4zWD1kYHuMjyMAGagSIA2
         L9IcZiMcpRSt0mk6Vz1klFVzjVKAeyusEosa+168lO41uwv781nu3O1nZE0sgT5czMKc
         rKtQ==
X-Forwarded-Encrypted: i=1; AL+hErFWxIU5I/K1TCEw6KJR9gYM2iVWJZ4jFVcQrA+ay+i/9c770s6tLl7dDItXmCXT9LiwTSO2Uoj7V70RsA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4DTU3O64xUKQNsl3FrbaPf5BtfC3Y4/OdEE/pKAA6BJbFpK7F
	X2GQqR1e1hQECtEKSkIxzJLQjMH3B8U6Tc/IrMDAct9EBl6+j1JTzq3o
X-Gm-Gg: AZFdTZexMg2A4swRdjYaFIBevpP/RI04YJbVFcBtaB+sdX/LQZLkhp8cb1BJjqTwUgd
	BN79xrFGO7WQqwPK4LuXEsOZVeOJhcTi0MEHdlA2c14XTDqNrYEktRuc3137wKtXwjFpVnVtrgh
	j5tok0CC+5O4CxQMkVTVK44VmTRtPmjt1QVr/xpB0u8BASVzYu9WtrvvzSt4Qt5+VbY0bKC8b/9
	+e/V+MvX6qYpOPRiR/J8UOwyFKvNlcA5VNL9aEO8GGLJjOEE7NbOqXp2jwnCGAX4GW4A/7ELTsb
	IYsONogf5kNVMC9CY/Mqt13rVD8pdkSq2JofGS5oOFjMoLcZsQdP787IYHjzqzgXn9rR4SiUhCX
	KnspEguAwODUSLhwrgY6RYg5cotVoTeFRhHIsKaYmW7JPXVh16QURD+bQYFNgm7hgB5Xo11+IRR
	iHlYdNzt33TN7rB9IHpSPlT30KpVnhR/bRx6qVwTZQUatd9XXMepB7IFufQXN5/uFEaXWzYQpQt
	UuSYsBS4N5xcERvCB8+3r12lx27ZgRjWGEjTRAwSmdhYYSqS29KhZPundfYTByeu3lZNVSqhRlY
	cyebiihSD5PN8kZ7+RtKtc/8Qb4wS+Ho4AvAh4PFFA==
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr408194755e9.20.1798639468070;
        Wed, 30 Dec 2026 06:04:28 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:27 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 0/3] media: ov13b10: Add DT support and enable on Xiaomi Pad 6
Date: Wed, 30 Dec 2026 14:04:04 +0000
Message-ID: <20261230140407.72041-1-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds DT bindings and OF match support for the OmniVision
OV13B10 sensor and enables it on the Xiaomi Pad 6 (sm8250-xiaomi-pipa).

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).
Tested on Xiaomi Pad 6.

Illia Novikov (3):
  media: dt-bindings: Add OmniVision OV13B10 sensor
  media: i2c: ov13b10: add OF match support
  arm64: dts: qcom: sm8250-xiaomi-pipa: add ov13b10 camera node

 .../bindings/media/i2c/ovti,ov13b10.yaml      | 125 ++++++++++++++++++
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      |  86 +++++++++++-
 drivers/media/i2c/ov13b10.c                   |   9 ++
 3 files changed, 219 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml

-- 
2.98.0

