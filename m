Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205935;
	b=zh41OxGFHvRCEXJ8v+aBzgNNYzHuLqKM/kXYWxXZ2btdVnw/32yjAt3eQLzbVvRPq/nZ
	 JlUwSLwYb0g4rCZb2G67v4KpCfI0RPsnA7W09Qt8/byAbMcgiiro+6iMqgq3jUuedb8UQ
	 nNC828EP9ZKJvISbawnAj9xzWEc3TV1+qCuRrOJnYB682ncN1Rg+OD0x/Eere7r3ZVldt
	 xpef5oPXPHnCs8/tv02PjM+obMTWJcwKxOPHuCaGOYoJ90WOEkbwH95iZCtRKLR7S4BB6
	 mBHPsN5bRKwTMQMyO+3levHDfK9RGLY9SFuV2GqfjAn0Lo0q4F4OyDOtOInM9fYVhxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=YMZuX6S0qZtOhnJ1maTxySJrQr0f5O/j9yPaAxqtpJ4=;
	b=tkbIcuoQETdbayLpH2lEhyi8uoOKWvUp+BwS7LRQiIKSB4NTthp/cz3W0yi4aWd5+MUd
	 uSPxqEAGZ9R2lNg6/u9md1MzgMvyTVa4h+2lu1UOLHdoGyrkLtO9cbZ3hAXSFczTaW/vY
	 +HQUBwcY5kYa7Jr6yo3+hgOjXSUbVR6bjxpnWyFeTcFW+5g/SuBxj35GqsWP0kB7f5sEM
	 epsEhXxKrmCKsLlgygSPavy0EStit2X700INj8VPZPIFs8Br0LTFiejTiaXyiUKPSQdGL
	 HnWSghaUD0ni6L790yTJnm5QCCuaOGefY9ppPoTj/8eK6DR0+Y95B7tKhFxoaTKxzBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=molQdf21;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68461606A32C
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68461606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=molQdf21
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb606491faso66026345e9.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796205933; x=1796810733; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YMZuX6S0qZtOhnJ1maTxySJrQr0f5O/j9yPaAxqtpJ4=;
        b=molQdf21rEBSp1IBVlrd4MkkkqErJ/TnYmBVbeFk5Dch0sf0XqPlTUn2T54wcGWstw
         S1xfVUwiMxYPzE24FLUiaXbBFKht9hx9nCAmoEfNOcqf+iE8FkAIhUb+Pa6MIN302mOg
         l/yHnu3Z6zpqtxsTqH94Fjsq2hjLewYk62DEIyIVOEjo3DyJ9q/X8XqWQuH+OLD8zltm
         JyE4rd80RXLv5rkThQQZB8GdcVbY31IuDYhxR6zae2Yzk2/hDFii6y5fqPQ7fa6QJQAu
         t3ocnUpBmfCzSlBIC9DMrC0H+sXFlZn+5zqohBQuAaJ3iR38ewUMZ+X5pMHvfEhzNk1N
         TsIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205933; x=1796810733;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YMZuX6S0qZtOhnJ1maTxySJrQr0f5O/j9yPaAxqtpJ4=;
        b=ZsBbgCrjMwAltA8iRM5ZAYFtGqXe/HE0lHz7AsgOoR5BOkbdYBIrhouT6qKSBGwxTJ
         Q29Hjv+b2ZHmb4ZmLwxTdRQDeOOCAji2mz0DLXzxfQDtS3BVGzQBuolpJQwZsqdLfXI5
         CpkeNhS8DVZDApS5h/IGQVgadWY3YF2F8qLLvm4MUmEBjoEgs9S5ASDWU7Vigan4NmjI
         y7CAKpt+sNfDW2Ye1nGgD0j6X5NLhUonR3AM9cHzMPof58VVuUPZYdIUre3mO+jLx+wy
         5DztEjw1j1fCV+TILO/t3rXprLvUzufdnK3Vug8u4qGZgYiwKrlHlQ87CX5AnN9yryAg
         DDZA==
X-Gm-Message-State: APuU4Z+dzFq0Cvw0v/bUMpl+TM/HpstcQ3gBihby6Nizs2jlwwka/Gos
	MRQ+3hzmHHrMNHmSQlw5Pc2PDQFAqnNzZTueR4aeRvVi9F+DPQgAhOmBOLTUOeZzuO8=
X-Gm-Gg: AZFdTZcNWiAXJ/iL5BPf4gExdX42m6ft+pun4RlenyMtBtK05S8Q5ev7rKObqoAcuRC
	fFpQo0tmzuytDFo3UYdfJcYfbyh5mf2URrGj2wRw03tmL9A3NfQ5qW3gwpRii9QnLi8BlLnT5lX
	7ityQhM8wds1lLTjPeQ08roBKPJj1uU/RopvLPRPhzG1XisZpX+BEUb2yq+IIVjnvQ9IvMVpt0t
	SKQAhSrsxZL1mB11kHAuHVzKCyYyugzBWVuPKf9Tmexv/y3TFMPLZdD3fZ18sd7467ijXqtQNlh
	ee8mBobu2wmOUkth0Yo7RLwBUvgozS54hF9oY0Ji6bE5qpkYwaM9B74aTCWYJwmmSAU7jIslHNY
	LZ3xpMxTt8zkwjIHCoE3RbrrUmpozNVG3Aq/aS5y0PRd+bZuhAwMRNK/cTBxcMSszfMOkWLhtFS
	lwPVC7MoulGYzw7glz2hiHIRQgZ0gQeWQM1QmzBhF1vSDJOSpBC6+qV/Eup8KKsroqPjyGL7Fy8
	shVFIUbT1e6iLt7ao1RujQfcLu/Zq/fI60KI5w+urrq3Z58qHC++6SEH4uRo5tPWW5dsRTQmeNB
	MFJFrK37uJPUIy+I+OfTwBOMeY0I3gc7N6+puESiBI8VMI2lkA4=
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bb887e265fmr749072535e9.3.1796205932511;
        Wed, 02 Dec 2026 02:05:32 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm1044794395e9.1.2026.12.02.02.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:05:32 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH 0/3] media: qcom: iris: venc: enabled GEN2 encoding from
 10bit formats
Date: Wed, 02 Dec 2026 11:05:27 +0100
Message-Id: <20261202-topic-sm8x50-iris-venc-10bit-v1-0-34673a956222@linaro.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGftD2sC/yXMQQ6CMBAF0KuQWTtJBwKiVzEsoH51TCykUwgJ4
 e5UXb7N28gQFUbXYqOIRU3HkCGngvyrD0+w3rOpdGUjIi2ncVLP9mnX2rFGNV4QPIsbNHHj6qo
 64yKCnnIxRTx0/fW37m+bhzd8+p607wdAGyn4gAAAAA==
X-Change-ID: 20261118-topic-sm8x50-iris-venc-10bit-605337e911ea
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1211;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=UUZ1EY/264keEvgSMXLiK54PPBJl82naoIM+tIcPRMk=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrD+1qTXGauQmaJLdWUO5Cnt0W2/39PSWnOmbVYD80
 ZqXSn1CJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw/tagAKCRB33NvayMhJ0Z82D/
 9paya+rQ6Vr8gBK0jL59kvqPWh9F8/Iy7NAIlPU4bEgMlhJXfOlsniz0gz6BKBLqXdOFdRubzIVK40
 aZLd2LsojO+Lt7ZiY/rAFxnlX3lTMIsSLsbzn5gFUcXajdUAmInFbnIV16GOhhm2hy9hcGPUFDFg5H
 JY3NnCijMH2/hT6LJ7rLXCN0QYNrWqhQHgZhoZPrFkuddQCdQI9a++d5x4V1yY2G8AKqpu8Lb+RDqJ
 9NIZXiR1UhgR0IM1yqAzKNlVwSiFGnghOySaW2oBruZaLEyzSZ47pdPjKl13HyGUHxL4ixDJ45GYlr
 SivikWEE0DOsZnzWXPUneMTSxrKnFwMngaCPvMBg1GBBVT2bP1bkJmWgFf9apEXrMZuwNQO5KcmjoV
 iDBPNvuRNao8tZhh/VfIFr7PIbOuFCDgcZMmQu8x3o524BWFU4Cp4IShvjYaCEmeuaobWAXlsblJgw
 G+S/GomZfB/tQYNvoeT+ETJonNBAXkEMcgkSsnD5BQjtHnlE0rhyr86JTLuOmsZozzHwWC9co4tm5+
 dLxpqyZNM/YmG4tbsrMVfCSTYfC0c2z6HSVuvT2iHruPDHIkzUD3CBdtVOuxN1AiHlIKJbpZME1uBU
 hb5IEiA76QoFszXMXksSVPHxN6U4kCihpKXlOo2BwannwPiSsyy+8EjMzLKA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the necessary buffer calculation and P010 and QC10C raw pixel formats
to the encoder OUTPUT queue, only when encoding into HEVC since only
HEVC is supported when input buffer is from 10bit format.

Tested with 10bit decoded frames and GPU issued UBWC frames as input.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Neil Armstrong (3):
      media: qcom: iris: venc: add 10bit buffer size calculations
      media: qcom: iris: gen2: add support for 10bit encoding
      media: qcom: iris: venc: allow GEN2 encoding from 10bit formats

 drivers/media/platform/qcom/iris/iris_buffer.c     |   8 ++
 drivers/media/platform/qcom/iris/iris_ctrls.c      |  40 ++++--
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   |   7 ++
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  36 +++---
 drivers/media/platform/qcom/iris/iris_venc.c       | 136 ++++++++++++++-------
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c |  18 ++-
 6 files changed, 170 insertions(+), 75 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261118-topic-sm8x50-iris-venc-10bit-605337e911ea

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

