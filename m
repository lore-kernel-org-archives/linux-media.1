Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952221;
	b=H/dzUWaAi7pkv9aZEW4R5PlZNJ/mpyX//y38fEK3gh1j2MgdP2fyFqWWXy1SS7Y8RG7F
	 Lcnxm7J+4/hXi9Ur1DnRA1898nJ9QlRfhs/dCWS5dD228f1598x1SeVdUAHVO8Qaau925
	 o43S7/8KN0Ez+oY6pkJbhP6GdH2C/GsDbG9qnysD5J1adl5FPjreUf0dgS22zJAoYmYzy
	 5EEBkYBsj6fDFhvV5WuI/ksrry9h0xNMMjtQZ27NH7okc6CTebf1iPbz3xMuEz1KJxKtx
	 u3IPErMZ6HJumBIIeqg/kgc1yxveKAPZiJLql2aAy3C+z38sDwMEW4Hi3U9yrrUuFmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
	b=uafCukEARTOrwjCl09fo3NUwxJLBEVgaSB/f1P/qbE9ya4Ifwzp2OL+MFZEc2AAu8/xz
	 /DhMXuXrqKLILbH4FF637t83tRW2l79Ciz7iMPY8BdjTppjLZm9l+DXqNFRHa5Hi652qf
	 NuaQDFa/XtZZSN9IKmZFj2uH3tm6WU/99W9RQbxVU+gm2RXTg4cVMKmqG5mFAmuA91mCt
	 4Z+0e36Idm2v/qBhZLiuHNd16NQFG+AFJG+MSE9LPhPiNX2+YPmuJNaNMXKY2561cu66o
	 b7uXBlXI/Q2C9B+dmAslOCPuMiYTTh7Kwuk/jYoPeKcNrrCDmu0YECNpNcAL/ZaMgmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4927606A33A
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4927606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e47347279so5762258f8f.1
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952219; x=1796557019; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=cS3GBw0fypg2UMxtiMDBFyWqRvpO/EH08GEi/kL7F2NTPmkDOd0T56ZMengB1NWUX7
         gxy0yakPlHUYMJlWDEtiLVNovnI9ZG4H/72TaV9n71ROZKvZYtly6nII02EU0AWca3SJ
         Q3BkmH2ih02997VSQkpZz7ipzaR17fIOKITdtaOyPC4TsTJRjnLow9RScRI/W//Jw1xE
         tBCmTPVwWje26nHnuWbVqcpomYKWDwZvLKvtwPkonYKJQn79KvqvJf3FTxmiEo+PNeGY
         A2DhWgDL+ZSOi7MQMWxvOVTVK3G5I0PIVhsOaZUDgnVNcwSXvWJGI6V7EBvFbK7acLed
         TLCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952219; x=1796557019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=D9YoS0wKjrBxhr1wkyVxlCYTzbDYzqbe0O01ZDGmiHyASB/1OaAcR6kmJ9jMeIBCAF
         gswFT99AaQ+H4k5AfC+uavNG0kf4+Lo5umfClXFFEvkFMW10OTTp17w9u5OImEHLq0/d
         S3Ndf3j2jT1imrhsk2iv3SRW5PPFse3/6VuXiAk7uUv7z7r0pWgxgJSBsztXojIIcIFi
         s7Rtm0J8temvg80U0qCVN64nkTnAjI6TKsjBg5/mNbqu923cIIyLc+qjVBPlKUpVDkU3
         lIuosFzydo4up5W0wLsiVD60couive8LA1WJ7DEWuibgykywOum7o4b+OklY8Hk+I3TW
         hqkw==
X-Forwarded-Encrypted: i=1; AL+hErEcMnN1V70AriezimtzqiEg5z0AEWxeCKfBHOQywsfix4J28EJWkMI6jxNNHsj31BdojXD2kFl0Jnz3dQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8YOBU+z/tBS2o8BLU8Tm0Yq1rNy2KW3RqOy/tsRklhj+EVgCv1
	olTv66l9hBZijMQRCb5HXpc4q7r8PNSVGlZNGrCsX89HVS18PkTp3ie8xQmRipt9hyk=
X-Gm-Gg: AZFdTZeMjPD/f5cdtrl+8WOXXh+HlyVGnWOKsRWXJ2Y3dvsERTYN78ZcNGW8VwMQi6u
	BwZRjkYWA4Ns2+geP+W7tlrvfbWNPyoATRvj4yb4o7NQVyN42yixVTV0IzgFUEVhjScfVICcbU3
	jkjT5DpBtVKyvlqNKwhGXbivquqbBNs75oH78JUOfO13N7/73/wdIHyJ47mtr+G2LVNZ6aUOrkD
	FhWQ7OEQxfGLdRZT6qLywoTzQMUkiYJLx0So+oarwc7UTJL//9R/g25vzyuJMQnCv8EsMFgBJ0v
	eEIsrLYDW9zclphFP9aZ6LTNuLu1NReyIKNA0EGlHse4vFhSjjsRXsPWcePUBQaoai0PHz0FD3L
	TxeMlTri4zYpNqn2cNcUcGWr2TY5EkEudHUyvv7sOAIei3mzFn4r76tSHDyuliGl4M3TMKnDea4
	8ayck1obD596tkyuQut1G5+b2e+6/0XYbyxglVySZs2zz0Pa6YRluXp84gXhvaEXUr3G0XvmV/X
	SVrOXx2UTXnVAkUBgQAh7oHq2gWzN3vpbP3Jinz0tIbR7eQ5SqZ+781pDTIV9aSmqfUsU1LRJ0b
	ZiV6kQ0W22R4U7qQZHIt1fZsRdjslkVa0Vx86vo+/muR22vJSuFA7G04Oqroj7F1C05EI4eL/Js
	rXiFvD6pZUWnT0B4UGgs9L9GL9pXV2V328s+ECjCTHqh2tNEd/A==
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bb88940f1bmr599635895e9.34.1795952219141;
        Sun, 29 Nov 2026 03:36:59 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:36:58 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:34 +0100
Subject: [PATCH v4 01/14] dt-bindings: remoteproc: k3-dsp: Add the L2
 auxiliary and DRU regions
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
Message-Id: <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>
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

Besides the existing L2 SRAM region, at least some C7x DSPs in K3 SoCs
have an additional region called in the documentation "AUX L2 SRAM".
This is just some more SRAM that is accessed separately.

Also add the memory region for the control registers of the DRU (Data
Routing Unit), which allow starting DMA transactions and polling for
their completion.

The two entries are optional, so existing device trees still validate,
and are allowed only for the ti,am62a-c7xv-dsp compatible, the C7x
generation that has them.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v3:
- Initial version
---
 Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 8b1ed384ef22..278b88b7f906 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -122,11 +122,17 @@ allOf:
     then:
       properties:
         reg:
+          minItems: 1
           items:
             - description: Address and Size of the L2 SRAM internal memory region
+            - description: Address and Size of the auxiliary L2 SRAM aperture
+            - description: Address and Size of the DRU real-time register page
         reg-names:
+          minItems: 1
           items:
             - const: l2sram
+            - const: l2aux
+            - const: dru
 
   - $ref: /schemas/arm/keystone/ti,k3-sci-common.yaml#
 

-- 
2.54.0

