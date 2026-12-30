Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640111;
	b=kedOeiewr/00Xj7OZ282i1J5m3JS0sGq3NOKrqAnWFm2Iot25MQblCVOJNZ5SI6E9OL5
	 Z4lXoAFC8BsaRjW+bpTHNf/rSBR9xt2LWmfex0s7MTXx9CAj2ilB7F5c79PQNXoDxuqZq
	 MrlGzisDPHuBDWDDv9/3qs0LVcgHyXvsFrUd3PEWr71sA/WIIJsqsJz0DlJDQBmMnNc0U
	 Jvd696ouA0nHk4Ydamde3FRyiip5CGHLde5oojKN6Qx+p4f4VhuGs5ZB34mXgyiyYnH5r
	 RSYrW43aBspdBzOFIIbj/lZAhMcL/WIgsaSrdRt11tZQ0MxgTCiu3P5CfvJO4teadxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
	b=sDJ4kSk2sqlw4ZTr22ZyYv4nRLr3mVO3KrcMFgi+5ITXZPCzvCEqm+qV393cDbImIB0G
	 IoAQ4YDhHLEVuK8jlYwi8ZYftGXA2cLg4Prun+kG1b3bjdFeE7jAve65ReFWI/LCqGJVG
	 n63SmdyU1Ar7DdZKauOD8RL3A5rZ0d5gUDt3hBy/1s0rYlMWjR5ymR72MBN3ripLb27xg
	 wywc83Y0iU0jJKg9Gno/0aLi2/bjT33eX0OHddJRXN3ktPW3MlZx83AbmqDQo2grl70lO
	 l0cC63KAmB/H6pxrymYF1anoTMWv/Nq2k6A6O9gXH8XI36AkgyVAX3FPLV9iP7BCSQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiXbAije;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C130606A335
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 14:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C130606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiXbAije
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1e1a25c75d3so467682c88.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640110; x=1799244910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
        b=TiXbAije/2dbt9wYO2ZaFW50mA98+YSUL/5FmkzUUD3L/FB0X/8PeYZG1eF07pVxzz
         QkyAcr8Tw+2Kv2rkCp3wTq1qZ5keSZkY4pOlWQA1WiPmGDu6BBE+m1Wv6k3oIYMyIyDs
         n5gfbExl/cbTK6Gww+kqSV5EJvNX8DCQSzHd8jA7x68IzgZ2uliI6pbMdt9UVg+2oxTC
         S8iBbUSlDrzluEILDSiSgQsgYDs3aWlcojsqwQmu8M6S8u0yEckxmG2nibejtk8+qilP
         GBx/PJAA/iCUcd9PIq36svDPEpp5U+lnRz6BkGMNDULX55LYKgWGdmeqN/9+A7LgF0AY
         5OXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640110; x=1799244910;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
        b=wRB5HgFPijL/H8Uph7deO5XNwMoC7A6fv/FiERQZtAxb6B3flqPGF4Dvw7EvCeMLqW
         4mFwv5Vq7fuzgceMZx5xeMr29avvNSfrqCZ857Vvg71vXUaXfgo22re+hlnSj23d8M3r
         sOfxxxeL3vve2JeMbVydmN7+bpyewswYba+DNwGU8sIH75NL8N120CWSpFxvDa26rn9g
         tgc2V7uul3h3Ch/jcfAk45wE0DmmEknBhdH+DfrKJLgACEbVLojPWJnwCJ1rvErV7A+1
         /vakeR27Mr+noNXsLq0hHUi+mj8EET1GiKnd9vBJNT+Ql8ELWQj0Ry6Pvk535+vcJUmq
         SaBQ==
X-Forwarded-Encrypted: i=1; AL+hErF/ATg9r4lNizykWosLEwQndLsWtWoz6BaQzP9/T1B0J2tOn4RCdch45ae9iRlCYcneWAdFnPY4MbBS3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLFFvbGbWZm1u6lw/6cCPI9ZR/9Hp9BSpNcc8m3wYWmOgb+vSe
	Ssw2N1mJRgtr4oFjhh514klX8GizX3Ufo+8RBTFRaRor788hM9oOwnWN
X-Gm-Gg: AZFdTZc52jfNeirZb6j110TdT6PNR7uUIM2f6/IKEtv4fSaTtIY40wEsjsgVPj6zxI1
	fyq2gUiFjx13aCUyV/8FWOjsQuXsNal6TD13jbLkY1NSc1ELw6a5+PeJcml79rfHr9NQ8yVz2bv
	g37hPAFuoIIbey8ffAq6IoyFYK2AruoFyiUTYj0nOuWVVUIAja/xVyGyRHyk1nmIQwHnsv0GGYx
	rBYHwsW1gXg4rXGpSAZbjHe/Xj/hREar9WIRzpShBE0p7w5rJdtbDLN+u9ueJDAj3M6WB6Rq42T
	FKgzKKNTmtgIo26bgTiXvOcMGaI1TjevrbyGV8Z9cYBBBmDOwvIwQm8Erbx84hv8F81cCFexKMO
	uA95A7vICaIls+lb3wQywNGRDtPaq3xA18dd33m9X5cpn6QhEoMzIcDcwK4i2XtxsyO6TQYz8mP
	5ylYxgh3bvzHmIduC9Ae6d6nvTbg3DDxHEbQuy3P7FC950VY9MgbaCrsH3+J+h6zGDooUKa8aaD
	TridC3xSqEHtcAyZvCagMdi1o8sjgXcq8mJK5EfuReiiDe4kvEH2Y6DSGjsHqtNODoNlpiWCe8L
	XUiLlnywVIHwHukf8ubglDNNb7bsyeb7mwB3NC075AsEhzZ8vwbQY2b0Pq4TWAYg4Fv8vTL84gS
	gR29F
X-Received: by 2002:a05:7300:6d23:b0:38d:290a:a201 with SMTP id 5a478bee46e88-38d290ab644mr27085956eec.5.1798640109910;
        Wed, 30 Dec 2026 06:15:09 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:09 -0800 (PST)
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
Subject: [PATCH v3 2/5] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Date: Wed, 30 Dec 2026 19:44:00 +0530
Message-ID: <20261230141404.155589-3-123v.mathesh@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the dongwoon,dw9800w compatible string for the DW9800W VCM driver,
which is register-compatible with the DW9800K and differs in its default
VCM switching frequency. Include it in the existing DW9800K
dongwoon,sac-mode constraint.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/dongwoon,dw9719.yaml       | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index c87eae9ae22c..27c2ff4e545f 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
@@ -10,10 +10,12 @@ maintainers:
   - André Apitzsch <git@apitzsch.eu>
 
 description:
-  The Dongwoon DW9718S/9719/9761 is a single 10-bit digital-to-analog converter
-  with 100 mA output current sink capability, designed for linear control of
-  voice coil motors (VCM) in camera lenses. This chip provides a Smart Actuator
-  Control (SAC) mode intended for driving voice coil lenses in camera modules.
+  The Dongwoon DW9718S/9719/9761/9800K/9800W is a single 10-bit
+  digital-to-analog converter with output current sink capability, designed for
+  linear control of voice coil motors (VCM) in camera lenses. These chips
+  provide a Smart Actuator Control (SAC) mode intended for driving voice coil
+  lenses in camera modules. The DW9800W is register-compatible with the DW9800K
+  and differs in its default VCM switching frequency.
 
 properties:
   compatible:
@@ -22,6 +24,7 @@ properties:
       - dongwoon,dw9719
       - dongwoon,dw9761
       - dongwoon,dw9800k
+      - dongwoon,dw9800w
 
   reg:
     maxItems: 1
@@ -72,7 +75,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: dongwoon,dw9800k
+            enum:
+              - dongwoon,dw9800k
+              - dongwoon,dw9800w
     then:
       properties:
         dongwoon,sac-mode:
-- 
2.56.1

