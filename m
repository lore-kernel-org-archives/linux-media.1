Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535897;
	b=5SjXSgVrUts5HQPtuK8V0BSyhtlx6o8crVp4BYXdy9i9887Qgy5b7GNJ2cPz6dbwYq2k
	 Be7qXM0cVM56G7CAPu10Gl5ZE5IrF06tzPqPR2FhKRjvoZnQ8wbFhsr2kgaaCwa+ssMhf
	 mjCrmc0Usg4xgjcSO91ZAgyZkj/oDy/qHumlfFkt+WDlHnSO9hTrermV8L72JGUhiFPvb
	 ovbyZV9NSL1+UygQL7ydXh/c8jP6ts5LwAhy0PROlhK+1dOLB3H7nysWzp0ZRlNZIGKna
	 cp/Bk+pcYexgt9DQyrNy2/6M3IEuDgVLBDzKwJlgvnT76FNGWTDzZAUu5YheNMuduYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dn6pAt0j9W1lJCXgjcT72pBFnS3g6XoTM8DcdKeyC7E=;
	b=3AObpZtsneA9tA6uLyz56AFNNmi+Yux6ZNOszxnosLg4WrfLhDh6oS4nnxuIBgM8fuCI
	 sz//MSnm66TsnTOJxlipaG3abjFSyI5aCAeNsbexIaMfsOcGTQmR5NfOP76gpLprJePrC
	 xSI3j3v3A6tvsYE4YUqubUrrXnEWSim5fLGhAg45TFbQFi+or/HJb4rrbGCt+15wYdl59
	 2iQKs5ROvDW4z7M8EFWwl8ppP61PjUAjDGygvMtiU1G7nV3YMiz4yJCIMhxU9zuMLrL7y
	 vNTWzvpoISOkjs1ps88k0TGlXzDbHIrKUGKKCwTb73ep0T5R2g/UuYyAZbCMNFCuuSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNGA6Ocj;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4A5606A330
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 09:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4A5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNGA6Ocj
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b7839816d1so7954475c88.1
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 01:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535896; x=1799140696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dn6pAt0j9W1lJCXgjcT72pBFnS3g6XoTM8DcdKeyC7E=;
        b=PNGA6Ocj1re0NTuQGdJR5eYFU4FvDGK/WPPuBPAUsBK62kOYI2C2w2Cld9OlPrtvjz
         my0cRl3kJL0+XJ15xFL6MM3k94hh5flHrueQdbh9X16uTtPFXMLCXXZOaTBzHvx/8/wV
         GVfqDzIWCTd5O4dHF3Q0KbkIL4M5UfRsfssdlFTbdFpNbLDh2czGHuB4DWr6cwp8xG54
         G8E56ALeFE+s55arBJ7zmXly5bzVTw7vR2sVznWuYmml1HsAN5afqVYxm8qEh1oJbEuf
         aozVEb+ndASnbxJHLpMQd/FsqsscVvq/zIy4KsjIaoNgv82K26YPGjqVgykTmWHi7qNo
         vzvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535896; x=1799140696;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dn6pAt0j9W1lJCXgjcT72pBFnS3g6XoTM8DcdKeyC7E=;
        b=mD4CY1GaHF/nBkh9YMeABj9Yi10EvBSO4B3L/0PpGGsgI8iMFnFaf5doHL6q4HWIbF
         y4+7fEoxSS+smNrHbec2iHUO3uLp8wNjd6MH69x1AO6e54KB2RcdXdbAV0SSf8oWY0DJ
         Jo/rO+ejpMo84JB3mQpDCr+S0RVFyLtDHhPvzl4z+oo5ERoKu6whqey9TVezNyjuxBC4
         gbnprFapTXu6wqIkoAYxkyS7vDywwfCXKitygmaIltitPE4ColAAxZ7fmG8Jj5GcdE3R
         n8zpYHwM80XZYgjN+rSB0x8ucJB3feQo3nGFtD1yXGm+TYLRxVHa0yv+XDtacTD3iDeC
         QvtQ==
X-Forwarded-Encrypted: i=1; AL+hErGsNMEC4z+uMyAJ0PS8QfNu2qs/V1DU+dJRLX8B6r7RSi6UlP7tCnarqNm0YXi4GLwbdwE9WdPvtS2dDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4Gy+Xhbc7NhltVEzBF489VeICAfGwVlV3Okf3FJWIIX3JXYT5
	DAa0JEsq5DpljzzG7F4Cd+F1kERSFZiMMXi7CKw9daX4ixIlOW4E0BKA
X-Gm-Gg: AZFdTZeXQIvC5XE1gfbNFDd/PJnm6lqOF8L9pkKE+HaiyOBv0fubToRufvMbs9A+P5c
	SrP6wCowvFnyFkKHcwFz1YAhVs7+RxhxNOwfgMY1IX93RoTzOu/HPoxorOlNmaa/oF7QkAL1ajW
	4GWXNOt6C2li8bCTDdOj1lCrkjrfEiQ9N2uE+KhkbuzASoGvRvRFz3Q21tAEZilvXEbXNoNNPBS
	cs0bwXDEgbD5QQa7dbU8Gg8tnCAP2fM1ZqBd4Pefgr5zTlBPYmXgc5P4FoybYF+P4aUAN2oyw2f
	nbdTftN29wh5IhmTWxHFzXHM/1Na0Y7yIlvvYvbOwJje947YeewrXKkHuaQfK6G02xTW1DP81MP
	kcdGxQNARBxnzgrCXNJKkWxml/Rfrfu/2liqg0WmMNBcDLhHbnUZJYvwNQtgptBI4NnAABwLrY1
	ILX7NU7yF9e+vpeJeMXyTaTlch+emNiz9fT2AtFykd0spx3DV0PaSq10kdlVqm1xe8WZZKVAr8v
	eLsXrUBir0XvgGwpMyU56Enyfl5wESm4rb4NPodznvJtcF9wkVoeguuu7OdvynP3INHgyAu9X9k
	MABdcPnpTlkofNo3gwrRX4jXYomWnecwIg5xTmAoa0K4xECkHWflB0EiV9F+BAU9wsxUso6jywl
	GrxQZ
X-Received: by 2002:a05:7022:b045:10b0:1c5:3da4:8891 with SMTP id a92af1059eb24-1c9b96cdee7mr23982646c88.27.1798535895535;
        Tue, 29 Dec 2026 01:18:15 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:15 -0800 (PST)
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
Subject: [PATCH 1/6] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Date: Tue, 29 Dec 2026 14:47:18 +0530
Message-ID: <20261229091725.345469-1-123v.mathesh@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the dongwoon,dw9800w compatible string for the DW9800W VCM driver,
which shares the DW9719/DW9800K register layout and differs in its
default VCM switching frequency.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index 8e8d62436e0d..f8aea61784dc 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
@@ -10,10 +10,12 @@ maintainers:
   - André Apitzsch <git@apitzsch.eu>
 
 description:
-  The Dongwoon DW9718S/9719/9761 is a single 10-bit digital-to-analog converter
-  with 100 mA output current sink capability, designed for linear control of
-  voice coil motors (VCM) in camera lenses. This chip provides a Smart Actuator
-  Control (SAC) mode intended for driving voice coil lenses in camera modules.
+  The Dongwoon DW9718S/9719/9761/9800K/9800W is a single 10-bit digital-to-
+  analog converter with output current sink capability, designed for linear
+  control of voice coil motors (VCM) in camera lenses. These chips provide a
+  Smart Actuator Control (SAC) mode intended for driving voice coil lenses in
+  camera modules. The DW9800K/DW9800W are bi-direction VCM drivers that share
+  the DW9719 register layout and differ mainly in their default VCM frequency.
 
 properties:
   compatible:
@@ -22,6 +24,7 @@ properties:
       - dongwoon,dw9719
       - dongwoon,dw9761
       - dongwoon,dw9800k
+      - dongwoon,dw9800w
 
   reg:
     maxItems: 1
