Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485081;
	b=fFrdOZxF7WSi35+vYDcZkZPOIXGgGmEQ6kYYH0yx+WS/obbORJYLJXpXZxmKsqn78p+9
	 Tj6gpCtJAEfhhkvKD2HRyUWxCe00CEnTnFFiFBj5FOCmRINKqDxt4cRjNRnUspH/0B53J
	 6wx8/pih5DzhUk+tfUvS24eueJUbNNTMuvME6K2FSxT8UfjB8BIwH8P4PizInGLp4M1yH
	 EEuL7bY5y1vefJsvA1aDOwf08am39E4M84Kz8QbRb1hy+YZSjQ9SdlW1xHst3zrGWZhpE
	 /PLWwPVz53OITB7pyRvVbT85GNGzYITUcveoLkmaIMRU3at/OaFrb/0G8w0bW750EOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VBOCikgCTXuR2Y9EOWDab73NeQnXxNNw0MBl2THUgtw=;
	b=5HzcLzIA4thMFAecTjdtZqsW41mkjfsnOAodA4iYz1b9NuptqSl4AE2I6A0xPX+hDBBu
	 fWZHAcq/Dq8CfdxIuNiMt7keZyb7XmEVs1oyjgzLAF5dpZDke3gSheIG9RB3RP2MwOYzF
	 KYffGS/33szP1giWn3PAAi5CeEu01wWF0MEDqESJ2jB9zI1hKR6VKRpxJNvyMpQXKohhL
	 I+sLWJFfRMchUfH5EFr13/JEnTcVMB7XA72uc9RFxBwh3G70lOC8w5894WR6pQEY1w19K
	 w0T519+crI8QOBfCB20r27UVv+Vl24F/Zjy70yTUoQPUU/HTl8g5OIoc2dtXhjRvTIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECwDvJ05;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D92606A335
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 19:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D92606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECwDvJ05
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d1f92f073so2702674eec.1
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 11:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485080; x=1799089880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBOCikgCTXuR2Y9EOWDab73NeQnXxNNw0MBl2THUgtw=;
        b=ECwDvJ05lWrqlfMLn5O84b57bQIDkoDqCmaQvqKpTOm14QDIe0LK1eAM2gGPbt3HlU
         43lyBB2kIDulll6UUsgxtUPW2H8zLUQGVihxKH4n4oxve5yOFGF5quWDsEbUI1J1rIk6
         r7W83rrdQ/qMYxOa3HGKDlM1gZNRIM7HCRRiLRXRU1+fngrPPg6JIpbIOzp9LTnOGpqt
         xmrD1DjIEAaPtS+Ynz5x0JSaZ0LMmr/IItQvcRL5I8WcPyiT9vhpysOFKCq9NcXxveSf
         hkKsTDW6E9uP/nl1UYvShq20nvuQ/H1dqZwemlLW/7zKN+/z+11Yn3EUk+/l4I1JzlNq
         pu2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485080; x=1799089880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VBOCikgCTXuR2Y9EOWDab73NeQnXxNNw0MBl2THUgtw=;
        b=qUN3VxFmTYEQyxzba8yzJ0+SKffL3t0mc0Q+gGAvz+jQWZHE0k26scNwTPh7taokOX
         dWSezNXPgoKMQligwGsAIksT+JyuidpuefZBA5x7zt2H03Dy8/eY076mXXAt++bLmYc4
         S1NMvafpDbSX1u9YbJbHwymbAr4asLceJn9ZYYNroGSC4oSPa0DDNglQMiRYz4Ve4zTW
         D9r+qi3vXm3lvuZLpJeiM4Dowwk3tbzA9Hd71pXuumFqbddJQX8ntX1Czdl2XaMwCZpe
         xUAQn3lPoyYN3G+Cd7KAFpMpKj0LSd275j0+JpKiAVCgGMjvAMguRfio7r9KonAJgeCD
         5hkw==
X-Gm-Message-State: AB4q+uHvLwZoG/1nCqDCiwShWRhflD07hsfje9lwFCWmLz/NnsrZGFBu
	C9Ez0qv/+iXDT5AKxl8wKgpGVtHhfvaSMWSTN1dm1jdDt51ozvL0USPMsJ0eZHqj
X-Gm-Gg: AZFdTZetCXk0lABnGpDTVoZPY62QKCzbwii9YTGPaCftryJ69qY6/K5o/hZyJoTQG8p
	qo0ouHPZgMjP9jESaaDyTT645IfZfaSm13J7jNreUuGIBoILBrq7HeRDQ1VLcSCWWgQuxMcB5pb
	HZVoI8+PkQsFV7EtjYaR4ZFTYx16xPGS3X0VIWIi3jjx9F2dYeJjtJ8jWEf6mHzaS+fjWoq+AT0
	L0foauX2TtxyNkWxtir/LCkUwRjmPivnkWHZ6U+5Wtf2i6Sya07CkqhrVFPJG2hC5wavV84Ydp4
	D0/jdoSFloZcxtfs94WOE0zDZ8GhOoVemK6qyf9mWqhUe5h6xmYvY2z6w5gbIlAlJggS0A7+Aph
	4X5awvyWHD5CkUn/7QNcvMKegCVg0ZztC30zWJETh0xV41QrW/1DPurB7BNHTiTMeBrfAxhiY3R
	v6MUnfqTRm4Ysn/5EQo1iPPD5g5Zs4dz2eV4dzRgx+iBL23aB0wE7lafCMvnpmZnX0Rwl9RE6M4
	ffCN+ZnTVohv/nJs9skUXfb1uulkXJ0rs894VHaHCNm0tqNmJQZtnNVicMSrZgcr47jWw0X0ach
	MV2Eyz75WV7H5y1p9+W+8lVOvjgjf7hMZf/p4INHKTBfoXaLiMscpioIRBOBT3WDShNbfAxn0rS
	SE6ekfeoQQsxf7QVsbCnUCbwzieleaJEsBs0hnm6habPUZ4/WqkRZJPKJgZFZioTY3/cbH2MW1k
	VxBwQO6XaZwROHNdsOlHs8y5BmlVL/zAv+Wwz90azyOCs20Y/ECImHv/3PMf5MUtca8OQV
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr21191610eec.3.1798485079994;
        Mon, 28 Dec 2026 11:11:19 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:3509:9372:5047:63db:fde8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm109020719eec.24.2026.12.28.11.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:11:19 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	surajsonawane0215@gmail.com
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add SmartSens Technology
Date: Tue, 29 Dec 2026 00:39:59 +0530
Message-Id: <20261228191001.19030-2-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228191001.19030-1-surajsonawane0215@gmail.com>
References: <20261228191001.19030-1-surajsonawane0215@gmail.com>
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

Add vendor prefix for SmartSens Technology (Shanghai) Co., Ltd., a
manufacturer of CMOS image sensors.

Link: https://www.smartsenstech.com/
Signed-off-by: Suraj Sonawane <surajsonawane0215@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..434ba01333e0 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1593,6 +1593,8 @@ patternProperties:
     description: SmartLabs LLC
   "^smartrg,.*":
     description: SmartRG, Inc.
+  "^smartsens,.*":
+    description: SmartSens Technology (Shanghai) Co., Ltd.
   "^smi,.*":
     description: Silicon Motion Technology Corporation
   "^smsc,.*":
-- 
2.34.1

