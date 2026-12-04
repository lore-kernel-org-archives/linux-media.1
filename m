Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407173;
	b=0DSaiTTo0zso4C84BdlMare/iCNG+Gl+AuBJpjlJpZSIfQAPO5+b9mGlWHuWk1wqs0nd
	 DDQOiNDySTRVJrCb06+UCFGR8/mxYpDC7CM6Za4IZ1gHqYJNLzC4aRDi0VCWTcV3mfm5f
	 /aI6HqJpk+PVPH4v/mTcauUOOwYs9eO2HdoYKd2phvVf4BxCuZGatvPQyF2/L6leDGm1R
	 CjXZniqOBLs/Yr9947ys3OIGVE+NengtTurc1qrD8fDOgytGNtocM+k6a3p3jt3o9Ga3P
	 5+vl+HQHmvK/ES0NJ9xCFKaD97VwIg9Jd8OUW8mOnmGTVfVBE4oMZRqSitpBxUJoMVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pt6PzEozTfZhvAdhoUo2Ffcmm6Oubyq2YehLgrjjvf8=;
	b=wXo33ZkvmqnRM4TINYwTgHgej117CFMn3pAaxkapWZDs/4nop5uKQM92aSxxTRoA/6J8
	 vKbU4GKcpeb1nZn3beOxzhhIR2FlkI7Bdv/92rZBZ7+DTHROVEgRmlQR6vl9xLKOicu6a
	 B7k4ZGc6txnUHUVAJvqY/8cCsFwDzrCLj1AeP6L+S6BIW28SGOxbar6opXsLRfVAaCQDT
	 +Q4Z/lgtIYUfIrUHVWZUywcdmBHlk8njZb/K3Gt2+pOyKn7txGmcpRnT9XSKIpLCJOfWg
	 DESwsS9W+Df80efj26kWxjcuR7uyNhZVDGmnk5mIL9wwqWHOesc7qWMustjWYJ75VRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGsN3sxQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92DA606A322
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 17:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGsN3sxQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38747f42472so2007245eec.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 09:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407172; x=1797011972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pt6PzEozTfZhvAdhoUo2Ffcmm6Oubyq2YehLgrjjvf8=;
        b=EGsN3sxQkqvLoon7KWPcOfLT9I3CuosgGKkXgSHr1f5/4sdSbt0hHLMvNQ5YgunO5U
         MRzdUpmOQQg0BXEFvpsBNUU1ioIiL8lno+9E19GoKyNMpAjFZJgyfrHGCT69krRT9yLn
         DnJCEqmxY0oH5qMzU+/gdOlBMFwxkwnN5Trmx6X0nAA561vtXXgVgvVD+TIMCv95vjwR
         +ro8JvywctBNE1Rjo2MLKNkFW9ZA0BJVcgpvdPwyWpz1QhumGgNH0MuBgBWsNgJWoORL
         T3c6dvPOjIqSg+SQ79X2srETSZ5+x1+rnTXQhcBLWpKuIWlZ2kPNlSixEZ2BISbSs07C
         gM6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407172; x=1797011972;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pt6PzEozTfZhvAdhoUo2Ffcmm6Oubyq2YehLgrjjvf8=;
        b=nGFu6Jz+lTEzwH9B8oRAAY4bQjVujMwsdD7M75B5RBwOaNqM3HScUQv50oDlkmDVC6
         XHxDF4i8kiI4dcyufgOaacMCE66l7rNAI3YC9UdVBa6NSUh9kqeA0MhPZ62teeyAkVF7
         rIhuyy3KjHlORz83tb8BbdTrDUwcHJJjqe8Ri9rIJT66nWSA3RlKmeMiA6aS2FKT5fWm
         PNLXL73rBm+efXIGRxuYytAi1j8pn4nPw3U1PeGi8IBqM9DdOR5scYB1/fviLRNJq0du
         TkKxVdv7NbYHzrm0JbI1MOTUUOLwKYihZ6L7s/AViX2Dm6hGXsHK64pGTMRJtFQgFl1C
         EDQA==
X-Forwarded-Encrypted: i=1; AL+hErF1+IpglOsxHn5yRk0t+fGHGdymGvNnKdZIdFShT0T9R6/JJmlbu+CSnLhTqFNOU5NAnDwV1kDfDiQwkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5b1q4EpqqoQ+WWaaX2gZEqqHKi8Z+GXCwHl1EKLlSXBN4GlHs
	q9sirWVqBcveSbYiC+UWsvTEEIdUYI93HY2uhA1o0sFGY6yaNc+T2TMY
X-Gm-Gg: AZFdTZejbK5WHmuW2H2dZIJ01z7AlVg6c7XLBQh/qLD6UcOoXaEN2wy4oK/apptKSzf
	RTyvljcHEWmexMnoqMV+4TPKzpdKhpiBReKHDiZP2Xm4VTh45whvnWfln4vWq16vc79n2Elenbo
	hkeRazFs+ATfx/jENQXdTwNILmVsf4OoFhklJqEw74LrZvAsEx+6WbWEboYslizitjvgsl/734b
	zVAKon7FeOgRFQ5A1JXlWiOUpD7fZ4hjbNmDBoR4ZgN5cRDKPisUEwmVmBZytREQve5jhDGGeM3
	gI5F+k+PXmgamZp/CtmAVF4z/NTH22Ytz6cBEgsoHRlSpslFuXLHI0RCvk9O91V9a/jvRBa+rbB
	9XHCYLNHHp0QgjqZgYvJsTML7oGODtTnQiihTp0/46cwTj4FobUO01Jyv6kQCxfLUrxEbIDZT5u
	6tAhD5A0UZaNZu9nS8q+D+8fwdpyccIb+gd6zwqnMh8IzwhwAmVvJXLz35Zb5sBXCtAreDvAbDC
	p3rGRAY+GfKVglSESVuNYDy7nMr0WfSqa3RX5RVSTayHUPD8bGqZ4c/EqM+O245lRV3la93MaYe
	UjpYk2IoqhDpDyIVo6Q2lkAdxnQr+95zNQjvDyTjVX8YqZT9Hq47ReDm9cyFXWWrrT3B772tU90
	XdiKTflHmRFzlqGMjDmNI
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr2677889eec.25.1796407171635;
        Fri, 04 Dec 2026 09:59:31 -0800 (PST)
Received: from default-vnic.degu-barley.ts.net ([161.118.211.100])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm13560408eec.10.2026.12.04.09.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:59:31 -0800 (PST)
From: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
To: Hikmah Gumelar <hikmahgumelar@gmail.com>
Cc: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	chernyav.a@gmail.com
Subject: Re: [PATCH v4 1/2] dt-bindings: media: i2c: Add Samsung S5K5E8 image sensor
Date: Sat,  5 Dec 2026 00:59:26 +0700
Message-ID: <20261204175926.1269080-1-huynhtuankiet33@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CADA=zOOoaJrmT6wNeVKevQpsd_gGj50bQP9urSXLrPtwpHksmg@mail.gmail.com>
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com> <20261201110235.3327189-2-huynhtuankiet33@gmail.com> <CADA=zOOoaJrmT6wNeVKevQpsd_gGj50bQP9urSXLrPtwpHksmg@mail.gmail.com>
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

Hi Hikmah,

Thank you for testing v4 on the Xiaomi Mi A1 (tissot) and sharing the
capture log and sample image!

We are still staying stepped aside so your series leads as the upstream
base. Since Rob Herring gave Reviewed-by on our samsung,s5k5e8.yaml
binding, please feel free to reuse that binding (or any of the v4 /
review fixes) in your next revision if helpful.

Regarding the libcamera warnings in your cam log (missing s5k5e8 static
properties, control delays, and sensor helper): we have a libcamera v4
series ready that adds CameraSensorProperties (including test pattern
modes 0..4 with PN9 and hardware-measured delays) and
CameraSensorHelperS5k5e8 (10-bit 0x40 black level, linear gain code/32,
4-line exposure margin), linked to your v5 kernel series.

Best regards,
Tuan Kiet Huynh
