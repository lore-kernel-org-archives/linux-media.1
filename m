Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952223;
	b=pQt4WGEGrlirFNsD92CEGY62km3uX5m9ppyVJQgO1uJYiFDN6PBjVJXaCc7NKNO2syvt
	 AGXuH/fwklizWo2xt4GM2PBbyynjHJlmgUr5JJ5iGvyLY6nZy8IDPJk/4eahgGvhqrih6
	 stSplMGUkMZMrJ4jdCtDq5UjvbExWFOB3OKo94Igk0Yw2G++JFe/U/u4yUDvwvdiWbyp9
	 fsyPgdlaE/McKt2+94GuPTLIxoToE2/8FCTHuZUUBnWol+86RCCdbNHijv0UnOJiVKNSa
	 MeZlWi9S9zjSWBpAR9Pqx2aQ77847GFPixJZIjGoszgiLujIylP6e5utJ1V/YwR0oiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
	b=r5jjQcOF9fJBaT12BWKTBJO1Skih3c3gnvt001llKOWKsEmy743Xi8ATMMlVeM2VVmOI
	 yFjWucvwdaY0jQebDekpZlqaiaV5EpNEoxZFcjj3nqndqD2bC4bexySm9JiBWJhlF3BeJ
	 NlUlmGFhmpl5/KecWpzz28lTPiNHWr/V65TauguKtiOrMCyg17+9qwtlrfppo/wEKVp8+
	 WCOsdgtT/lb2caKdwBviyAbFAZpxC+x3di456VQHmAgaZ2vaikHq/y8V/koYjR0rwRsJb
	 kJ1ZaKCVHx8Tv4fm/WcGr4aJlMjW20CRhs8Diz+E9TAer0FMpysdp5Dx2FJu/hyqEBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6C1606A6A6
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 11:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6C1606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso90860495e9.3
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952221; x=1796557021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=tBqXujLN5IgsnoMGvTEcZWystbD2AF3bL8wlBlyWukEqHlRhPZ7mkocsgSbkAzd7VD
         BUfojY//sFqWT0TfKXWKSFFC9+DHWVLW+LeYPuNWCE6hD7UscdB/0r0pD5kAkXWxI9A2
         1Y5EwS96ST9fIyai5TAhPyiVlkqG5k71dGTxHIrFe9HYirGPww+V4PUaBflf0oDngdaE
         OThajX+JYiVXbNEz8eIJnAS5h5bcl25i1WiXePnO6GdIu1a1diLQEVgHM7KokgXsE54o
         6KH9wYyUuh1ugxlEbko3fJCKr5cQlP4V8L27b3R/Uy06Y22lqhiVTYwKghilZQ7v3CGD
         bw0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952221; x=1796557021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=vwQiZFMkNWeAvxFOHbnSHHwL7oDnLxubQPx+PGUVdDP7ckscdQpfWxTgnYkdO0s6c2
         SpKe3Hqf+RLqZQs7sWDQaUiZ6DomB5tuddxqlUy2Z3X8v/8jG3uVWHNi7nGTuGCkWYnD
         GOjkyEipavLOC0AtBfzNUXUj8bYeLDHmqp7yWpyYV/TMCjttaGxFviXfcBfy44B96+xO
         nNXF6OFSYCn6Xz5+wOHip9TyuHH9Fz6YzIDH/68Y7MQ66SlocNLI8JgBiY8eX3osb3aC
         VAIjD9XIuz3whm5db3kPr2XXlNsS9zq+hIOGGo4eAEvdpCwlaGKS4iDkvxTTwE2cXxQG
         iiIA==
X-Forwarded-Encrypted: i=1; AL+hErHFomQGlc+WcNNR3yOBxXB7q2w9Caz7LdOcYEq254knaT2+jCIqe34xNiHmYqBxBJ1JOuputDBu6SkoCw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/91uQQuH3BCghj05i3S0bh2nycVie9/EVnebadL6RJFn4BXZBG
	nGWqIJg6P0WBzt/v3r3E5xsQXBwU85RfN/2v+iLmubvGGWvpA0FMmA1IzhphPgxX380=
X-Gm-Gg: AZFdTZe8XcF0VgvybAfRZ0OLvhU0mE99CAaPL/Y09LsY9oaJYYzX9ygLw0WSxFr/8+8
	02fiVZMsB/oijzORXdRBgPLaCp63gmLsHHuYHwqRrOSZt8yWbbwj2nnYzDqbqqz/oIxulaOalHb
	sx3Xbal9IMm7Uq1KN9/EG9GaJbK33Vsk3PlkYb7mQHUDxCFJT/Ythe/zyzw4GdYSXaS5taQAMsV
	P7atQ39LOnqyhwPVbZmotzR/k/d6nVPwNy+m19YdQ+Q4V6G5suPTfw7bgFlElbhhLYkEjCIZHTp
	VJg/bLvklPLs/bi/HNFzskovWPtEPJEHYrQAf9i444xplLiddMaPaBXlVCLdug4+I+fBzP9Fd1V
	TNceKQS1+v56LtNVKX8LeY8Ypxym3rPlFYd3anWkJalwlQQMjlBJ3f4BqbguZdhinbB5rxoA/zG
	ViduB39xxB6ARHNgzJc4jrS9ge1mI9kJffga0Ld5vHCE80J4WgDmYcin43RZt1epN77kllGdpDM
	m7WhK+RyfkNecTNhK5QNZWFB0I57sy0TvMlwNG+chAXJZn7jhURG7hTTgZtxRjI0WR8fT20/jEH
	GDayfJHuE/V7/M34tZt4bX3ry2V/8DCyEClAnmHVzOwLCHvkLCDuPPEaAQy4vNjpKSj93BUVlUb
	npQq9sBkx4Xr9hPAYlbI4zrShiBZPEekHg3W/EVnNOSBbxdF4Bg==
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id 5b1f17b1804b1-4bbafae24acmr202647815e9.33.1795952221531;
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:35 +0100
Subject: [PATCH v4 02/14] dt-bindings: remoteproc: k3-dsp: Allow a second
 sub-mailbox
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
Message-Id: <20261129-thames-v4-2-003b1e3365bf@tomeuvizoso.net>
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

Allow specifying a second sub-mailbox that could be used by the firmware
in addition to the first one, which is taken by remoteproc.

This is required by firmware that doesn't use rpmsg for their
communication with the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- List the two sub-mailboxes as items with a description each,
  minItems 1 (Krzysztof Kozlowski).

v3:
- Initial version
---
 .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 278b88b7f906..61aa27a6bdb8 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -51,10 +51,14 @@ properties:
 
   mboxes:
     description: |
-      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
-      communication with the remote processor. This property should match
-      with the sub-mailbox node used in the firmware image.
-    maxItems: 1
+      OMAP Mailbox specifiers denoting the sub-mailboxes to be used for
+      communication with the remote processor. These should match the
+      sub-mailbox nodes used in the firmware image.
+    minItems: 1
+    items:
+      - description: sub-mailbox used by the remoteproc core
+      - description: sub-mailbox used by firmware that communicates with the
+          host by other means than RPMsg
 
   memory-region:
     minItems: 2

-- 
2.54.0

