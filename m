Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796506081;
	b=w1/FscH9EiaRhBRGX7hAlcUUEzmtJglY3fgiNyGVzGWwX16r6JzE2uYGYAtkmztEYXeg
	 x5ztfBLFz+8zaMaRoNEQcaPNNzEdLx3uBfFLewH6PC9DVC3ikRBvNR7zuTSag4KwVBghb
	 MtCs2VuiQokoX/8I1z+kug5gmNCcr7AI0ASzKaOpl6J5ybmp6D/Q50HqOkzR3RcUShnab
	 UMHy397Ig0BVsQ1nfgjAn0FdaFwFUIvDchOTe1RwSYKGxIe3p8yMzhjBP+HeBOqunFY0p
	 RMUv1xPtBl1lfKoldwUJ6hCukxtBq8/gHrgR1zFSYnMBY7R+ihqj9Z2eVUKE1rmHWsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cBDbnC/A7ZcqK8PLQEByUMGZEBw23hkioWaHrsph8vo=;
	b=piZdY6RCnGqblCxiF87OnvZ1neyyiyL3QB1SdcaRykuSyH9TOSMZVLeVv1cQ6eITbV+U
	 DMFw93Z2pEaqDh8rclhOT5/5l/ZW7wUHN5dEghjlkfufUPqQ7QWk0lBlOrS51QlCV5GB0
	 g+BeOD1dpQH3DT9Nn5P72spQGpukm4YfSeLTpWhqhik8874r742aYTud+e/muDIOqA/qC
	 QeJ5S7qzzgGdW/DGuS7Fi82w0s2zBCBoyjRyBoNhFVUGdW1AFlZUPhX8H86cTHKo66EDW
	 /vLMMeKOG9FqPy86U3Dyri56+yAhaGXVG4LW//h26Ef4LP3fMW6L7YByYhmapn7nKBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efZx7MUt;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9941606A322
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 21:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9941606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efZx7MUt
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso2118656f8f.1
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 13:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506079; x=1797110879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cBDbnC/A7ZcqK8PLQEByUMGZEBw23hkioWaHrsph8vo=;
        b=efZx7MUtuWUQMjKTmspmdL+MdXK5XCllK4x8IUl+aqNO8DvBJyj8quJmVSxVYdgxI+
         MxuCXrjUy9N4fDhG7xt/vOGRitDNwJF8ChUtooMGnzmQb2o1uGzPaf2qD5QkGJb+H7d0
         pu5VFpH/bSjoAtKxppllVlwkZM5dTExt2T0yBGcpfdyQfrJGUJbnQqpu7DfWz5z2dy8/
         sjX9MbIwajf97su1cDy431yGZ5kzBgYlEYoz2FEuoLLRqKULDHf9aDPptVI2PcGCoetr
         uemt3s8H0QC1Yu4NkxjVKQqCEgGCRLT52i+jD/ECs0UUCE3v9MCyMjidtukP3noZxB5v
         U79A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506079; x=1797110879;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBDbnC/A7ZcqK8PLQEByUMGZEBw23hkioWaHrsph8vo=;
        b=KQMkPaVIyEeKOYxXXQBr9ZSSzoUbtlETfgEeJ+ZO5Vn4OJQnCnruI2k/RycVBfhrnQ
         IZHqNM+giKFEz8MRK6QJeKevPXQ0bEoD8sRWcopLOWqjsEN8WODxm1dXd1TCO7PtG4ru
         WXdZh4PpX0FEjxezQjxkzpk4P8A2P1TA/swc+/mtfmiIBDil0hTeKj5HHJigc8huEfrr
         PcSb50DPETdg0aY6x7eAbDC+601QG8zXcz+LZ3FcJPItyK2NhuXgmIw4avI4ZuqeVuju
         HIUBcPDWl1hGY3DVwKXl4J2Ail7aipso0a/qTVemFP9gfX++NAxLS4Ksll6ktDuO8fB6
         2AtA==
X-Gm-Message-State: APuU4Z+1ll5AU0MKgA/3m9nBmS2P2MgcUiXTpC7ZZu+NJ1dba/8KiygL
	I/milDutmZXCrOzMaBNSyyUobfHgSqqXWvtRs5cppNHPSGzlp62fc2C7bHUnNw==
X-Gm-Gg: AZFdTZdA8TO34WMYxrRUeiEQKngpDEZwz7xnw7caF0y0+oA4F7WM12yrxt2QAcbYW0W
	T3c1w/XJb0IKqyrdQFmVz2Fdcl1cWR4mGiBL0nIo2KBYqBBbc5s3iEUZIIIuagWJjYUK/wCkqAV
	6RTD4pUondJ1zqSJYdL732QK9u5xjoEwaaiN6fD9Cy9DqcGEyOMhK7cG2iZwAM1b7So7XJ2UhFA
	RnEEE8U/DKDQwb8jitRPvJKZ6m5L0h/5ZDHP2k7OI85zN1WfM4ReYMJM1bkF4QsArGYp5yTTSpb
	NiOl6MQvYFaFFgIAA5rMizxQzcoHKJLMZHZzN1MnZHq6ErHTPNFT/0kKBVWAucPz7FfWFOLWew0
	JoRQJYXxw08OY9y9brTSZVC4bPh3JxizgLC5VmO7T9uUe531FkFP63MoyDXA7AE4V72TsO4uDQS
	v07QyXJ7MfQ/G87U6tz0SGoAVPWA8e6zAchbKGMPUsMsX68de7jgkTgOd2iOxTzJhuzvyInHE5U
	41WNWxTRqcPbq4kqp3jNmcNhW2irqZJCNls3CJtcIgjSwBG4nu5A8o+kUaeDcacljNcWtNPFdF8
	2FDXKHG4lDNxSsjSrYBRC1UODq2uegUDohBxTKxr04M9yPSibEn4EgYsnncOjCeLl8Bd9on0GU7
	IoH+Tnwg64ePED/4=
X-Received: by 2002:a05:600c:1f8c:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bbeb8ae8cemr139770125e9.13.1796506079049;
        Sat, 05 Dec 2026 13:27:59 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2d6aa8sm127255985e9.15.2026.12.05.13.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:27:58 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: linux-media@vger.kernel.org
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] media: mali-c55: Fix the resizer source code for RGB bypass
Date: Sat,  5 Dec 2026 21:27:55 +0000
Message-ID: <20261205212756.16953-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

On the bypass route, the resizer derives its source pad code from the
shifted_code of the ISP format table. That field is zero for
MEDIA_BUS_FMT_RGB202020_1X60, so the capture device fails link
validation with -EPIPE and the documented RGB bypass cannot stream.

RGB data is not downshifted, so report the same code on the source pad.

The issue was found by code inspection with an LLM, build tested only.

Fixes: d5f281f3dd29 ("media: mali-c55: Add Mali-C55 ISP driver")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 drivers/media/platform/arm/mali-c55/mali-c55-isp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-isp.c b/drivers/media/platform/arm/mali-c55/mali-c55-isp.c
index 8e5175581cfc..da79d9c85f29 100644
--- a/drivers/media/platform/arm/mali-c55/mali-c55-isp.c
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-isp.c
@@ -51,7 +51,8 @@ static const struct mali_c55_isp_format_info mali_c55_isp_fmts[] = {
 	},
 	{
 		.code = MEDIA_BUS_FMT_RGB202020_1X60,
-		.shifted_code = 0, /* Not relevant for this format */
+		/* RGB data is not downshifted on the bypass path */
+		.shifted_code = MEDIA_BUS_FMT_RGB202020_1X60,
 		.order = 0, /* Not relevant for this format */
 		.bypass = true,
 	}
-- 
2.55.0

