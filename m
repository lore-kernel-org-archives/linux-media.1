Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450459;
	b=QfY50lHF4hIp7nfoPFOBbgN0bVo+Djkqi/UhqbTx8xlztJsrjF/G7y0BGb1nRad0NPaN
	 Ypmjy0g1SGI7tLq3QNjp/e8Qd69rKo0KFtyXdZiAdn/c1ziOq46LCc9oZQAXHf4NpJGVU
	 fJhc2uod7+lbq3JX3IamxqEkTYdhz2WGJO9df55w5Hx3r9Utxr0135aE+zt7MdW73EagX
	 L0gpyMmASBVR/YM0vG/7/ERxOc559hJ7DZ5K4Ww9G5BIZ7MNyWXv8g4aY5D+lmYo8djq3
	 ORr+4Fr2KWMvqWHuM8GcvEQ9yX6OWhncgDPpcitk4mvVqoFso4MqL0Bc91T57LMCxUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s706xB1ev89q1vGvs2K8Uwgy6EWBNhEJX0zajz32S4Y=;
	b=wHO2t46/ZIRbOpxpZM504+3GZrdM7oGLYAGCOXtFbhn5fG0PDztkpollLkXDwLk5DYhb
	 7bGPvicriVxKAFiqXLtfJ84BcaJFt84zsjId0EX0JkdkIwkQ89oYoy/fnnt9bjcNqaaOH
	 xZf13JAiVSQ8ar/Y4o4QXHkKBXkcCMH+hTPP73HfqT0saXgHG5k76ju6ink1WOfdsLw7n
	 sDTH6Ub4YSVU/pAiMkSuByiUZQQ/7nG4QswBXyYpFQa4V6wjGj0cFYClRyeTG8vH4Afbm
	 MBXLu6yaXJBabkmVJM4kSwoXxvkK7QxLkLoKcbj/DrcIVwT3VcYakxAP8gbyxhEZzSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYa9GtU4;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213E0606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYa9GtU4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso178455e9.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450457; x=1798055257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s706xB1ev89q1vGvs2K8Uwgy6EWBNhEJX0zajz32S4Y=;
        b=sYa9GtU4NFDQ/RBjYtCunjbZgnR0Q16WCJdg6UBsrBsjGgLuoaKH0S7Hf9kEAMFTqo
         zMAB1cAk4BMfBbWWjRPmSI/uiOTDiOakGev7yPxsqqyW0qohVJi8f3TQMQLYa+YohyHF
         0LoVVnZL3IVD8rUFIPBPcWkbCHdh81e+wE9ON9J1Ahq9cOnljBB/difcpd9BD9gEABIF
         LnsLDZkV5hwS0DbCELggN8UsgY0I0uBZGkVCLcKSnQyXNEjPlSeIwtLUClY/AtRTvO90
         dnHEVSCKKfPuwWXBhbOLbBvAcCkaHKg/zK3k/eyF7hyFK39I6tQQ5nlasroNozVhk8TK
         uuLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450457; x=1798055257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s706xB1ev89q1vGvs2K8Uwgy6EWBNhEJX0zajz32S4Y=;
        b=SyZoNxdmFZHx2OGyX7M/CCFVjl7Uw3CU1QSF317nppd90fcPTGmfGwR7A50yezr/Qh
         hDzu3F+1mT8QKSNs1X63pqaCYRx1/xTFfokjAseFPGZBLHPyWkUEyPFzbKZll+cfAPs3
         PZxW7wkjwIqtl23nHsxSNESwB5k6UrwkVEu5zlFy+HAOzMG2676tb0rGr+dGL68D0MNS
         aKqMMlKS/26TY1SVSOUUTKRS9AsK+KEJPL7Kqn6kFmDRHsKfISUr20cL72RJg3OuBN6G
         cWxR3K5/DeJMH2jRS0XN9XpRS1GdHbO2L4rN6j0RBV42IYVYFjlk9nQ/9Z8CB35N34zv
         fSBw==
X-Gm-Message-State: AB4q+uGtYqYzDGXq04m6hU2PFr/eLMGoxnnPuFDgdLojlD5wav37CE3Z
	7WaJQNk/KWeHe0qLDgVHeWwP4TY+HQ+s3fNzSfvBlFY7ucZm2FAZ1su2
X-Gm-Gg: AZFdTZcuQNZ3vpwqGEwWV760QzMEeXqYEqV+G2DgI+GMD/6Pppzv9CVVXZcvce9Cufm
	EQ6rhR/K/leLtMnCp7fHS3671+cS5iMYmx8fsb9J/+k1Uu/rDZPWKr3TXf9pOOLBdt838ccXoKM
	Viu8IPxIyMba45ui/AWBDilsl8oh5WDZjyv9nNHqAoGeltbbD+yZRoZFkm7cHn8QV9lVfyByAj2
	d/UAiHsN9gP5j3b0MLff51UB8b8NGn0Ea5FbEhD7Bllbaxwy2K4xKuhaJYPbMk0eJsDvbnkmT3s
	i7bRQRryGGVlEaGauOhw2b5qGdqwOlmE2y63luODSnKdMf61gNcZ7De9Ka+9CvoY2+KxKjjQkpw
	aGEYQ5dDKX2Crkx2h1VuY1SCFIoTwYe0wOQGnWjc9Hkd3EaPFsaf7ZjfyfFlZGxAGDpwcPLAOv4
	35iH7u1P20JNcE9zMZcHMC2BY/LwgfHqExtePmmskleSlX5TTl/OUqOTnNjRCeQ9kb9RzaphIzB
	C1xKU9zLK/WBLCvzoBFfdumTlHTnwDYc+05tU93YUiuj0BJ5932xMHvoNQWI046aAfeFEJBBsYt
	JRiGe23FstpsOL+/2wCJo5H/QawjFoV0uvNOS00fBdUOMu2+dsnO9kB+7VmpJBVI/7R+P4wN+aO
	jb5owksedS+BFeSURyGn/v9vuRbJ1ksQNuSViVWmDS42z/7gZOaTW8aa6DvWhW8DWB977s0BtSb
	nHISEMxeYaarXS
X-Received: by 2002:a05:600c:5249:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bd92d37f51mr74716965e9.27.1797450457325;
        Wed, 16 Dec 2026 11:47:37 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:946:dcb7:a13:ef9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93499b26sm30279455e9.4.2026.12.16.11.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:47:36 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH] dt-bindings: media: renesas,r9a09g057-ivc: Add RZ/V2N support
Date: Wed, 16 Dec 2026 19:47:27 +0000
Message-ID: <20261216194727.3026064-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The IVC block on the RZ/V2N SoC is identical to one found on the RZ/V2H(P)
SoC. Add a compatible string for RZ/V2N.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
V2H and V2N SoCs have Mali-C55 ISP 9000043.31032022.0
---
 .../devicetree/bindings/media/renesas,r9a09g057-ivc.yaml   | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml b/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
index 75ecb47422b2..a56c88d09d8c 100644
--- a/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
+++ b/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
@@ -15,7 +15,12 @@ description:
 
 properties:
   compatible:
-    const: renesas,r9a09g057-ivc # RZ/V2H(P)
+    oneOf:
+      - items:
+          - enum:
+              - renesas,r9a09g056-ivc     # RZ/V2N
+          - const: renesas,r9a09g057-ivc
+      - const: renesas,r9a09g057-ivc      # RZ/V2H(P)
 
   reg:
     maxItems: 1
-- 
2.56.1

