Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223887;
	b=dH4nBwK0J1+Gnz+VKr+gVCAhkFSd/VHj7K/l6rsFrIoNyh2QZnW4Unq4KBmein4nOu0n
	 o7NZOu5Gi9dfbcsv3oXZfEt1xIyykHQakyrBqPN9h/nm1bq63kB0gbGsQiBG96gMb9o6X
	 F6+Rs6xTu39wyaoGViZXWBJ1zV+KLj+r7pewL2Vor2J4+2pfzBX5+TWIPf7XIHoOu7/h6
	 qKaeOH+3dCuwH8K03IyDM4qnAKOZiaPLo1uz/DwzHtluabUQXSRup0QBnS6QjIwlf56f2
	 ylVF/M9OVTLPzCoHG7SbSIleeJwcLeANDamLihnQiR4mElpDpv/LnMvX+uJGaJ0qaLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=;
	b=D0TYPHq+N5R/lcZOOKn3bcaprIuQKpvbKfqja3iz1gFKJyY1amlKs+0Uw1v38JrySGHC
	 6kCyeIwV4CREisYWwSjyhZFk7yeJrycKp/HIuCcos7IRbRAXR7sh/Ca+JwYmpK35RKTeT
	 +U3FsG/eKw5zeTDijb0D1qCuxUlqxPr2hcaxdGvjyV+1B9zZ5SBLOTXGwSiNRRqDXDfqQ
	 kaejjQ+e9WFEjsO7W+iwmh5suT6N3MxnjYzD6DLHrgdsfgIqfWT2NYOgUkaSFOzfIfMIq
	 0WJyBthwyDxHBUeU4+LrCFO+I5NYO4jaSrHN8P4Rs3bJk6kVQMLfgufHoVTDO+/fryQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=rKg8Al0n;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1414606A327
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 15:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1414606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=rKg8Al0n
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so8466168a12.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 07:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223886; x=1796828686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=;
        b=rKg8Al0nO28Q8ELbUjxmKDGV67Mk4XPOYuNk8O6QnjRMN7QW7pSylGqX6yJVKlw75r
         +GoOcC9Q6kzcVvNj21ZL0jBzqvcE8hoGYWaVq3YHsgqBnIl5H+fXgH6PHe27sayqRC5D
         zqcAm0MhoVV068C7tYAtRUukx8EJFj7izavzD30X7hJHe2rxvobPbUuvDuDgV6RjHu3x
         UubmaFPsjKP9lCe2sjR+4kfkf/TVdxTPUKfCzsVnKYN/hP3VAdELGaKE0gtwmEYIi5Mb
         59q9FTJIGHCQalx06VDUsHzXiqkRbtfocNO+Cjrd5MJpRzWe1yaLeaxji5mSwEYseAp1
         EY+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223886; x=1796828686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=;
        b=PZlS98bQHXaX4sJaCmHFXOkVq/QQkokmeP5D60YYHlQZSk3Q1Q+U9zsUGftKm86DCE
         mzMCUmpd9hsW0WNVfMb1GlL9JW8cb79kqsyWydnLUmgz3NhTCYAuYwfJ8FyF3No91BHE
         CyabiBA9xRfZ0iq8Cs8/GsJp4Z4ZMyFfBwWq1NSR8GD4F/wCRkwV/7IaT3CyrTtmim5w
         yZ95+14Qip9RC7REsbX+myOZsX+egO2NPB6uJz6laQ7ksJPbVAAqUcsIg3KV9/YaB6wv
         hI2pJU6VO9Vdu2xEwbIHNJgYDjk8PjQNZgk60IozswLFpCw6Tvlt7G9ZHS4nz6mhgCf7
         hqDw==
X-Forwarded-Encrypted: i=1; AL+hErGROJe5+DqDFPA9bvWG1Iu6uNVS+1AjiCEyXIcKIlMZgrp8CfuSFwrpBMXpw7FLt3OvuhOIhZ2deGrF5g==@vger.kernel.org
X-Gm-Message-State: APuU4Z87BY7r5Wkr9yjuhDqXjeCSVmEf+I8dXroVmbzYhgCXlSI3ndM5
	bABfDOqL7jHlQtjvQ94DKkvaEqeSc6M3WFky46/vcY3mah9BpJFSNAlaujy8CU6MG60V
X-Gm-Gg: AZFdTZefW2w0OrWTkUW32OSz3mnFUK0dam6MYtbbJ5WFnjE4GZzdJB56EO5Hr+KlK9c
	3HpK9jODIi/lzC3r70a8OcUPW4+dsRXcsxGH1d6bcYoUCkhMTixNxE1lsiIiYKDyRa/MY1yFTN1
	pnGQR6YffHLXvIw36WmCVwIL4AVHUM+xeZvWyiKbxj4hJ7rvUG+UZSH115CtxGmrYhV2fzSoWhX
	sUMlFE9jC2gudx5r3oThSqAudAhd4hckp4vN1OQYz7QP1oqHImUoxaoF1T46+gmJtv81V7IboHu
	/kywkIZJ4Qe3Lk6qSVxhTzccalopyqpQqoBRBahwbP3C9v9FcJil0h7oVsHcyLm3zgGFo727nVe
	XWfsKXQUktEj41RKJNiRgSdA8Ol0haPjgYd5YQ2SVIVAH70MznTByy/aLYvjcW8hvER3K8dkFtF
	9D24JbKjZf6zfM1njWo6xlNkFWAYRG1FGCY5jJBM6rHKI3b5CLs7UoKHXsrElpe9dfNtBYvz//y
	CLkrMnTtJmVtrq3piEuGUQvLowAHp4ZyOS4oXvZe+P8mqbJdwLz7l8bdY73dXFMHcGtwTzzK53A
	HbXY/XFl+HcB22MtsfdMf5uqSYMoVcTjWfqnLtA=
X-Received: by 2002:a17:90b:4490:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b41c7b606cmr41838261a91.7.1796223885784;
        Wed, 02 Dec 2026 07:04:45 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm29653786a91.2.2026.12.02.07.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:45 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: media: sunxi-ir: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:38 +0700
Message-Id: <20261202150438.174717-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The A733 main and always-on IR receivers use the register interface
already supported by the A31 driver. Add the A733 identifier with the
A31 fallback so future SoC nodes can describe these receivers.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml b/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
index 18b28feac..a93c54ea8 100644
--- a/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
+++ b/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
@@ -29,6 +29,7 @@ properties:
               - allwinner,sun50i-h6-ir
               - allwinner,sun50i-h616-ir
               - allwinner,sun55i-a523-ir
+              - allwinner,sun60i-a733-ir
           - const: allwinner,sun6i-a31-ir
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

