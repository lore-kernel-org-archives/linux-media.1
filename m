Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659175;
	b=bm5XvM+j6nUWwHxgOsofl6asgPRb3FjlFvdKE7SfYsvHBv8SJkKFnxNR0AxY74vf0u0G
	 Ksc7kf1YGJsStnktQgboU+z8PHypLxSO4qXtC++eA16sVQUel6f7tjaJIiAO8T0+mkeD3
	 stFljZqLIGjzGIAZeo3niCG3MMGEVAd6fHusTPI3/PdYMXM4K241O5K+jlt+PiHunB07S
	 A4HS4pZEoBKF9BBzO9CZvVdYH/5N0EtEJIBmqs/JrvcoCC0SVrqoRdWUFn6sh1v2R7L3z
	 G1hCb5RWq1DFpTYrNLqd8GWjCIwAo8OZA6glzRYnPBs2+B8xoZ5rZFNoDxcSeU9aLhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wfb6izGMEbb2J/Czr4DpUi1NAIFEBgnWC1rnaLKodL4=;
	b=wnRiXRJWRJQLdSbiZoDSSMj4A6irJjQ3DUnaTzIF3ZzVr/wH/RGgCuW7dn0nh6G1F3Oq
	 /8mi2hnzwfk7jFGsCmHp/SmHSOBVz+XDGs36ZOlTZxraZULowm+6KcWrpKLxxsPoMTsWT
	 FMqdFR/HTwkSNek6gMIt2XWdJnxHVPxPH7V4TDyWviLVAB5P3oG/WSc+7dF+MDeZEyE8Y
	 bvCeDVb3S+heZ//bhjOGg/aDZ4Xug7pii49hHleWNx9zBktKca2WRF44i83dt9XjHt+xN
	 AeUnZ3yyKfLV7aUF1XK+UC+z7jB+f5avqGBUNohapIGLBcFE3fD0jbEq9PZB/kch8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCITCMy2;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A36F606A6A2
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 19:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A36F606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCITCMy2
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f76f7542edso52771485ad.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659173; x=1799263973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wfb6izGMEbb2J/Czr4DpUi1NAIFEBgnWC1rnaLKodL4=;
        b=bCITCMy2akgBWrZ6dRIyf03/2xNcS97sLi5njisU8SQgfNLN7sMb/XGeDKBFiu/Xyk
         fyp5gmH+18plQ50FNarYbWac7lmWMDIzOwy4ymmqpuQ/NccAtUuGOOQSoNB9V2h20SU6
         1iEAJuGdtu5CxlsSnxOhyFpplYAy5wUhvS3kf6OSxBNeVHcfc1jeUYtIW1CauJPtZv5y
         TbJfcEogU385GAsKB/oTTxMHdMcNwHSWzqvmXVtqp322fW9YDm765PxbatuaaDMsBk6t
         RROCWmzmsCDGHF/u5xCEe8ZHf1SbEuAfH7Pj2nse9hjIkKDv5ZGgYJ14YVobRvOXQbOE
         uUDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659173; x=1799263973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wfb6izGMEbb2J/Czr4DpUi1NAIFEBgnWC1rnaLKodL4=;
        b=HJv0cDK1U52tqoF5r1wXuckgDi2v+n1TFElJlndyo1R06zNfaUQosbgtE1/jSH6N+0
         qEasFhnLVUkjJ62RRXtWJvIb1hHRJ+/dGcySaRaATiIdzIAeOWHBwnuyDVHQa45n34gn
         JsRicmMfItePf4EoKLiEn3QAMnt764+Pcm6yQndfKObu3tRgTccdRFIyPJPiYLDKXykO
         XKtfJNC5ZLYXYNrYNkcBFyJpmy5B3Bu3g55n+Z8LZRlAB/KsxjA9HCP2QLPEeJQrm9Fj
         q7b9vezI8cKZOVxt6XBY15ocGypZN5Vmr93T7WcZZKpvuG/StHNz/Jw5LY4P10Rg8p5p
         ausw==
X-Gm-Message-State: AB4q+uERLjCka72tid3lx/rr1AG5QPwUhLfrIX/Z7XuZP8naqEiwK5zm
	tAf+0OUTUyJvcih4zZX1VD0ygqUAQziDkdRQrCpExFIqZjI8aYoIGKFLhW3nee/c
X-Gm-Gg: AZFdTZeA52OYf1/7g3WSGx0iiu4AHgLpNP7wabD+GHSqC4n1H5HDTqMoU63Ig/9eURI
	ZOT/eepGpwEdVL51tfWMthYausEiIzhoLP5s/tZxyjjMYtQ5KkwtoT+cws9llWvYG9pvqgXyLb4
	IlKaWAneKYaTSMnczqyTFLMj0ezdEPjyxcDbrUItz5LiL5gqGSFUWBY+ES97X/vtA+u07EcypJ7
	e1vmfG5MvUShXhs4ec9KLgiy2TwC10G6QPOU941dPVf70Fxz+z1tRX/eiAv5dumVnlpHkTrMiCN
	JcOy8mWRQ9QlnHZFlM05WDK8vQJQNoDvzAeP8uM8JULpH0NrNhNaQCUfOHeRHSaKr3WJyOETBzw
	6LfNfp8mb4evDesflLaugzioVQXHzMM8BZuQVFvUIdso2pIpkNTvvZge5VuSxdgKCW7yyqbUaJx
	KjD/3ZMBOuj1TYePIu5OlnuYvPyiLuk3BjCIjl47B86fv8wI7S1pIm4eYfcX2pPSK7eiZsDQ/2c
	JBNqngk6LL0Ebjk1y2FyKfHEm0nt9aB1aeZBVeQkSFREiNeoASBxVeYM34An4JKrNBZux2H3XTX
	kJAvPs/vcVQxHOJbJSJpEKg49SQ8YTcxOnEnPTLCA2ZeTF2GM+ECzGf3urpascQ/re8KVJioB6c
	queM=
X-Received: by 2002:a17:903:98d:b0:2f5:7f05:d4db with SMTP id d9443c01a7336-2f7723206d9mr220244135ad.30.1798659173467;
        Wed, 30 Dec 2026 11:32:53 -0800 (PST)
Received: from Arvin-PC.lan ([2001:56a:7f05:d500:970f:9522:a715:8755])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm221637325ad.39.2026.12.30.11.32.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:32:53 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/4] media: cx25840: Align CX23888 chroma by input
Date: Wed, 30 Dec 2026 13:32:21 -0600
Message-ID: <20261230193221.23758-5-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
References: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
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

On an HVR-1255 capturing NTSC-M over S-Video, I found that color
edges appeared about one luma sample to the left of the
corresponding brightness edges.

Changing register 0x41b from 0x1d to 0x01 brought the edges into
alignment. I subsequently found the same displacement on composite
and confirmed that changing this register alone corrected it.
Restoring 0x1d brought the displacement back.

Commit ee61cd9f1238
("[media] cx25840: more cx23888 register address changes")
removed an earlier write of 0x01008080 to register 0x418 for
non-DIF inputs. This also set byte 0x41b to 0x01, although other
register addresses changed in the same commit.

Use 0x01 for non-DIF, non-component inputs and retain 0x1d for
DIF and component inputs.

Initialization writes 0x1d to this byte before calling set_input().
Update only byte 0x41b in set_input() so that changing inputs
preserves the hue and saturation settings.

ChatGPT and Codex helped compare color edges and draft the code,
tests and changelog.

Signed-off-by: Arvin Sonuhi <arvin.sonuhi@gmail.com>
---
I tested 0x1d and 0x01 as complete byte values. The effect of
changing bits 4:2 individually is unknown.

Some boards also use the non-DIF path for baseband TV. I couldn't
test that configuration on the HVR-1255. Should those inputs retain
the existing setting?

 drivers/media/i2c/cx25840/cx25840-core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/i2c/cx25840/cx25840-core.c b/drivers/media/i2c/cx25840/cx25840-core.c
index 86c4d5cabb01..118fad02e576 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.c
+++ b/drivers/media/i2c/cx25840/cx25840-core.c
@@ -1537,6 +1537,11 @@ static int set_input(struct i2c_client *client,
 		cx25840_and_or(client, 0x401, ~0x6, is_composite ? 0 : 0x02);
 
 	if (is_cx2388x(state)) {
+		/* Keep the initial setting for DIF and component inputs. */
+		if (is_cx23888(state))
+			cx25840_write(client, 0x41b,
+				      is_dif || is_component ? 0x1d : 0x01);
+
 		/* Enable or disable the DIF for tuner use */
 		if (is_dif) {
 			cx25840_and_or(client, 0x102, ~0x80, 0x80);
