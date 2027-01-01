Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811008;
	b=zGevjLrjyqgb01B1Rj6pHjDoTG6RnN7L1CF4wSytDtkKgxVSXkHCcES0GX+8GwghgVM6
	 dOpDM0nSlv5ohMmIN9UboTOxT+wjrHl51DKsC9CsIVKzzfZZDO55/xLkXbEc47vftS4Ra
	 J4FJIBoaIM6yAMt/5zCdEvrT2K4zN5U/I2srluzxJTFz/P4QIM+CIBkL1vHQnNc+eE7AY
	 rVmEpukD1m3J1iXAa+4kyyvSiQsYHJmgopDjUfhonjDEhEezrsB+NETL6w6BQjdcuTau0
	 E2si1eAthfnrk5LSeNVlU+cSYbZXa5X34gq7o02oz8OdUK+FxUa9c1HAT6y+mfZxb/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FG7IFKk+jeW5KHlVtYqaneDoxv8ANYGqRnPL125YAzI=;
	b=V7A3H7OfEaj98WfiT3hRVJLSvh0ZMt23KdLEtWGn2jwiBmTVfsvoRFcE56eXV3bOB/77
	 9769wdWtR7IzcpQp2y+ES6gsmOSyCoyK+CC3HDLG32aB4/uWu2sYs7UjE3ZnmoMTG4kJz
	 yQsev2SFq+7J2eeaXNnHScxA+aDjTOoL5PL/DgG8Y5QFz3+WVjyKnZcg9zhyH+dW1+wvB
	 pcdB9UpqdNvta/qj8JGfj2Bel2ozCm+nt+P2UNt2MgoiRFu69PeOio9M/6T0IzS0jujHZ
	 K7d7noZlANmd93KafLp/rt+N+GgbROo+vJhzYrvhuj17hGXdKzXhKJDnqKcz7wKJeSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="niks/9Z8";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD0E606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 13:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niks/9Z8
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so14043503eec.0
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 05:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811007; x=1799415807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FG7IFKk+jeW5KHlVtYqaneDoxv8ANYGqRnPL125YAzI=;
        b=niks/9Z8LeLQb/+Bnzt4BPGDwr62jS+O9j+GI8aMYaHQmpb0sNopPZ+vIpwU1hhjWR
         ERQ5xX06X0mzMF6xoVV9deNd7Am1gGXrg9d093UNJ3XhAlOzGxKyNvgL6T/ZLiIup53m
         /fCuZ9Six8Qd6qu1Ce1Jh71guol1wq5gDb6ZHaglOlOS1ffDF2kFpR3UxSYtgKqrpx7h
         dEt9CzjfiaPuIvHnvF2Qd19XL63nNUMjpmZ9I36FOGXWuHRPd2JthDf340vI8xlu21sQ
         Y3a959gLgHBQHyxDKx5kgans5KFRi2KLy27SlslN9TOmeW3lX3xsIuhI8FVaK/7HEQmB
         ZXXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811007; x=1799415807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FG7IFKk+jeW5KHlVtYqaneDoxv8ANYGqRnPL125YAzI=;
        b=dtb7/CIOah/v1U1SF7Pb50QwH8Qru67ulSHvAppGQ6RxKfwb78tf0xwWsQDyHXf7LT
         XyIbFQHTUX5XXP7ggdiDtPJrPFpMUGEcKaJ+n67y+IY5/ZhYTqudNuqNHzNGwZjPOqec
         W05IzUZqMY+yp3ru7i7s2yR7vRnRJ0egAkeGJdz0fNpkxdtvZhswiZIItyOqW2HMDmWg
         7wxBwTs64wlYNoaKbQnk6p1lvV0vq2K86mUV7BQCveCUq4jyRTMh1nO47qKX3Bjf/UPp
         9+CRDxpzlkFt4Mz6G3qeY8TZ1S+hOD1KUgAj3Gr/vBQUrxcig8aASbgPvLJ777Ak2svB
         6uZQ==
X-Gm-Message-State: AB4q+uGKBmwdWISj9OzMNRfedKYiL9WxVj0M4a5PoWkv+Andu0wReA4F
	dab8yCihHS5RqKctZEP7ELf53rVsmWHaC5i9ovqmsLOZa64zti3rVYDXDKr0Ytgv
X-Gm-Gg: AZFdTZdt6WGFzUPu23qXFdARCmnq9d+8l7G01BaXbu9FuzRyQ0DWBlrDkDUT/Nq3ZI5
	0/Qx7HZH4rE4uQgeDb/Vxo40Xn/FZPoBoG5F315kIJSOyUjU1yuokD10nByLBEpZy0sH0s6Rxmc
	uIS3YD4AN6IbEwhkwHsznSvDCbIw97m1iwOry/N9R7zFMmePComaDm6nWxglFSfe7piQyviHwZ6
	NZId83sl8Q1yC5lmRLYiTtkCOQxdA+cqbk1cupHI2WrxlLoHp4uRkfCIXfJ1CHZkweyh83iEFN9
	EIE66PL0EVMdMbtqZuQpVMqJDYqjUFgzhDnKnHpskqegWqYXwMmGR9eLWBOWa9sV1I2OXwDACA8
	Gy0MoD1hTqQXsXH4+2eyhmi5ZhUzK+kbxn3T5QGBebPsOqvonwjNzcvxiph/BTHbbTGxS1Xr9/b
	GLblCYwnjQZ/1LxvUym1Ixw5gK9D86SWCL29tRKx+c+5KRLFiBqUtyzPQQhw7m3bO1t1p7gBEG0
	OQzLgBr8/SkB3QFcppUQCqE1E0AVhI26XdP1IIoy2b67LhUCZOvIhjJ1oXqzZtaVGbhrwrfXgLk
	tpkFiu6VbvJsY+8fVlVqT6N44VN042YLJF7R1UOYZ1mxLjX47C4ZclV8/nQidQAwpp17IcU0voA
	IXSOVdqr9ZPhG1b5rpXxXgVjLtWU26vW4ceY0vHy0LyR/n6kNcP3Pkcet0NEuvDfBj0Zq7LkExT
	JALdRg99HK/eW+xMs/1hOT7lDy3+xdBFCUy5jIQRb4P+2ELk8=
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21e5 with SMTP id 5a478bee46e88-38d013b264cmr45753886eec.1.1798811006969;
        Fri, 01 Jan 2027 05:43:26 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:2ce9:a125:ebdb:8813:f044])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm67957928eec.21.2027.01.01.05.43.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:43:26 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	surajsonawane0215@gmail.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add SmartSens Technology
Date: Fri,  1 Jan 2027 19:12:35 +0530
Message-Id: <20270101134237.167203-2-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101134237.167203-1-surajsonawane0215@gmail.com>
References: <20270101134237.167203-1-surajsonawane0215@gmail.com>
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
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

