Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554352;
	b=VAUOKINbFhZDcH8yIMEo8eHEaMpTDiZTf1gfFc5o1A4ZfTh0I/ruMc8IBgijrrL+LiVu
	 CyZGrcsKXW2hvAHz2wSgSSy2VpI9kDG2w8z9oUy57ZTc95SPte2mlqqqRDFPW7cJAoSe0
	 Xu2nuXeKEmEEdpcfss6szq6NOYq1Nm9RhOglbvrqYtGa/XwRgEOrbrDBOztLh/CGKvHBo
	 rFQfwg2MGv0iQxiCsIrkx6pwQ8dmT9oVvrjAM+PK53kiaqlLGn+ldW+R1BVpFA2d+7cGy
	 fW2Z8bk7QaX7hJA1yCffPGR/RBBHx6SRE6dJhhAhXmPGRvL36Uj0SySNv5/2AGGoZCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6UcFd38FgsNArBthueP2v3+iRcaMZzNzEvGWtfahe7o=;
	b=nZEwfuMfJinSAV67n5gwOTJbBRjSzGPmmEa5sXEhZckZmPlzPJkgZgOUEv5hXYZPcpsT
	 B3FRROncRLQQQnjvYg7YuLUrfa4GNjWdnPYzpZTzX59Wond3z1btB1bbjvrumHdKtZWvA
	 qW5s4w0Y3wsN3sbIpVzc800wDm/dUw2REOIrUAWEtnswI/0pfVyobvDTvhjOyMrhERLI/
	 akGFa5N2+BhRC8rTD8tLJTodl7KmNUQxj01DiQvoeEecQsd1gyU+pA6aVUWRscXuGz5qW
	 mNGSXUo4JzC0WzyW3F4RzxDxU4Es/tsCSOHB7XVrAyZSr2L48GvVpbe0FUKoFFKS+cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec7Y9Ebm;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9095606A335
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 14:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9095606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec7Y9Ebm
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so598173eec.1
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 06:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554351; x=1799159151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6UcFd38FgsNArBthueP2v3+iRcaMZzNzEvGWtfahe7o=;
        b=Ec7Y9EbmLamh5HfXzIxG40sGEJyfZ3FYB1FtQCRg9EcIPP79CDCJxC2kD8Sr/47/EM
         czdr4d9k8Fh7rObjiRZb+t4Y4Cf26jAVG0zrZogC9iLgOLT6a7zXKhKe4517S5gH1hIM
         5thFKyjToH7Hv/CLazBTzsTP+ahVD2rz+ySBkGbn2DfodI9fONw66LulDmwciWPzA932
         Y62/WlKaJeavojpIVacDZm9B8o+F5gWrhpqrYEbxLKjDojNTahAJZZ8ybpyX7pgBwm7f
         psTU1/dULiHWYmdamyIP7CydXYYiOvqAzlkuEv7g7Q2wgfX/pza6fwlWvrLmb6bO8laT
         hK1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554351; x=1799159151;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6UcFd38FgsNArBthueP2v3+iRcaMZzNzEvGWtfahe7o=;
        b=x7ST0Bo/HnUNoc+tEjrhDl/e8jugHxdYJQqvrtcqRJ5NtIYK0Zc2ihtXR8R+IgKCSW
         Xw9wwVx5jrcSlYBFEKJA1dtPOmYdUc4iQO1by42hyHZDGI3O8zv39IJKhxqnk3bn6j4D
         m+5dbr3VKH7+Ke3mr2x2uwp2idGoWRr1ithgyCgggzZCaBkbxLZzv5VUcnmptPjE4E+b
         ZYOJ4/SUMmqm9OT0FQDWx6hrjF266MyPYrxf6lJQTja8MXRgmZNklxbOy1P/VEx4EGIc
         5eSUyOtuUn7J/wTFttE4PCjfgF/uGVuT+LJtEHQDj3wNYJ3qBlUsYHvHLt9cDHPfl0OZ
         V46g==
X-Forwarded-Encrypted: i=1; AL+hErGyKFjZu/g+Xo9dDYm42a3wVf2GB/tMDJJuB/J9jcoRgTZrdmSV/yVpRF7jkZz5maX+G4HkmqwE0pzEqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXj2ELvVUu37MBi4E4R+H1F55aP0L6is8zE8vjUa0hhjP4zVNI
	zA/cjdnJVP5FUQFfH4oIzKdPHjffPhx3ABfWOi6yvvN1HWkiQqPtHlOU
X-Gm-Gg: AZFdTZfEIKkJeKI3/Zvk0mCbIW182AodldbTzMFmykMVecDknjqC/ncwksrTr9IXqsK
	4PRK2vQf0sYnLU0wNc9hCRmGyRW0reGThXicHKOyplR4ZhRBywxTawG4GrBZQGFGy6Cs+9accVq
	/bcf14rYcAlU573u0YHKb0EwhrTK0XVpyZNDUUh1YjoZQ0i/Yzc1/JHPdN4DmugO7QmeaTIROe8
	LG746jdvJhYbcUZDdqqq8X1AVX3NgE+HwWp/6WQCAi7TQqdMrCSKgjXJJf2FxJ2o2+7Q0lJSWuO
	wd43ik6CX0/m+Pexegfbm0l7VuU+TnmUYlJ0Lu1IthVdZLe0gpEo/crursvkPCWypbap9hSqebN
	/j9D1M/d6cNw+Hl8JlevHWTCitZMEkTkg/HOn/9Wcx/+mJFw88nR31GCM0tvZAE8dMULRiRnQXx
	C//PKPCvToWGiXVR4zTbMzmyL03yyM6cW1cCfkSvoMf3aUdAaCyC+0Vu+FBB6S6Mwv3Nilk36Is
	R1r820F8QGzzNDkkFzqyO6WhvvaFTeii0JSavL6jMyHsmtFjyOv1ThigvFa22QZiaHLqKS1Ns7f
	hhisJN5nk9H7CnPS1OX3QDdGltW30HcGShReaxQPGOdKiKSPifmKmgC6OVI=
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr34051601eec.30.1798554350840;
        Tue, 29 Dec 2026 06:25:50 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm74172698eec.0.2026.12.29.06.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:25:50 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v2 1/4] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Date: Tue, 29 Dec 2026 19:55:25 +0530
Message-ID: <20261229142530.553993-1-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091725.345469-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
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
VCM switching frequency.

Constrain dongwoon,sac-mode to values 0..3 with default 1 for both
dongwoon,dw9800k and dongwoon,dw9800w, matching the 2-bit SAC field at
bit 6 of the MODE register.

Also avoid breaking digital-to-analog across lines in the description.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/dongwoon,dw9719.yaml   | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index 8e8d62436e0d..0b1f51e5603b 100644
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
@@ -69,6 +72,23 @@ allOf:
           maximum: 15
           default: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - dongwoon,dw9800k
+              - dongwoon,dw9800w
+    then:
+      properties:
+        dongwoon,sac-mode:
+          enum:
+            - 0   # Direct mode
+            - 1   # LSC mode
+            - 2   # SAC1 mode
+            - 3   # SAC2 mode
+          default: 1
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

