Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140897;
	b=wUH4FyHOmN7kP0nqDIJdHjN0L0ZE3jjGqOs7kJ0vYwvBYfoEwobiwCZv54Gd74q/vn8g
	 3UNikyYNxxOgvWGIg2CQxEq0lgXZXseIA0B99LjwSo+SdchoLbPKSErotfc0+B4vYJkIM
	 uhgq4JK5gguwwJZCLrNOb0bRnJcWxgtTKQAeUBAfzLUhCXtedR/g4LbdlMN0rNpYcPvpR
	 XxpFWyc2PqCgat9T3L+AHlYXLhJ/lUcLvV20WruLmjH05RIIUcAXdHg+peOHWPMLFytV5
	 5weJAFW2dl2Rn01Z7ZiS/7qCWZHz514Yxo+47hBIKAK/jkqPKfxmD3/Wi/bnZ/8lfAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
	b=J4slGiFcl5aC/5LqMpparK/x9ANudVDkhfosO4swCSer2M/fDV51NUTwrTlhmJmqjDfB
	 QJKx0W8/pu9Wn/6bMLJ94TGszic3Cpixr0ih8KIMfW+X0LO++p5IR7T+7XYsn4pyGovbT
	 NMOM6mUkYNdMqcBhEGCd8fP6s2HlyJuyr5+Thu24l90fpwsjl5wo4CzWCI7UwFlQ+kzvK
	 8oj73fEOjzP6T60TxXDilktREXNB7k9vCUh0H6ZWDa+w6ju12OlEdGVPVdKmT775r9nPD
	 SJaUQlvqg55xJER2QKFld485bm5rVQRrQbnnDd1V5vn49wX0YeRwudu5UhcATcqc3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=M+qfHQ5I;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36502606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 16:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36502606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=M+qfHQ5I
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso16195297a12.3
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 08:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140895; x=1796745695; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
        b=M+qfHQ5IUhTHUDE1Iiys2chP1jxkH7vkOfsK63daRCDB5gEYxB8orx+S65YsmGZXov
         KMjaRhxnnkWDInvcE/+1NKupPuM+SE09MU0D4FGkIUse8TBlo24n2wL6zJta64nmtFgL
         KP3M5UXQgLc7dT+bz3QPjaQ3ajvx6C6j9M+ogN3m8GsBA5jikGTaW1WAEyFWX4QZ9s/4
         N0HNswA7bDAg5VkTC2HthSL1CyEPbtEe21Q6CT4VtwytEzCCvMY3AD2+HPTcOH9qfn3s
         tPFSarwg56fQkCu3Ed8BBol/TfPJStyzCgk1HHNnIC8aflcvI20ctLouHLdtEbi8hViE
         IFWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140895; x=1796745695;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
        b=rMMAxsR0M+2dGXCbUzJhe9ykCe1HbVNwXU63ccMOOGcnCm1Ojqg4uCRiqpl2Rs4uT4
         8gbRyFzPx+tH4MjH/Rk6gqDKPWtwSCNk+hmC2yWM288lO4cCfSvbhuS5p9NoAHXvLExS
         VPl5EmevW3YoZzir6WIxsNJQgVeKeHETWagMaugsJ+DsH1kQ+DWqZ2MCr/v03Rsvihoy
         C0OyqW3bw+CzUqAooIHZWtRXzKxoYU76N9ulE5EDzhqiXmvrLu4hbNDCgYG3vFyS6zLJ
         WAWm4NCObfR5MCd0YQnqOryujw0GyVy+FAt5Xq6I/c7R24Iii1cEFSfAbH1Wn4GgoG3J
         a+Rw==
X-Forwarded-Encrypted: i=1; AL+hErF/1qQ/VjXXrsafHPqdQQdOCGsfnZu+NLeSFw7Ll4s0Q3YQIknmP5B0O4kupdZ98ZpOaDt355RxYj8poQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+K1Pc1PFsMbAK51U72uW2cZB52UzqRLt0uGO5zpIwbkaF2HrcE
	M9SVixETf9UW4zF+g7S5LukJKzX9Pl3SjDdTRe9Q8O1kg+KISy0c4qFsEB4WxnN3f9g=
X-Gm-Gg: AZFdTZewdJz1h5z58TZ+CJZF91XTOaEwgZe6hS80SlxHwsJS9ltnjI34JEWY/VZXDoS
	+n6RR0L5hP0PQGKyhXzZaR7h2o53UgPhLWnEBs9bVR1XQdo570RW+9PnkSRmaMugHdMxpuQwi04
	ufQU0lNXEdj9LeiH6VbbXHgi3AjZd1A1q2s7Yt7x2xMeJlByCmQFd88yZsg+WSMtlsv5NXziYTA
	ASSkkOwXB/O3nBhHcsBgYFYzTiLr9PqloP7YwROKTurtINl2ddHc76I2mAxXixqeLt1m140xoYs
	5xGi80lnguLNkwkcmfbBwvElbBi9Ax6BPIVz+vJrZ89cXAHB+tep7ULBEMYncvJOdUn0x0G/Yo5
	AHlSkVWMfUkh0Yf0NSzfOzmSYVgs81POYm4oFwAr3Y+3r8AzRC1mCcqi/J6Bs4mQ+lM7MyOXhWb
	N9aD0uc3WyZ40nhN0N5Fi03+XhN9Nhuf3gMrU2R+Qm5Mtd/+GK6/iBgkneIlAcj6zUB4PXjmozL
	5EsKU7/8MrowAZA0EMkGeQbpc7OLuDj3NsAt6Rj03YNWW7F64LbfRtNM1bwb6SOz6CLkZJrS/HI
	LFxPqcINzdplj9EjplAtWmiyN5W5kYW4Jzkam4LqfIVAM+If9V51o5RBlNwDXc3Jgui7laAyGwd
	kLyw1dxA=
X-Received: by 2002:a05:6402:4447:b0:6b8:6f17:5a44 with SMTP id 4fb4d7f45d1cf-6ba37eadbefmr25548446a12.24.1796140895149;
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:34 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v2 0/2] Fix swapped CSI*PHY & CSI*PHYTIMER clocks for
 SM8650 CAMSS
Date: Tue, 01 Dec 2026 17:01:17 +0100
Message-Id: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2pq2PERX/odhMdRBRi0lHSQaw
 r8LuHd5knPPnUAoMgmckgkijSwcugXsLgHXYncjxdeFwWpbGKuNEl8WuVYOvYhyz+AeonJCOtZ
 IWY0NLMs+UsPvrXqpfiyv+k5uWFOr0bIMIX6229Gs3v+H0SijbKp1pssUy0NxbpBj34aO9i54q
 OZ5/gI5hbB/zAAAAA==
X-Change-ID: 20261201-sm8650-camss-clocks-5eae9bae4baf
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=882;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=SA2/goEtNIDYA0HQl9EWul/Q8KQoKvtQzsgrTI5XXdw=;
 b=ArPCfxdZlx+P33fWy9BVB+7aTOh6r8J05scg3Lqh4HDOI+OuMoxR0EFaq8x919JjUvJWLtf01
 3+UBowljOegCzy+t8quRUe5QYEjYQGJz18KuOvcowz5S4xEoSiNi+Fn
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Just a small fix in the dt-bindings example and sm8650.dtsi

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Changes in v2:
- Add patch to also fix up dt-bindings example (Vladimir)
- Pick up tags
- Link to v1: https://patch.msgid.link/20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com

---
Luca Weiss (2):
      dt-bindings: media: qcom,sm8650-camss: Fix swapped clocks in example
      arm64: dts: qcom: sm8650: Fix swapped CSI*PHY & CSI*PHYTIMER clocks

 Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
 arch/arm64/boot/dts/qcom/sm8650.dtsi                           | 10 +++++-----
 2 files changed, 10 insertions(+), 10 deletions(-)
---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-sm8650-camss-clocks-5eae9bae4baf

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

