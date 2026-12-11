Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996409;
	b=Y91KCmpbFIRyiprBgk52TThI7aIxSWfFb4HMMbL3Se/PFkP+floSQskwx2KF0QQftix7
	 UzQjcd1+gzLjnHRjU3exYVcYqrhR9B4W5E7hgnd3SEOhPse+oGcKF/5+n93ra136UN2tS
	 DR9nRElQOGGziD1ZzPJqAe41Ssd/e01Aqpl67AEMIDafm8XdnMmTYmNxbibFvN9FsRTW2
	 sTPWZGA7zaVk5JyB+joPf5UbiB1al5KMyUgmTLLSAtJVMnEUJ2kb3Pu/Y4YmXLcDPtW7f
	 eE0zoSf3IFLuqPqT483KDeUo1ivaJRRXeeDyyUW7GbnUIbxLVs9fnnIcFfieFi6AR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qaQeSjk9Sbx45aXo0TjHg6DDwFZBLFYkE2gFb53/iBY=;
	b=KvaQx24fa/XS7d1HjcnIpY98X7n5Bl3jeQnDQfM5HH2WBRRt2nRU93IxPDRklUD4ySry
	 qSEvr8N+8+xQHz02vibiRqUJHva+G2QKXV0xYF3Y217SJLW/aMPWidY2DuMRxyIuvqsEe
	 z4R4IIatvOwwZzlwisLsLEj/St2K+BHTfspOCbKhDUZlstVpGvX7gMnDkuZhMg9hCrha0
	 gwXttfpFrUmGbaTgAqm3vz6Pzfv1dne7b8DWWriJDlSYwYsJ+cuis4H/7pKPnvGcGH+A1
	 Grdou8p5s8hkjfcAORk+XZOORH2KHCeWN6EmX2u0xyKDo1V2/XgwS8g2GQCZpqtarJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGLTfSZA;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D8C606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 13:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGLTfSZA
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1500946a12.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996407; x=1797601207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qaQeSjk9Sbx45aXo0TjHg6DDwFZBLFYkE2gFb53/iBY=;
        b=cGLTfSZAQB4nGW7znFblAu5zCn/IOL+8YASAMQiBy5meO2+olkrTVkJ1/wYlAtecGm
         E5+qjIEksLD1TlOxQQCH9+pnwNIybeS5ApHMHs7kVbei5ybCUveMPNQAXx2y1esm9LWt
         pLjczKBavjv2A86HxF15NL8LhhcPg3hTK9HaSCRN3ZIe4d/9q1rgyiWqd8oUQSjppMi6
         +qV2WmBAebPCpHGYCxVtR4RkCn6ehzaB4A11RBSrDMvPki6c6mJbT8Gm1D1XvmgnAIzE
         UdT6wokM/GI1xGadOivZ3/y/HvSMMOyFLtvxSx8xvioFJH7qkHWZpLD9yArjxVODtEE8
         lNWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996407; x=1797601207;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qaQeSjk9Sbx45aXo0TjHg6DDwFZBLFYkE2gFb53/iBY=;
        b=Bf8kL4ZBv9y9mKSGRH6EyCK61RQWKGGs7QvhYAh3zbuxJY/DRWxzHreISpRCHXEWXk
         IzIK2pdU/vOIN1liDjqGUrrZrhyIsHimLhjRxE+SFL+Co43+fGmrA1dNeP5ZtSi1PyNo
         8UD3UwJmDB98H/QBnU6DDiZcMWnFw/CshzFrS9zJwAN5zYU5Kr3ONYEJLav3O3sjUe42
         agrsJesAERF02/7cQaBra5UoYOgpF0F2uyObITNIca2uWSE752J+zq1rfsBt6foto1bQ
         lfRQlMyZiOR0PTT4M6SEab5rV9GSSV9v3uQpf81Mhwy7Qu4+nxiVYMMc2FTVzGB02ss2
         R+ZQ==
X-Gm-Message-State: AB4q+uEwJNNKf7bCH+sOfHy7CmoYDj68o7SWmRwm0G8jT3DXMnIG+xWo
	amsiylnPdN9A6nYdQiC5RK4qHfU/OZ1+Oy/wOqma4hLYKFKX+WTYJ1ig
X-Gm-Gg: AZFdTZcHBBT7ddedzDpgYs9ktMvW45NEPyASY92kd+QpEE9ZoFs7Z1o574YzJQRTy9d
	Tt45YTmuv1ee4q4ksMK3wuzU4AePtQnVvV2Hv8F0J1AkslrcLKVqeptFmOYIkW1r0P7Hvo4g6Rt
	nQFhb6g9H487hpTRdpF1y59pufo3Yj0PRt35AOxQyWQHJRFSnqy3GkNvq9wNDuq7Osq1/W9qfBD
	6GJZEi82sCdSEKE4Ac+9Anfj59P9Hh42Z4Zogn8E69yIBP9z5FrnySGKGEV9ZAvC44Bhvhatdsz
	8m3w0BAxIg9d6E9sBrhw/oUHhMHIsxge+j1T06yUZxCc5K5U4etWNzFAIAeWL/div5P2oMrQ8mq
	1Q6Uq1hic+/WU0XQAf/Hstsbo6nn1uZp21oQDssSuZzyxzNzSd3h+tUo17V98YaYOa+TW15D81G
	DWOxXG4q+8i4wDxauxFW7WMCWusHpKZPMM/1m4/YOl7DOyn6I+cwplxBkIUidSKc0lUiVs+81jr
	cHV/XAVKcviSAx6No2wkD2sIWRvVdyhmwQAieXELj1y/CmxjU1n2Kj+9aq1eSD+LNUoGFgMuWUs
	X/MQ1OLbIte3JI9x2++/sb0QsQXzuiJbedXGaxiT4duzdt+cJd+ME9pEckKDF5JQBfIlENHTdAR
	+qD0HwPlawA==
X-Received: by 2002:a05:6402:c519:10b0:6b4:21f6:ff48 with SMTP id 4fb4d7f45d1cf-6c168d61919mr1249389a12.3.1796996407426;
        Fri, 11 Dec 2026 05:40:07 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm728461a12.1.2026.12.11.05.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:40:06 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/1 RESEND] media: i2c: mt9m114: Add get_fwnode_pad operation for IFP
Date: Fri, 11 Dec 2026 15:38:53 +0200
Message-ID: <20261211133854.161899-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Currently, the driver's binding exposes only one endpoint, which maps to
the IFP subdevice's SOURCE pad. This configuration causes failures for
many devices using this camera because both the DT binding and the
one-to-one pad mapping logic map the endpoint to the wrong pad. Fix this
by implementing the get_fwnode_pad operation for the IFP, which correctly
matches the endpoint to the corresponding IFP pad.

---
Changes in v2:
- adjusted coding style as asked by Laurent Pinchart
---

Svyatoslav Ryhel (1):
  media: i2c: mt9m114: Add get_fwnode_pad operation for IFP

 drivers/media/i2c/mt9m114.c | 39 +++++++++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 10 deletions(-)

-- 
2.53.0

