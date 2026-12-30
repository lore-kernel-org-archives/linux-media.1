Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640106;
	b=yDnEPe9dwVll9Yqv3P5q29tD57hDXr17gwzh6szyMcNBFQ16SGctpr2RVDD1dyMMeu9z
	 OqOZUS2vTnWRWqkR7gzWYZV3WphENHou5lUWuU/DC8nV7L+iKp2e0/zawY5ij6LcPnfgA
	 b7sg65gxp/vI8uNYr2lhDGF1bzxFXpvgOCOrpWDpZDoJaw1UppWtgvwBW7EuhN0dQQG9i
	 9IwyNxXJDzby41Qq39D+nLSryvG2q5mBeUx6Yjcc/q+j0Ck/Zibtyz8zLlBAqm2KkphNw
	 eS+FMf2xQGJIxzDkcoOezC19Gdqj/xOq+tjh2c5ayj3KvqvNm/QNAsDb61eO13Oh2sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
	b=RVk9MiE2/sXfqBtEfKKv6R8Z9Bduh5ZR9eC0z+ACyGdPfn818j4QzerfFtw9OSYcS7ZL
	 v1FflPyQwBqaI0bkr17ddkk2TZJxezApaaZvaxO/UDFhhu8cUqt26SJcmgBoTbxhCvL9/
	 aj6Qtv6JVKMQzBxo0JW7MEmc6cLpKQlRG1rq9oR5ZqbGJmSEflGl6OTkicJE5W26v2/G/
	 NBHjb5L2yjxlThne22qrrDvHEHRDeksI7dl5+oEMhj927X3FaxOnpGUo82zokWR7wrnmf
	 srBHvfaXieZIffy/TPu39mfjrSdIoq5pARGPezEKKvLqSsYyRocice8HiFyMDSPSaUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4H8HCjz;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F0F606A688
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 14:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F0F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4H8HCjz
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so13548130eec.0
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640105; x=1799244905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
        b=a4H8HCjzLUKToRA3spZqLSZYYCbSzYOWoSjNkr6drabWn4aolJWdno7R9aqTsuX/Ni
         QhaUXj2hvXnd7uvsIakPI1+bgb/cSelDs6e88FaWwzonCxBlGdoVo6tBmyKcmD18151s
         enWfX4OiAg+GUnz8LhphsnimJmWS/6sY7E2WQdVIXD1BgrjeM3vlk3QhOBW6kx497rFM
         LxqZAqfnG4MJbYUwSVH7+fw4x9MrqjT8q5tuu4uDmi5BGvP4UUOw6Zlw/t96HkMWtTnC
         Jh72iNRJTggaL6T93oxtK/Bp52UZDOuyqOY0x+rMBRTlBUNmDYdl71ZPiVBkZ0cEvwrp
         6x+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640105; x=1799244905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
        b=sMuKmIBYg+FHp6ql8kNC7Dur673nxx+TZy6E68UE5a+d/ssA/bhs1VDtCO/TdBKgAh
         vcJAWMeHwYS0U+7lyV+ITbBc5rEjx1jxI0D8WVdbsR//1u6PrkWx911bc3uv5lL8DTbP
         vLb1xwop4QAUYFl15U3fU+TBgTfyJSQY1TEvOMZfknQcGCVg/N5OMMwuuIu2laxhxu/c
         jRJOk0SSdVyaJfP7Tinil+PRXIdGSnCXEDiGj2XtLJ/05OqwJxPoZ47z9+MpjhXEDCbu
         QoB/oFGnxMuiLmLJNn/PpVPkShux/O9EBoYD/kM3jiMFlBtxWd+l0besKJll0j94d5DQ
         tccw==
X-Forwarded-Encrypted: i=1; AL+hErEoYl1ZweExAeuBkagC3JYJjf6HFBzbTb8qKq9al35bFIdVbli2UUwAI4noscSgephcsdt5sWUK340y4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5Cbofck9gbSopi4mijENXWsGE2MXyEZySdropG7xOPIs7sH3g
	K6KVUCdQpMHuNd8BWYuHF/ENd7kXrvrJSfLwu6F3pGDeQIAswuYgwBp4kEM8k+kgkEU=
X-Gm-Gg: AZFdTZcSh4cHsb+qynxA4W7iYhRtYoWrCM29F3kDiP08hm8URJgLZwMvB0nHbtoiUCZ
	6ErLUaJrrPDkFEdHIeS06loAB1F+s7wvsqPBwQW5K0fpV/IL6rNfGYCzFYRtPx169KN94eYx24/
	LEMYhCevHea7dbeIEDxQt2G9rXiYY0ItkUuBBeWfpXjhI7BVPAuGy6Wc9bgxZ8sS7YPAnc3sPBv
	c0QHt/M6dSR34RZFFFgKIeQROs8nYRbw2ADWupt81yJtcm6LwXFesuFNea6XUfdyfyIvT7RK1i0
	wGBt9r9/7SOL9nJQCjooQTqTzDAFSZum4dD+z1bfKKeFlgQk3JK6C0HgOmO4+Zgn+C1AlTGmnVh
	nYMITFahnaL2BSS8Jb8oYD2XUkAO0S05G6Kpy/WaRm/YJMamUccQRkYPhcXR97oSoRgfL/WcEOJ
	5bwZjMLcgCDRmJ6jlFE0QKe+hkq5lJ6oxqousvJSNUs04RctNldY4onCxNlrQMmRoGj9sp7dkRh
	dYxn95iEWw728gYFj6BY6oLEDnEftZNlpLtdPfLRrJQkUACNGAUZDiULYLyPQzZ8nCDHadicdXm
	vvSzH6wFjno7ist370VmbX/l5tOU3cKjCeapuaMPJRzHywcSqevU0d8mtWc=
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr39703640eec.3.1798640104528;
        Wed, 30 Dec 2026 06:15:04 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:04 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v3 1/5] dt-bindings: media: dongwoon,dw9719: Constrain sac-mode for DW9800K
Date: Wed, 30 Dec 2026 19:43:59 +0530
Message-ID: <20261230141404.155589-2-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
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

DW9800K stores a 2-bit SAC mode field at bit 6 of the MODE register
with default 1. Constrain dongwoon,sac-mode to values 0..3 with
default 1 for dongwoon,dw9800k and move default 4 into the else branch
for the remaining compatibles.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/dongwoon,dw9719.yaml   | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index 8e8d62436e0d..c87eae9ae22c 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
@@ -43,7 +43,6 @@ properties:
       - 5   # SAC4 mode (operation time# 1.20 x Tvib)
       - 6   # SAC5 mode (operation time# 1.64 x Tvib)
       - 7   # SAC6 mode (operation time# 1.88 x Tvib)
-    default: 4
 
   dongwoon,vcm-prescale:
     description:
@@ -69,6 +68,25 @@ allOf:
           maximum: 15
           default: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: dongwoon,dw9800k
+    then:
+      properties:
+        dongwoon,sac-mode:
+          enum:
+            - 0   # Direct mode
+            - 1   # LSC mode
+            - 2   # SAC1 mode
+            - 3   # SAC2 mode
+          default: 1
+    else:
+      properties:
+        dongwoon,sac-mode:
+          default: 4
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

