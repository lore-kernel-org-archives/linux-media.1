Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392227;
	b=eE3qbsxvgTcsfFKusWabl+ddXLpzpks37z3MwTBoXjYfA7l41svSeRKNUi8Se0gOO4Um
	 4fyAZR0j1Md/lqpFgkrEZcB9FS+oBGVwttXla0SQdCtx9/bleYTOodXCH7Lfw0wrIOBpc
	 ZaWguLIkuwOkGhcjvody/k+IpZDmSHnAAidYtsjwpUoRfaIbrRtKx5TdWo7tdYuFr8O43
	 sfIsXo0hpD3MWD6ZsDjLjmOQmFdBDbCeHb8Y+vKuIuRU4pbnRDM+/Bwyz+cC8Cu2LlJqy
	 2zDbgwZXXAGHh4uNCZ1Rrr8chRgo6aI4j3qJ5eQFplTPzPWO/hpXGwlw4urZjSl51cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
	b=Xxl44R1fCp6bvGbTW0iFuWcccrO0/28x44VStr1MxGJsWljAHteBaqhoImeX1Q9QmalB
	 XUr4bmELWHtrV+BuDf+6jfC04Bx4+gDIQVgPebTMY22BmgWpJRkphcOxfPbpTY1MZCYKI
	 xCKakAV9iTh031ehjWTd924HeU4fKH8xeaB0vpaBM2kYhq97sAybmAdPddSTrZFeOjrNZ
	 ldjNYXPsvf2ySAkWT4RYJmJE2J/jODWS/pPniJidiSso+Q+VuIa6YI//pOhkeMSDknlT0
	 qP5BoVIOcYPv+8PuJ8PAsKA8fyY8D972i9/iWohZ4yqcaDnXN3WMIYGePzg61io4zdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGLBy0K+;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BD1606A689
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 13:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BD1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGLBy0K+
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso470856a91.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 05:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392224; x=1796997024; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
        b=GGLBy0K+sLUDRo9mRHXffL7WupoSqL74XBDYUi/SGiW2iHzDGzYAMZpP9IsMw3ECA0
         1e2nz30oA0P6pJohMDK9s9fVHLApMLAN1ZSi69bJfC6wYqa4lHB168p5LObtnhi4v+Un
         e/nAMbmaVvCpKM3kGdTQhmIYcEcg8xUP7Yx7ExRHGOv6FaGZ0iZvN9Coi5gKD0M/DoTM
         K+UnEobvy3O4pe60nsJG8FKSztSqelGxx7RQaayRrcJVtkQec+MZq26ZfiVi6wby10kg
         7zAY1SXZovQF8ZJnFqxfMoA8MOHqlzFbR/cPaiyVRRvbNXCgKvZ+Siu6ftcYxgLp7OTZ
         k0eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392224; x=1796997024;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
        b=rGq8wHFI+0xquvpN/VZGNk9v4b5ttQEMxNqYn673US0qw0LVbzT0hAnLxKiNZ+Lg6g
         2WgQguNnzFLBiIdUJmv2aMzDlKNp90nkye6myCJI0Pxfgd4uHIqrbWZKIosQJzPqL3PZ
         wMCZTZMu2UlT0ZfOKkfwFGSLlAoQGFUbGcR8TpoBfymUnODQMesQLPvLUooCaCFw7TGA
         8p8vyqpY36Q6cJo1CPwJLEqO6I3IV87aaHPqWq9f6WlZKIbdNC7eJMU+yXeWdB+SWHFT
         5Wj5/63Xk4G5W6YDp+4D4R4LPpOl/bNwln4ShdkET2A8Z/3IwxlbZcsotUdu4ynDVT3Z
         bxsg==
X-Forwarded-Encrypted: i=1; AL+hErGExAM581aaaUewMLGxwadgmztgZ+C+nrasMjvE2okJLj717josgSWaRc14iwe3D0w/YRyc9omU1JW4YA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXC8q5YR73+BjgoTCw6NXP6oV6von7vv34iDKNsehGGyVV1xY2
	GRQwo+crDOSb1aQrm8flNA02Bk31VtgZBtQPWZPDlcCBQVEmTpvB4Tu5
X-Gm-Gg: AZFdTZc3R2afrQ9ekSNsUKbB/CAs2kutPUEcBSy2BC/s8DX2SPovyyzO24Hw7KkQ1bY
	mIzes79DvRzrgRuemLEWG4BoRo2zyXQsMhfFxDP6L+xWbJvXdOmjfA7YrV8te03HnlXGOAVMs+j
	fXhFCMs3zSArSXaiYQQBLDUkMOkMHIQNMNf321qYd059wIus3uQ/fApX/4gOvEtNwOTzs9eKpLl
	CamJHEPBEl8ga+L1VMwABFNhXRbUWRf8pDo0WcUWxC7MDqgvN7ZVD3TWhzmEmXsAVsCcijPYhKg
	iJT2MF9pAmSy52y77OhGdgx2NvQwvimlOtOasGANBN7F3qh0CykRCArN4sWGkg6ue7h2f7z034c
	w02YaeT+octk7ISjxJfo3q9v10f8JE0RyHObunPCDnvM33nOJFigGG2IXaCo8ZXbBhdFSRZUvS6
	3iVo23BkgAX0BgiefPq9S9UiKyLOsNDYQDKnohgJmhmGWuRsjtvTigfVoI7aco8tMHhS/nHJ4cv
	SsMmJ2WWFQe5ARMvP1CooTLzUS2VWLvPxbTEHvV6Xnkkuko+bFFRqspI94U9m4xysVrq1HLm97N
	zxOUvnhssTyHKx1bfP6a8X1i0QU5/7ub7JpFqIN9pPJiwVCSiIs+cpY=
X-Received: by 2002:a17:90b:3990:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr1783297a91.63.1796392223731;
        Fri, 04 Dec 2026 05:50:23 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:23 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:53 +0700
Subject: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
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
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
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

The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
MSM8953 platforms.

Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
100 MHz), matching the downstream MSM8953 GCC clock table and verified
on MSM8953 hardware with CAMSS CSIPHY enabled.

Fixes: 9bb6cfc3c77e ("clk: qcom: Add Global Clock Controller driver for MSM8953")
Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 drivers/clk/qcom/gcc-msm8953.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-msm8953.c b/drivers/clk/qcom/gcc-msm8953.c
index 8fe1d3e421440c42e50fdee1ccfc8cc91794707e..8aec5600e8375752a7882f15fb978bad5309da28 100644
--- a/drivers/clk/qcom/gcc-msm8953.c
+++ b/drivers/clk/qcom/gcc-msm8953.c
@@ -964,7 +964,7 @@ static struct clk_rcg2 csi2p_clk_src = {
 };
 
 static const struct freq_tbl ftbl_csi_phytimer_clk_src[] = {
-	F(100000000, P_GPLL0_DIV2, 4, 0, 0),
+	F(100000000, P_GPLL0, 8, 0, 0),
 	F(200000000, P_GPLL0, 4, 0, 0),
 	F(266670000, P_GPLL0, 3, 0, 0),
 	{ }

-- 
2.47.3

