Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572205;
	b=S4HlRevzpOnsEt1lVGOgQVNbUdgiNPw4NU/c0Dexs1Mx0/VELVwLIObjNbHkFMjXX77L
	 hMXlQENBGVR7uYZTFtK9w84E1uCMKdVEntwPEa3czLWvWkbgtOSuXW0aVbDu0+h/J8VHq
	 LnOFtRblZtz0LDf8kslsqznACvMMc+udITMtBKHn/+EmIV/daRWZiow3O0MWilzXBYniK
	 UkDGbsKqM86f/jHChABz42iPXj/TX7ogt/FKOjZsKfxT/R7ksbtWDvVskxEf6DFoxHOzv
	 xZgH+I4b80FINHOjHDdjnoH3mXkfVfYHWWpCWn8ROnhycV8bWrGtxyR/nuEFp8D+Y4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
	b=uolpBPk+2vEkITamFkxvjyFVErLHw2+jmMH+KxblhqTDd3+mLMbPwx3VSfVznlhYMk4c
	 E93pUD6Uai0+bdW2tg9nj8M42dtdc0I75MwJKh1cw96aduDdCOw1P7kiDmHnP8T5/rJw1
	 +949qg8R/3Lb5X4cV7fhXmooQ2t1Ls3fjwxGw1K237gNE80yTl/6WSIyRHVb4vo34AwF8
	 BKsPnBLNNdPkMRIv/4uVqGmcDIlJjWjZkUoTRJWFlr25+vNU4jVUGZOVyfQhte+hetFbk
	 PNV/aC/UlU0e8MoF4vwEXyv8Rnb9QUlWo4gKbdCkjCF4fZAbK8M3G8DezJsqLS6rIOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDKmVOZM;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A36606A69E
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 19:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A36606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDKmVOZM
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-720bbdbdbfbso3457134eaf.3
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 11:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572204; x=1799177004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
        b=rDKmVOZMdoSAtZ2ZrKKEOzJiMI+RcI26nfi6iM5oYDDdI7Dku0tsb3oS77BdqeC7Tg
         OjHQZVdUxLIIxKyO7EHYQXASFEwChHqdXVVBri92QKK+ZKlFRdwiqQXw2Otn44HwKj3Q
         RTgJ+vpoV+090h9FseePF41P/r+cK74QRlA6SoFhGFimvpWTNLRaz/CMcM4+vCheD7BN
         iC6+rEVE8NIzMUp+nC1Xjv03694PjwtefXFROrrae/wI2NB+7nY845cVKGvCT1Ik53sU
         LYplhGjKZ0evjca9ZPJUbWYn1J4cTp0PlQxyhSvMsW6M/vpfQ+8d9TZU24Mraqt0RUxA
         ZWig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572204; x=1799177004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
        b=J89h4yQ3ItPRaXuA9oSpoxfAMcX74mgCDSwPbkIpMWTuqwZ3Khk9dytwBFwUvsPkv8
         GwXd22XSaW0Ow579Yl5hZN8NSAi9MwZyeO/ntIvQBCvOQJgQTGFBGfPMgVg+IeRNV3oS
         0/Ki915CjCNyQn6IM4zqgUIqvIufW4Dh0JyfB4J3Baanrr9q6XDPNxxudMeTcGutjZHC
         9qCwD61xu6K0zk3WCBNXJ9I9rnBoHiznDdCoZ/oIaUTndwE7m+JldOMr2tdYMfAVFG/0
         4VF7UuLXczEV0ukKrQCmbOKKB5jb7opC0/jJzN83iKJS0f28HavK70f5bjefEMNUMBOG
         xd8w==
X-Forwarded-Encrypted: i=1; AL+hErHK3/aBBnf20EsJ3iDc9sLkQ1Gvf+JooXe0CMuy2/xHPPEdTrZYumEEvHhHsdmP7upFD6Ehv681RPnfDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFthlxp/CAhgtnJL3e5Yye4s3N6fy4cTAdNsR005rCShitF99Ot
	29v0x9Jc5bAQcx3UzQo7EHH3s1J90ZbElUhQv7le4YKY4LRjauID6uD3
X-Gm-Gg: AZFdTZeGEui9qV6F3KINYWrwqTd/lHILw6yYo/XCAIMzRn7QxHuhY9zdVukyTVBVKNN
	ws22hjdSrWtjxAdALpodxx+Udzix2Frp2/ntx+CUycndmeTD7YgpoBnJnCvSJQ8HwegSKG6zEQC
	1sqLdFZQf+ckq0rT50jebxJ59/v8AqW0SHlwGNPebc04bkldK5P7IYJkyuwwsMVv1IJx6cWoNhA
	7ycVYXaD11HpSK8ACuqmBHqzh83RJ7pmdnb8zbrUg2NNC+szZebDDhbJo4IVKdtnGCC3abfLxd/
	ssOH7ydseyH7KBHgIjo0OUaWYxAFS6MURmKJB0Pi7WFSlM+kynWee7sO1ujWfF2QghD88RDJCz1
	Wn3uA9go74RtklyGhNpUt553piWDF4b1bEV2BCmen2wBURTNKxJhEopkpJmT5KJIS4VCTwx7vNP
	3y8JA/9EoIPhxT3XDvNLgQkIWSV1YFurEwQjMoXkcLKaa2wQY1pvi3FdMD4yOue+wSBNmnU76Cr
	8eC4vLzRuG1GBOqH7Fud8u4O9nj/Kgo47fD6FidryaIZb7anw8+Hi9xjnp7ib7+rE8jFdx78Xqc
	ASEmriLIhh71xazZESABv+dFlbxs0hzBxmrqw+6sG1m/Y8cRFyCsxa1170+eh/wAyW0vYTZzOqm
	PCUV664j3eajdMvFL9Mr/TP6A6m40wLjqqjbxT8Phlw==
X-Received: by 2002:a05:6820:c711:b0:71b:7fa1:c95e with SMTP id 006d021491bc7-73ac79c1a88mr13660395eaf.70.1798572203232;
        Tue, 29 Dec 2026 11:23:23 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:22 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>
Subject: [PATCH 0/2] arm64: qcom: sc8280xp: Fix reset on first camera capture
Date: Tue, 29 Dec 2026 19:23:18 +0000
Message-ID: <20261229192320.30-1-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On a ThinkPad X13s the first camera capture hard resets the machine.
Requiring the nominal level for the CAMSS power domains fixes it. The
binding patch comes first so that the DTS change passes dtbs_check.

Tested on next-20261229: without required-opps the machine resets on the
first capture, with it six captures with a full power off in between all
work. 7.3.11 was also tested, together with the separately posted patch
"clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled".

A fixed level is the simple fix. I do not have the levels needed for each
VFE clock rate (camcc_ife_0_clk ran at 1.2 GHz in these tests), so I have
not added an OPP table that scales with the rate. Please tell me if you
want that instead, or if nominal is too low for any rate.

This series was prepared with an AI assistant (OpenCode with Claude
Sonnet 5.6), which also ran the tests.

James Reilly (2):
  media: dt-bindings: qcom,sc8280xp-camss: Allow required-opps
  arm64: dts: qcom: sc8280xp: Require nominal level for CAMSS

 .../devicetree/bindings/media/qcom,sc8280xp-camss.yaml       | 3 +++
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi                       | 5 +++++
 2 files changed, 8 insertions(+)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.56.0

