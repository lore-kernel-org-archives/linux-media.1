Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572208;
	b=25PP+7grJuuuuSkW60fExeusIvxtY5eXpvjCv5UGRY3pCQ8fgYT5qphrINP8NoVdqLhX
	 rksV/MIRgfRfpG6ssfoilfVFOMwcuqriHjZIaQKRDBb++3daAjy+amq9F0lkcpE+PYeWp
	 RD54S2jUIfpU5OpcpzF2T5pFFjpGNMb4Ghv2M88B0vD0OT7BGnDp9t6gqfPrEGcFtGjPf
	 4m4JWUxh7D3Z1wNUFEfJzwFVQmEx/a+3DT09O+LzYWiVWLfcXFve79gw2i5QJIjcPHJFZ
	 4XRRsCYqJLm+VlVTyURLkKaasoXrtODIzot28uwSvBUlV2645CYjSC2AQMMx1AB+oXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
	b=fmdQ/PHyU3U+YtTeQIfEikCZkrUwtluL/TT08OasQ2vQJ/tCJfHAWGCjz/gzGUTueAfZ
	 AT/tiAZm2c+5//WtDfidISxASW/8jhIXZ0yFEGg7Hz/8nEoxOhKAxer/P9mrCA5N20q6+
	 W+zLI8u2CY1IsByc65YKiY7J43l8JA98BjmSa0xOpI3DFr407Dbdl8BRnJhE6dFv/VJpA
	 Ff1+Nw9z/RkkZVvlohnqchXqklmmARq1MVihGjSwK/ghVO4AAkQVV6McYgLoUSR+uDGBz
	 bn42BlB6dTg3zcynmre+BlQkZTs+/Y1cZJR4mkpBM3FDGE7zFJw4Y7xyAUTHHAVyKyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idku0tuK;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E887B60A2601
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 19:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E887B60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idku0tuK
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-7309ee564feso4525307eaf.0
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 11:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572207; x=1799177007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
        b=Idku0tuK21ihAaVdvI9IwtgO255b6XMYXjDQtuDpwaim6NbHameDkHhhR4L0dlab6F
         mOe4Cvcd7IyzugMOGNBQEB28l2MFa3FCt4Y6icAjF1+18lxHVway1g398tAW6C0su7a/
         wGyaN8He5luD9qWnvHB0L9uIky+Icy3n6Xz5BAF9w9ZRwrc2anGFWTDvZC4FNltNzPc3
         U/aDC3L+GSm2h23oii26drOU4xGNHv6iy/KbS+XlqAAMXe59sb6Up4zl/k8wlbDpNzXL
         oJAp2BuNPeZ6S4LcqcDcw6VSKHSV+pqrFyOdZLcnMSL0b3hp7GzL5mIds/tQRa9nOAlk
         HgdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572207; x=1799177007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
        b=LZNuD5iExKGa8lHFS4uFWW8v9V5h1s50yWpy6NeJdI4wX+yDX1lhAl06nwvbO0KH4a
         mbir8vaoJ7QV4kBf9ylWusNYh7/RanTWO6wzwovfw1LBvCy/Kwip62EFadRPtZrlZ/HP
         nYOXIgXnxFuRG3xgeIFiamBWD/jLhVdg0WCs8r386bPTA+ddlMdeSPBTdcgana741dhY
         rHWOFJdI+1shvt21Av6OJOmYSXXE3W8jwdgbu5zcRxmAp73Bpxw3cBocIW6W/mLfmN9j
         CADkeIIqqW+mSu6shwNSrL7bWBbC9j17S9dEzy0jWKAH475/T6sG4cEsFWHvl4+qg4KF
         xytg==
X-Forwarded-Encrypted: i=1; AL+hErE8amE96bOIFZ655k4j75ICOrxsLfbKrTOzqxk5Q3KB634TFE1vEwneTP2HQ9YInji1JqVQl0Fol0ELrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHuxSrQq23pd/tCyTWDuL1hX57hjl0yN4sAJRQ6JEbk31UTW7LW
	elLM02+G6XcD0L90gM+DFNf0sge4e45FM58tcr26ItvCcq1r5h7pOb8/
X-Gm-Gg: AZFdTZfhBVEF0LbCP4/MpL24Pcq5cNrkzdkBub1RxmZ8mtvUH7e1rJHF0WbQg6AKyB/
	xiEmEb9PL+hTBHDdEk+crQ+j198XdtAD7Dk7h5M5mc8c/qhUjEhBwYZenWLLHHGd9GQ0mAdcny6
	THaotjipem/x+T9w1S9tJz1JwFfuUQUyvM2wj9M99wRM34NoeT7cw0TuNT6UQJJo0V4dQqH2wtt
	f2kVxfQ8tulPrs7wphMJWOoNySq+Qr/T3z00ErD+LWMQm+451wz4HpdBB3glLaKLIXxDlcTHVGG
	T+UAKgoxCdCuVbSg9kT6kyKdk/Ezh8TaWAXvAbcBP3aGDF1nE3XIM+CulqgrJW0HmnhAzfx9eiu
	l7tIye4KZaRaXTsgBXDd674VNYY6s2FmeXY0kjmOXPFrtD36OceLIqcoPr7NEMYxLjPg5nS/qST
	2TOOPK2jV27IswChaJadOO5WJ0/CWHRHyVwzjSVBJF0DIvY+Mz/RgxTlC8dq60QfbuYi0zPuSwr
	PttlK4MQYx1B9kVzzXDQ50RPSdroQi0rJFTvyeP+TilYVDPuox2YT70P/ja51iURrHWRv9eVfqp
	c1kk4tVEratZgOBazgqe3wc+RJpxndyCMp2zR+hArljSD50911GpimMdKVaWNFux4zVV+y0Wdq5
	xIcND7TuknjJtDlhGkmW8OZvQBqdi0axp7d4hf6W/
X-Received: by 2002:a05:6820:4df7:b0:723:9d30:4f8e with SMTP id 006d021491bc7-7396a71dc5cmr14866453eaf.13.1798572206531;
        Tue, 29 Dec 2026 11:23:26 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:26 -0800 (PST)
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
	James Reilly <jreilly1821@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: sc8280xp: Require nominal level for CAMSS
Date: Tue, 29 Dec 2026 19:23:20 +0000
Message-ID: <20261229192320.30-3-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229192320.30-1-jreilly1821@gmail.com>
References: <20261229192320.30-1-jreilly1821@gmail.com>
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

The camss node requires no performance level for its power domains, so
the camera does not raise MMCX. On a ThinkPad X13s running 7.3.11 or
next-20261229, the first capture after boot then hard resets the machine
and nothing is logged.

Require the nominal level. Capture then works. With SVS L1 instead, the
pipeline fails to power up with -5.

The problem was found, and this patch written, with an AI assistant
(OpenCode with Claude Sonnet 5.6).

Fixes: 5994dd60753e ("arm64: dts: qcom: sc8280xp: camss: Add CAMSS block definition")
Cc: stable@vger.kernel.org # v6.9+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..83f0cf0c9052 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -4583,6 +4583,11 @@ camss: camss@ac5a000 {
 					     "ife2",
 					     "ife3",
 					     "top";
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>;
 
 			clocks = <&camcc CAMCC_CAMNOC_AXI_CLK>,
 				 <&camcc CAMCC_CPAS_AHB_CLK>,
-- 
2.56.0

