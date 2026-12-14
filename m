Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274769;
	b=MYy4OW2DUc0I4FYjhSDPotSJSzT3+lvvWnO46UldU6v5Pe9d61A+02Ahp1ILv0hS2wLN
	 CdoMrTaYEVmE7iEtxvaXyUlgY1RwZB1Fp7pCHDJZCGDHbiXI/kmdGLY9j1bEEiEJRvYxe
	 h7JpkKc4b0GdWNbFWq4VPLa/CHpQoYaLOiy52fONzK21Gr2NUlRlSHfJp2IsWfxEaEbPI
	 F+Vho1vIO/xhIapQMpgWCPfRV5PCIBOaTicax7c8aH/gVoGLJSWx8+G0IpdbATS755H9H
	 3NV+RTQBLUP7fMDsrE8d/j3Y+4kk/i4kTjlZrWIRJgDh2eP2VghXaac5PiMkqBjSSig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
	b=SGGAw3XimszSQzd9RPRdXvJjyrERB73GuJJNula/aYfcb9D3QAAmWO4wKVUlMLL7yRyf
	 3qwgxFiOtI2ZLAHrnkGYFp4FoqCOUUKlZ0nXgnBtVnYoL5iNEP4N/ks9nYhGcdMoLh8uj
	 EBBpiNGxa3sgjkmNNdJYKbmsDGqEgWBH6iqiRrgWGqOVbH2vUlap/wpXbXIZk43y3m5tz
	 S8/Ib3q2191bpR1CrCvUYWCnptLWNszEXDg/o9XePzqfpqUxg3IBuJYc6ih6k5TiET2UY
	 5Ww2D2VhHvAnECsZK5lYhivweNj4+kgM/uqpviUXb+h+JTdrqxF9unemyUFxJUhKIhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kvz3pFrY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA009606A321
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 18:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA009606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kvz3pFrY
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94961ed97bcso414399485a.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 10:59:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274768; cv=none;
        d=google.com; s=arc-20260327;
        b=ZH64GPZcBIZzDsEtu8bYjcj/RuCuGA2sMDJ+bILCNO6u0/j2YzWsKPuugXic2+lM0a
         mJeb83gFO5SOwJMkszOMi2lOyRXoVBCKdIFo+YxHQ1Yv6LBR9Pik45udWKclXglHpjor
         edZT4FPFLwbOUOmx4uPRCuSPWCZkDWBc1a9BMFxHoE/XzCPC6h60DAFzuRHEB/r0zFLU
         09TBSuAC1NKZLR+POx/sedYTxgFPuP3BZ10ZgofOK5BfKXoBxAG3BGJTcIlDuyg5CmNU
         ATw+vFoESy2Pv6pdQmKH+ALlHLTAA4EfbFwJAlE04VZeEnLw7GUN2RFuOqRXRVg0+MRh
         M6AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        fh=cqiEaypJWQil96OyPpwjynKf3jR5Q9fyrjIYPA4G/0E=;
        b=rq8bi2RsQw3rlnvF4oe3PQevS+h7tZwFIvSfZaobQ6bz3pXZhvQDW8pJW5VBnKgSrb
         PzFB64Sb+x10MfAeAxggq5Toqa5mbav2ULNKkph2HDvEZpahjutG5xoHVaYn35umcEkI
         osaPA/Y7ortIF2551bW/3/lktRTn4/Ts3M0gNUycS7LMA2xQ+Gf+QfHMrwz8p8NVbPSS
         veQuOLlIejXHuJ8hy/YyG+nqfGQqkFKmkt8dhMYF5KhvZt9kkkjcXU6GHjmXNzOpRTvF
         51sZqgkda9N0vjIjywMLdYOk0IW7/RkMf0ZJIbV/7kMbT69wmVQLALeqkahd6Re7RbB3
         B9gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274768; x=1797879568; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        b=Kvz3pFrYCRTzgmZK4l2ziqov09TwVhseWQOrmVA/qzjmck2V3i+yrjBB9LhG1141QH
         WqJLQ3dwiIAoMzFkMhip/S/eWcyT55/lKf21FP1ExEsErl0L5JzO8AZcWyZq5Xkz4a+k
         NbNwszXL/5o2/8fH9Me67kdJ5bJ6MdlsLLSzVABmZK0t1hhAVCv2sBf+ijN2/Iziy8Dw
         4m7e76m9MvEpnl8NjYltvEFThcOqZby4SQSoHv4Nm9NoaVmoaDkEFaMcrwkV/KLtRVYI
         /FY1Cpi1HgY+MqGiFTXV0LDA1UngJKczeSzHoDAFqYMMgjdRG2ac370xC2s89JKlgvNa
         m0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274768; x=1797879568;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        b=Hv2N8m2wKTob8OdCJhAqRIEJFv7dLwFtR5hl+gOTlCJtlXNB5NQ9U1o3zpeN6sj8um
         f76hqf2SX0UruksdJlG2mxUUG1//1SELbs3ntq8yF/qAs9WYS/ApBwK0PBEiljg9fLMx
         os5zDgK5+ZtoN4+4XLIYKp7S3vRaOSMjNND6ON+3xW/exUluqbEsbbVKwkETHJtLhHoW
         vMRGICG89jmijRfz7k2PvOh8cP6tUbV7aKw3tFJ7jMRpkf05ft0cmh/FmOF+cLDhy41V
         3cOveiLgplMyBrL2xQeOodq/kmYHfr6KdDY/ex5xyTh9sSYOdiXn/wvwzKSBuOtZozqf
         EQIw==
X-Forwarded-Encrypted: i=1; AL+hErHpinXANlQvxZ8r9AkFbHwh8sjcM6Lxt2Xs9YmW9T5utl6GjcFRvMJDOrIjRt+s5ju1QRamjXr6q63Hlg==@vger.kernel.org
X-Gm-Message-State: APuU4Z89k9b7Eov+YSxAOGCGoC1dw8VslkjBdIU5RvyuWcS01fQZ5gZO
	VAP2Z8qFSQntpSF9D7x8zp0lf6W80UX1Fs2V5fg9vtbch2tHYcM9aRr/cZOto7+thidouKmHhww
	F++GtvcXrI3UKzAVB3B28sSL27Jq1Rgw=
X-Gm-Gg: AZFdTZf2yEngQadaKcwNkv6BFWP1W5itdycUezMQsdtnqxaaGxPiPksgNulj5vKPdpq
	U2lw6h2RQ48UlhwWDFmUR//tNp62yCTkyAFqu/o9iPuBqwovWquvpBoKuRXeUPbwSZa/98rOq2b
	aXVm+LZjNSlyy77YlL3jLZhYVQ9gtog4fFWyZzrrDxfttRwvJl0khtDUAxS/diCgZ8XYqn2KIIZ
	R/9mZDk42xvNcCyW9jftOUVOfmAUgKDFsiCz+s0mMlPQJw9f1UTGdsyH+KETewVqcHrcYMC29PZ
	ZjK03ojuibDKMqxCvdBVVkkdRpNqzE3hhX7tt/dhT2rfsrIgfgQXCY7js9KiB+2ilQWRzApXtlF
	s46INT/3jCO4U4qoWD3cKHm4kX+E/tmbHVp5cPhNnY/x35XjNSiId5punTo2knJYMz017fEKKPw
	==
X-Received: by 2002:a05:620a:4bc5:b0:94b:e58c:ddfc with SMTP id
 af79cd13be357-94be58cf0bamr730951685a.14.1797274767950; Mon, 14 Dec 2026
 10:59:27 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com> <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
In-Reply-To: <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 19:59:17 +0100
X-Gm-Features: Aa3M54pAASRsyRnmBwvuZIiuQAAJJblxgWfcpV6ErmBrDh5hrWUquELf-JTe1AI
Message-ID: <CALemegGAJP=ac149fa5YF6DcWo1YOb1ykBfpQQ4aAWEPOfvO7w@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan, Loic,

Ok, so I will drop the clk_bulk conversion.

I tested Loic's pm_clk v2 series on a OnePlus Pad 3 (SM8750) with my
CAMSS patch reverted. The shared CAMSS clocks were unprepared after
each runtime suspend. I'll post the full results on Loic's thread.

I'll follow up separately on the two icc_set_bw() error-path
fixes, one to undo the earlier bandwidth votes and another to
suspend the PM clocks.

Thanks,
Lorenzo
