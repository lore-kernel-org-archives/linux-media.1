Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178901;
	b=PJE8BEr8cgGJAALXHu29cL6hliErTkPIYSjRHcUcJuZqImW9p+WAr1JCbN+v/kqkcMtd
	 gBEKl8N52tRkX1yX+0A4qup6MRVUQro8PBkkvDnhyCRIxj8gvOOvlVjvl0s4OoHBgQ4Vh
	 kSusjmMgRqH6lO6flWP2ryoh4sQJbL6zJnEX+Rb1qEvOCzyVzQ+6NpZcVazXhk2QkqcdV
	 G80i5OsGFjTSfQqm7I0ydCG2e6Zkx9Qa4GZPWB9Rso9OUzggmsX2Su8RM7J0deNVwnAgu
	 aGILNzHkAvsxBciymU5hHD1gDHbcaNdAOkWwNholH+O9khbZzmug3mg49LDV5mIog8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7pZgnReBQKopmS2atQeneKI2Hw6o8CWxCrcBhtWelA4=;
	b=fQINQ3FJ3P35EYzI6tr8tFDTBSHyg3gPkbcd2DwDghcB4GRYW8fsjrqsv3o2e4WtGp26
	 PuZ33DYzUQ4UBWvLyVviSEbwif5WY5wK2rp0DVwi3eqSwhreG0L9aS3pSUlmJJjnHCwh7
	 t+sKNl9/5Jm1aA2NDj1mQEBgwRdzkCq7ekmm2SywQsskHpNFGzQlbjw8k0c8//E92Kak7
	 jgOpMF29ou33i6ahlZ4FUlN/W46cCQakrrbefW8Gn4lVEU+qHQJRRFRf79KnNAuMls4X+
	 HAfmzoith2luxgM/LFp5xBtn4QP75n+7o+f6po3hmcUo6z8dqOzZThWCfz28pcQsxGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jXF/T2Ju";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8CF606A327
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 02:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8CF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXF/T2Ju
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd69954c755so9016209a12.3
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 18:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796178900; x=1796783700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7pZgnReBQKopmS2atQeneKI2Hw6o8CWxCrcBhtWelA4=;
        b=jXF/T2Ju8gh1zjJd5Xif1j2Z6LGD07so3APoE465wdo1ImbEyKBit74l3BEoWIB+8u
         IRwAY+OEFeqYt90++2ry6gaB+vKK50D1cSGuoIM3G1v29k6T2Oztr3UTvqD2hvkwAi3i
         w1Z2t0cWAXrBXPNM4pK2AoWxN1BjIwOgo7BUfHEu7NGrFXencQsH9Kj+HkGfVSlQEyZi
         nEgWEB2Ym9Qm/q9wVnMMgKhs/I9Ok1PwYNnswExyOx7DnHImKLupTQxALIi9YRyjoa3G
         yfLveXytnisVjGzdlwqsDWtr0StZgKvF4MdzMgVQBT+ZqKnzNO8u9amh60cPH5wNy2IO
         MhUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178900; x=1796783700;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7pZgnReBQKopmS2atQeneKI2Hw6o8CWxCrcBhtWelA4=;
        b=ub2RDv84nG9owekuLzTsWbe5rFp7E4GwwtdqcpUavI59usjOhvuNfo4w5kXcej4Sss
         s5WusuFfC4+Yp6arq0Ov3ZE1WcpTJTqq8heMzvOHQPnZBv13Nu8Ch9tj+STY9onbNFFb
         hv0UDle8fvNfrJy2kvt7Lrs2GzxcdvblB8Ua7Fz+UlLqtI5Zl4HUcWAMbd/NlDR2k2SO
         KMG/7pW6aBjyI9hURC4gYvHXAlLMWCFKn1SEyg8skCJLq4kU/1PD3vvLfdFzj2jwAjA/
         SgD3eu939wz1dR4b/pQ5npTPQCW8yRi6NJBGJJm+2Ut8y1KQFyrG81lN62zCW6wg39Im
         SmJg==
X-Forwarded-Encrypted: i=1; AL+hErEMZduBGiuYBwFcxqYIm2/GZPprYBfHTbTlqX8Q3E+0eUOl7hoit14wPF1vaAEi8OsMaFufcSt0gatUow==@vger.kernel.org
X-Gm-Message-State: APuU4Z8CStJr7vC1tuFxs+pul5nzrkjRsz8aDesYXPqKMA+BAbGJIJ2t
	iI0OOz2aI4IOAsFeA+XHLJ0A6I8bW04LitrONSISIin+f6Vu6rdre/bv
X-Gm-Gg: AZFdTZf7X+J7PGxdv/D3YuGg5N47W5E5MUCjeJUxIQBLMtdFIfD0H7iMcJJvLbkSa3y
	xqlBWK8OVtmBsrPPeLrcZb57ekStEVZXm2+cyLgCAmGa5aXsRgbJ2FBZfZVntauFEHJTNDq73Hv
	TZICidm5YFbWU3hmY0P4W7SiTB+aoi+UmClzIUQIXZzkijf4Ig600Zo4Wqtn1/Una0F6FIDtyFC
	3i6TpRnQTim4WZVgRnnC+tYUsTN0SvRyXkk1gJWBFeQwIhuEPWGrBRgm7rz4xDmqK8F90D2bnU+
	cdjwACeOFfnwklipxHOtXY/tQB/lsvHUhKIGRZOtW2nEBXLxIzPEZhtYKfE6//Xw+4PZvlQ9Ir0
	IUEiuXUSekPYEO6AAJDgqZzzdPQMEZ1LUuYfXO6BAcaBMHmgzf4fMDFq61rOmhWNSDfgu41QME3
	+6TszeYNtR+4Xmw9+kzFjmTsV3Cs5OaXhN2cylGYK+BTl7QXUloMNHRNb2yRgOMf04ZU+RZ65Wq
	dqSbVqfFAYzl9EGz6e8Ie7uBOO4WScIwm0dl27gsRCUv6UKlX7ozWfoNVW6VsOvV8Ra2Qfzt+43
	YiA15xwE4wz5AJpyNTZsC7zF/Oi9QCEM6xyABUAzQt4aOA0drRH5P5tUhsEqjFFH57cWtRd32PI
	Z611qb1j+xV8ZpOzm/hI=
X-Received: by 2002:a05:6a20:a128:b0:3eb:af80:78c4 with SMTP id adf61e73a8af0-401493a6873mr45067422637.3.1796178899876;
        Tue, 01 Dec 2026 18:34:59 -0800 (PST)
Received: from default-vnic.degu-barley.ts.net ([161.118.211.100])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm20987465b3a.17.2026.12.01.18.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:34:59 -0800 (PST)
From: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
To: Hikmah Gumelar <hikmahgumelar@gmail.com>
Cc: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chernyav.a@gmail.com
Subject: Re: [PATCH v4 0/2] media: i2c: Add Samsung S5K5E8 camera sensor driver
Date: Wed,  2 Dec 2026 09:34:54 +0700
Message-ID: <20261202023454.2807804-1-huynhtuankiet33@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CADA=zOMiL_b=Um75022qghGtfhgY_Y0zm8irDk3cogH0JWZbyA@mail.gmail.com>
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com> <CADA=zOMiL_b=Um75022qghGtfhgY_Y0zm8irDk3cogH0JWZbyA@mail.gmail.com>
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

Thanks for the reply and for being open to collaborating on the S5K5E8
driver.

To avoid duplicating maintainer review across two competing submissions,
we will step aside and let your series lead as the upstream base for
samsung,s5k5e8, and we will not send a competing v5. Please feel free
to mark our [PATCH v4 0/2] series as Superseded / Withdrawn on
Patchwork.

Once your base series lands (or during your next revision if helpful),
I would be glad to help test on mido and send follow-up patches on top
for any remaining items such as the 1304x980 @ 60 fps binned mode, PN9 /
solid-colour test-pattern controls, or runtime PM / control-range
corner cases.

Good luck with your v7.4.0-rc1 validation on tissot!

Best regards,
Tuan Kiet Huynh
