Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952270;
	b=uu/uUfRcnazpk5P9kH3a+GZFD2pu3LPwtiILuXAUszHVsvUNmEFRTD3hUNKlc5oodNXp
	 QyNs054gvPzWR1DPb0fINiKoqJCpCUB+xHVVkIm0Ff+1fjSUH7zy46snjIfCT79aSo+KW
	 AWVTY1UEIYeN6SE9Q6ypX4FB9yfIY/g31QKd8Y4owC5fTmajTJtat8yibw6rqYjybIDtj
	 2MpTUeaNVEgIQ4ozzFHoAXUpZUtdBOwqU3kN9aaq+kG0F6MS3fSWmXkBLUuOWUKT6bwmv
	 ejPXWHoOcDZUWsq9VOO6BixQ5ErFoq/fV6fCw3bwLz74wAxJJvYEr3Nrz0JRq4yE6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
	b=siJyHhqhMP0bMCJ/6fFIkttxEkbd7U8XYqsSaAwY1MskxjmkcxfZHqjv9m1Sn0FiL6cm
	 8+Xj2X/7wZMLmEwhKq8GgedoGUPlzF+AhIQBdA9RaSbmO2/iz/Qc7EbFR1Qx/te7U4lJQ
	 Ebku2am8ab2X2B6va859eaiUe4r4JPcT51R168963b2ApT2uIFoZ72Mz6R2TkxPR8kLdd
	 +rQht4ieJwVHfZjMphBHiusENZXfaXkbeOrnETT5C6uMiy+OTK6pCfqWYwFEBqGtnyIyB
	 y1o0RTo2Qb7403KVs7UyDtpRc/YaPKejXYxOkdzwavo44R6/e6MyoZnuf5O87nVum7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D45606A6BC
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 11:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D45606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so6393107f8f.3
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 03:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952256; x=1796557056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=oFeDmLI8mznGXOQH/gGfc8VVEZhuo0GTsiYBcU0ONxSw+dqmJm4+7LarCaQvE4frnj
         ZFunqRY+n2Dcd0JruWzxtRfLt43EBHcRGt5eBddkcchDFghNbqXHIhUqq16GdXjvlJuN
         elRYtTQwii2HbUhrHp8/WBuEhlMQ+CObJjotFoY5JjRq3fqj479rt3AmZ6fbNeDzlgqQ
         1oEcyjW15fX7HTrKWOlf4ivC5AjbAg6wXOtBJqdI1gaYXlW/Oir3N59LoStf1wOvqC1x
         qTP+4PrPD3nq5nHikqrgh+PXxMm7h0gohneL5nKFubSiyJ8W9L92a4pZKp2nFxLR2RjI
         pD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952256; x=1796557056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=fvnPepRpviNe17x6ECZJmcbHNpUlgIXR9V7EXLezWs/dNt78ZkX75lNEP0fVQCF5/H
         vS4yoIR5Is0XQ6v1zb5zI3Rmzm1ndA73KVlbLgAPWqMN07iTU8HuHKpSktGsm/KpJc8U
         SwJ+Q7fH3fvtxKpAo3TZuFlDKk00XJmJHndVYfJrbKSuWBnPpSctUitHnzTFu3uggxrX
         +QG3u+vj4SrjZwxWCHYSO8JCZP7bZS6nTfDXHYKHHuchRkT+uEz44DA2xlYGFEfR0sA7
         9zGx5ocjKDbNPjMQz4A4NCqX17OaWXtwgVWmbt+azV1QZA17ybstS0OojMALf1LwQUW8
         Bz9A==
X-Forwarded-Encrypted: i=1; AL+hErGlfvBnAnzhr0Pxmy1QUFvHVyCiQj21jYqO58p0BDxBUKdNIu3RdTQr2+l5TWEb0VonI/z5q7KWYSIOPg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9NXPg4AWxvQY5E1dwT5wzBbH5vJD4o5LZwCkcJt25PaCsbRxiU
	hGuIgN3mSKhcbNhQ/cVr7Lj7PY0noF2EULTmgeWmYlB+hOWUrij68UFiEAZGQIJZ/xE=
X-Gm-Gg: AZFdTZdxc6EZWZXomf9ucdpdT1B2xospzkfu/3Yge3lJe+RAOkagsxhZhcQ11ErDYOV
	bg7AO2X8QEfxFPMt92lyDot80LK0honXl3JyWKuxw/55bPZ+KWJ43vxt76cV7wxwucIBNEiK0Rc
	pCO1PUtaocK24jBxgRglVdLevnHJr/xxEeKfJ8s9+qUts7MAHVIfHdQO+M9FzgUSPh4ev/hvY4H
	7ZecrMLifpHmHEUggaeTeao2oPNI5FTxs/b2d0v8H28dGByyO9PQLNCToilKe2Fy7825qfNtOCT
	OocEbnrfcok8+y62A14VyImOG2CQvr02MMb8tvs7Xh7R0OO1JHwh7iAne1MT5vsrMqVfOdOysG9
	jofHWvLKgndnOyP+MwRCikYPbWFX5Xf0zNHkMp4hqy86VR1o/ORsxn43KX/WB9NZpj+Xl+lzWPU
	nxaPe1jQxSXyRo97VqZMokvU4rKLd/h3TyzjvnDXIFHKkq7CYUpVhZVvlJbq+ywLBYF7mtSuuYX
	CqRtQBCp4+1s6gvqRyj0/3eps6s5wxjV+eqXLhT3UjddJmDnZEemIYLQ67nfdfobvbPgVc8vPTN
	Ikp1nZlijX2AUUychygaikwCxJrSRyimBQQtKEzAYwqkQZdvjBkWlbHnxBwJd8yN8R1TA8P7Ev7
	wHItoNKhZyJqNQNDQ2RwGWyEZg+rM1nc+Nigfd5DYgdbNg3EriQ==
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr58068157f8f.4.1795952256014;
        Sun, 29 Nov 2026 03:37:36 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:34 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:47 +0100
Subject: [PATCH v4 14/14] arm64: dts: ti: k3-j722s: Add second submailbox
 to the C7x cores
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
Message-Id: <20261129-thames-v4-14-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

For firmware that uses something other than RPMsg for communication with
the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
 arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
index a59c3648d805..611220ff2655 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
@@ -86,6 +86,11 @@ mbox_c7x_0: mbox-c7x-0 {
 		ti,mbox-rx = <0 0 0>;
 		ti,mbox-tx = <1 0 0>;
 	};
+
+	mbox_c7x_0_client: mbox-c7x-0-client {
+		ti,mbox-rx = <3 0 0>;
+		ti,mbox-tx = <2 0 0>;
+	};
 };
 
 &mailbox0_cluster3 {
@@ -100,6 +105,11 @@ mbox_c7x_1: mbox-c7x-1 {
 		ti,mbox-rx = <2 0 0>;
 		ti,mbox-tx = <3 0 0>;
 	};
+
+	mbox_c7x_1_client: mbox-c7x-1-client {
+		ti,mbox-rx = <5 0 0>;
+		ti,mbox-tx = <4 0 0>;
+	};
 };
 
 /* Timers are used by Remoteproc firmware */
@@ -152,14 +162,16 @@ &main_r5fss0_core0 {
 };
 
 &c7x_0 {
-	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>;
+	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>,
+		 <&mailbox0_cluster2 &mbox_c7x_0_client>;
 	memory-region = <&c7x_0_dma_memory_region>,
 			<&c7x_0_memory_region>;
 	status = "okay";
 };
 
 &c7x_1 {
-	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>;
+	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>,
+		 <&mailbox0_cluster3 &mbox_c7x_1_client>;
 	memory-region = <&c7x_1_dma_memory_region>,
 			<&c7x_1_memory_region>;
 	status = "okay";

-- 
2.54.0

