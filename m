Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392216;
	b=f559PW/G12pt45upR5XGjOj2UcrGu4Bd6a0+IEFkeoUB35mM/8NMQEmoz6i8P4ALAgHB
	 D9Vpw64cTWC9/6pBpmD4OnT/e7/ahx5eafWK2MCiU8fQbUgQ2HCONYUQylLCFrTSDi7wO
	 IUhZXV/vIDC03IfF8uBQTJVhTmoj8JOAeFqyPLMyknh38hg57EewGhyB/peRrrvT7VUkB
	 UCdIeV/hk6/v5ZSbxWBOZwDYCwpVYHngrgyJN9WNjhd0VNAPxXWSOBtatXSUQRQ1HCpSu
	 Ot4InP2rKqeP0sFhzc4b6mSCvk5OHmdM6yPSka90KwHnBVJDNFjLK9rwnD7zwPQ48bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=5G2bt+wLTOWnhijN2kn22UsjS+Fbag+zPGm7r7q1xa4=;
	b=5Vhhz+oXpmNjU5FWmFdwmx2lg/HUKZjqzEgOtKB4bZ6rtG3z+VRyfPZPrFyQYxTEuUnA
	 JM3cUtvMDyerCeeE1/gJdNBns5naMP2DG3T5aM3ox/mrDJ3DE/Xn8sBUn5bNGlHNdAriT
	 gRCWoLey1qHnK5Z2e531Mc2YKTw3vvzFp4bwrR9gilZgJ6C9tVbsYYj8fH0uwE6wzYm6t
	 7uXhDFksFeZhuoYZyiPHoex94Hn0QA5RZ6kysN8uwc1CvO32B+PthxhEvQhOK++aF/kXh
	 3JyCKL7H3c+RxGTfqvmZCdlg5QffN81ucNZPUcnoaGWSExJWUq7OEnZ5CEV4khmGtQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSFCXN1H;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E3F606A680
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 13:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E3F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSFCXN1H
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde1479f76fso463802a12.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 05:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392215; x=1796997015; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5G2bt+wLTOWnhijN2kn22UsjS+Fbag+zPGm7r7q1xa4=;
        b=jSFCXN1HGFa+2CUE0lwW0zmPcIqhDn4XDmppegUSqy2+F62DwQhkOWKTFqeuMuLdQZ
         0MACurnZ9of1UryaZbP55Uaq5Y2LBpgXVb/oEwN0xEGBuIZVfNdtoc0og5AxkObGisPJ
         D+W0PHruRCl0KcpsWINIHkINCWedDZfs+J6cvy3zGBTy3Kq9JLqpMkrhcuQdrDRzEO3p
         3SGuFu5Fi9qJVT0FQyd9eP3MNUduiJkIO7DQbG05YaM9OV2xYEMhi6n73XHZ94S/fDsY
         gceAFDrsp9G2+azoNdzujHrncsRdSdPZmia682HopugUkuzGyy9HJMeZOC298oVjj7fm
         2Wfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392215; x=1796997015;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5G2bt+wLTOWnhijN2kn22UsjS+Fbag+zPGm7r7q1xa4=;
        b=a5Wbu3xj07p0xTAOJ+aT2qFgh3r9cDlDpsxC02tq9ImLh05BTwCYhdaqPcn8PZk4Wi
         GsmFt2fhFEDzyXh/mpLY2ZHtgGY/NUqD8BVd84obB24I/LKEboZ8Oq5mCTsFB1ql4KH+
         wvM8esdJOFeEDXpacrlM2JICKEhpKgOX/lbynXEtLQhnereR51faPGsbBeBz3GoY3fLG
         zdjKRo6eZABddP4VKujNDLYaADmOfKYUHPNScJHhhxNUa0hIypLKEgSlCA3zw4Z4IPoD
         sPuyg7r8ub3BZsy9tzJQfYiyhX7mCInFTG5dn8gkl1OVuW1bsqain3XvvbajWKetrC63
         IqAQ==
X-Forwarded-Encrypted: i=1; AL+hErEEKur/OzmI0qD3zI++mWWolD8sIvzzkYzbTYMxp2en1B9a8Q4sQCoS84GvRT0djaJ+NorQB92/3/o0zA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsvcZDK1ifN0DCbsQBIW3qAT14+KbcqQ+zJrm1GEDZL+77zcu5
	0xyIzei85DP/FDVIXrMPJ+AP1MvwYHPNCfZ7lCwNzPRgmy4Pi/It0lqu
X-Gm-Gg: AZFdTZcC62jypP+dHAMUIZNEIM87KK1IIXWJ8VK+E/WZuC2qVoY55W6MKitjh6HzQ/I
	bjGXJSWHQXLN4ot8kZYo1yh0pfOi/UrN9RqHNka1ynB5aRKZbsZw3OgMdY/EZCTrjIt0TovBZxz
	7a8WU6hVJszNI1GYXkza8daqn4SCpmyQ/ylgTXdyasjASpsVUzlnh5Jmy4PYoQiuofL9HgGZifA
	0FJ/TJ7uRkb53Z4KxqePVIvZq1u2TtHLwBEj1VrLE1JV4aKVOyTl4ODiU8hAJoQEqSfWczxqH85
	MLy6UHzByTtexhM6gW+UeIIqUcgmDsc9DJ7y8u8vmRon28zBNLSEql7MYwCqXfaCuWa+qmL5Loe
	XiGKsHc87KsXB6DVZj3m68W5+UlWmrcwBKj9oyoBs0nqYoun6tUImp3IDRctU0Wd6PCkhlH2yps
	IthAVNKqTu7rJULXZdHaRAhw2u6nv61hMcQBlo9VL9OiYXMshYlzT2FEhK/IE7BuI8O/7scBnKl
	7hz5pIZnHOrt0KI8EAuPKG1WG7+0xAI46BV2xyY2V72W74Y9KV0T0SHMQ2u6rWG30nsnaEjrL6y
	KBsrrBhGmJSyqkXn8RjlyGqhi3Q6w0mHXaI=
X-Received: by 2002:a17:90b:28d0:b0:3ad:aa1a:312e with SMTP id 98e67ed59e1d1-3b5e05493f2mr1854760a91.3.1796392215452;
        Fri, 04 Dec 2026 05:50:15 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:14 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Subject: [PATCH v6 0/3] arm64: dts: qcom: msm8953: enable CAMSS and front
 camera on Xiaomi Mi A1
Date: Fri, 04 Dec 2026 20:49:52 +0700
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAADFEmsC/x3MSwqAMAwA0atI1gZq0Uq9irjQGjX4qTQiBfHuF
 pdvMfOAUGASaLIHAt0s7I8Ek2fglv6YCXlMBq20KbQqMXLvd8aLRfyF27pveBu0erAV2bp2pYP
 UnoEmjv+37d73A76NfrlnAAAA
X-Change-ID: 20261204-xiaomi-tissot-lkml-v6-92b95e977c4c
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

This series enables the Camera Subsystem (CAMSS) on the Qualcomm MSM8953
SoC and wires up the Samsung S5K5E8 front-facing camera sensor on the
Xiaomi Mi A1 (tissot).

Patch 1 fixes the 100 MHz clock source configuration for
csi_phytimer_clk_src in gcc-msm8953 so that gcc_camss_csi0phytimer_clk
can be properly enabled.

Patch 2 adds the CAMSS node and MCLK0/1/2 pinctrl states to the base
MSM8953 SoC Devicetree.

Patch 3 enables CAMSS, CCI, CSIPHY2, and the Samsung S5K5E8 front sensor
on the Xiaomi Mi A1 board Devicetree.

Depends-on: https://lore.kernel.org/all/20261201110235.3327189-1-huynhtuankiet33@gmail.com/

Changes in v6:
- Drop the S5K5E8 sensor binding/driver patches in favor of Tuan Kiet
  Huynh's Samsung S5K5E8 series, and split out the OV12A10 rear camera
  into a separate follow-up series as suggested by Bryan O'Donoghue.
- Refined commit messages for gcc-msm8953 and msm8953-xiaomi-tissot
  based on feedback from Bryan O'Donoghue and Konrad Dybcio.
- Wrapped commit message lines to adhere to the 72-character limit.
- Link to v5: https://lore.kernel.org/r/20261127134507.125513-1-hikmahgumelar@gmail.com/

Changes in v5:
- msm8953-xiaomi-tissot.dts: Move vdd_l23-supply inside the regulators
  child node under &rpm_requests.
- Link to v4: https://lore.kernel.org/r/20261125123146.379057-1-hikmahgumelar@gmail.com/

Changes in v4:
- Wrap commit descriptions at 72 characters (Konrad Dybcio).
- Keep CAMSS CSIPHY0/CSIPHY2 data-lanes 0-based (<0 1 2 3> and <0 1>) to
  match legacy_phy lane_base = 0 in camss_parse_endpoint_node().
- Add vdd_l23-supply = <&pm8953_s3> under &rpm_requests and specify
  assigned-clocks / assigned-clock-rates (<24000000>).
- Link to v3: https://lore.kernel.org/r/20261123152722.168879-1-hikmahgumelar@gmail.com/

Changes in v3:
- Add Fixes trailer to clk: qcom: gcc-msm8953 commit.
- Drop undocumented interconnects from camss@1b00020 and sort nodes/pins.
- Link to v2: https://lore.kernel.org/r/20261123123546.152162-1-hikmahgumelar@gmail.com/

Changes in v2:
- Rebased onto linux-media/media-committers.git next branch.
- Added MSM8953 SoC CAMSS node and MCLK pinctrl states to msm8953.dtsi.
- Link to v1: https://lore.kernel.org/r/20261123110805.119610-1-hikmahgumelar@gmail.com/

Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
Hikmah Gumelar (3):
      clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src 100MHz parent
      arm64: dts: qcom: msm8953: add CAMSS node and MCLK pinctrl states
      arm64: dts: qcom: msm8953-xiaomi-tissot: enable front camera

 arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts |  59 +++++++++
 arch/arm64/boot/dts/qcom/msm8953.dtsi              | 145 +++++++++++++++++++++
 drivers/clk/qcom/gcc-msm8953.c                     |   2 +-
 3 files changed, 205 insertions(+), 1 deletion(-)
---
base-commit: b7ac871daee981f1963f632586ff9b9d898ce5dd
change-id: 20261204-xiaomi-tissot-lkml-v6-92b95e977c4c

Best regards,
-- 
Hikmah Gumelar <hikmahgumelar@gmail.com>

