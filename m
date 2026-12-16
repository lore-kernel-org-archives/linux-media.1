Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386287;
	b=ooyZaQW7AHQ4ipmIZmMOi42EPHcOCdgTKp8eMM0QMiThnjbtGJp1dWp5bH3RXXfXtoRD
	 LaIQAtZb4JnnIplmIUzP9uqnmAieIwgrmDRSvgtHvxCK3+tp6H+vO6go4ecfk9VemOPYy
	 VVieRCONtmERWSwovJxRZ5MVovATcREbZp5TxMHG/dN1jHlhWGCcVn3mYoHVLWp4pdH6S
	 lp5fjCJ20z/zKVWIaTosYG1la9fUfu2+CLT9I37cQtOStoYfH0BgYGci0CyF38UVGmaOe
	 W+90mpksMql5Jq91BMbAS7lPLplplXgi3grMdxyuJBmqiNlITmCqQHsI00aXu+9abdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
	b=Muo8aoqIj34TonGmsSU9ipu6be43zhYNa/bx//KUq5lVy3yjrKe0UzYbjrxelauwYKOc
	 ErXEEEvNym6spWRUJ5PWssn1dfEfb8RGEelz8hS16LmmxWZHsOwdP9aP5U7/IMltrcTNh
	 4XaV3i0DL7BPdT/CEMqSAKCZrvZQ8S9kMcO5c207e7vHB9nI9kw075IPHrhRL5Sj+T8CY
	 IT4gwGBNl1Jp55+sQZewGAewIYZvJ/o425g4p3i0fOnJMw/JXJfbWUwtTjpBZL+DJcL2j
	 Qv1Wo4YQS5oqcaC/MpbW/uaYWMt6WpS99/gtnqv3W403Z+gKWoJqP4k+/fKSb20iuIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmqjAnn4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27910606A331
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 01:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27910606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmqjAnn4
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9215934a14cso12875266d6.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 17:58:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797386286; cv=none;
        d=google.com; s=arc-20260327;
        b=Nm1U/jh3BGr7zLl7qgbOQo4sP8gM0qS4oFMNjvkVmQbWtMh8VmfFYItW5c41IsDIRq
         h80pB/kWG7M7kcqEHkmC/PVt34B407r4Wqikd4ZGozCzQlQjkrarEbXgkARls1mOfLWL
         m+vrOdsmDsp1TrxWFoZyRBYI5CajFm5uY4B9N5XWPRSnRITl3Y4ZDOopLFHk7KoOjNwn
         cVD07ehQFeVH1sDVL875x/c/e3sqt2SM4fVY3aZvYsPQcPf7hPtlmLKNVGmPRA+j/vjs
         o8q3yjtGpoqQXijpkHrgDocJPy9ZoAq3AYI87PmM5AElCQb+GO3KxwPuWarFmE+jpqvw
         0YCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
        fh=vIZcrsye4Wf2cMC4+IXyvsa3wUPE2vC1bgWEbwTq1zI=;
        b=TvW5a5OU6IvYnCAGCHRU0a8jNbMAaNYDKpAoQYQ8KuePoIu+FQvLfH+T+gNv0IIbYC
         4MZVEBUoBAN43VlfLrkE+mk9pGLvvD7EpvWw+6fm+ZckGOf2aBHjhDobbks6hXqLE3QN
         oPhpliJlMvurbFNX7nBR2A+2wOiWBGiYWK1oLbi6hLFROtqiQS7U5bbU7CR5fya5RfcZ
         uDd7Uu8Ga2YD02PC2xugavAi5mdrI+VhlM+PcWBb5oDfZD4vpQxsqt4e0j/xZDc/E1Wo
         7TcQIa9Ya5PGzxUItjdy9VEqLI8u0JEMzKGH2FpocBNNcgbKByxo9ls69m+UL9GISedo
         q3ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386286; x=1797991086; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
        b=ZmqjAnn4Pp/z00ttyGNEnbS1xLDFPDV9Svsl5gbLTgc50vZyRuPq3pToxTZInixsoZ
         ND0C0T1AnjcVWxf7pvaHvv8HX5fM+1/VOhlykg0JK955JKnhLL/A+GeZQsKXU9GutaoN
         4BMTTxnrMWVtd+c0o5/42bA77zOuG/gH//RYzhdiW8a1t3gTmsLzzTL7Z5Anmla+sSYF
         UmOKIjlG9ZA9PTksVrgRZ3kYJQycXs0jy90fSHfbCYt5wlHBSSvQbxFCwjGXyPHs5VfW
         6tsX+SHbD/CUrGFGH+cc/e7T5MG647KF1SnlSrCPFGCJhnx+vcKkM1lAX2FhRLZiRkX4
         JLAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386286; x=1797991086;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
        b=aEClh2tp0PRv1Y7J5RMNavxX6Tc2ar0f1zKxiGKkq+yJDTjf+WpHvDum7bxHUFL/p4
         BKbAl3uepsjbMwqfqccR0OaAn6dTEMqLAI4HMgjyw/dYjmy7Um8t40oRTkRWn0AjmBuJ
         t8kGEQP+vm77pt+kDHZNKkQHBcSM5YQbF4JodT+C6u68dokQHbnX55DYCkiZSGXgj3qM
         yNhsSgsDY4yPrPwRRIlG2TrUPP9BQj7fgSPzhlfGXxwwHXX5F82EmHZ4W9rSng5+HIZD
         oUjTXoCSVNyOw3a41QGqEQEsZuzlDnxKZvcx92fdIS4MV+WbgMIPQ0Wu/rDnd4XRPtht
         4x3Q==
X-Gm-Message-State: AB4q+uHgjxkQ6tpmSqbxUArJ2Sa4ddPhiHjI1oYfgiXKphcxKIIA65gZ
	GzwQsphf4pdW2P05hLbdVXMVHTO2VAvFzcUq2wGHgw5G3oUzZx0QcDgYrlkyXoK8zQLxtJRLsYy
	Aevzz2vcTcewxjdme5U2nKSUrhtT4WBE=
X-Gm-Gg: AZFdTZeUMmBi43e+JZYCeG/IVMyTaLeBxQb+3foiBZuACisWw3YhBSRAXZia+Eq2MYS
	+UEHumODgqEC2VgiSGkszrmCNYOftaVmw+zw7uD+cDjWTB4BLnu2DISLItDehjD1MIVVzuMHq+z
	GFyWb7OE/f1U4hnRdWix7IMvrlgijT43QwQSX4TyDi9uXLfDk3urHkJ5ErzUi41xv9Eyxc3yp6V
	WDgGqCsm8MuooMEslVLrihJ6RWVtY+QpYOCK+iVHV6AG6TGNcePI3CbhGYhG3AwjDFrP4Rh5lCi
	PMesH9HSlLNmjQRYlcda50oEbGft8tTpczhYFdPHDLXX3T1oO4639KQqiBJBUvz0wLBPQmAnTUj
	DH/SbjKmkZzgRb8uUJMIiClPEVFVone5Dct9TOC7jR+nF2SSEfZLlTKG9qgsJTr3KFmOsGEGrYq
	D9AifmtzjW/6PEShSXYMk=
X-Received: by 2002:a05:6214:2123:b0:91e:8d6d:21c8 with SMTP id
 6a1803df08f44-924368400cdmr17984596d6.54.1797386286201; Tue, 15 Dec 2026
 17:58:06 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:58:05 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:57:49 -0800
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
In-Reply-To: <741b68cb-2c25-41de-9b82-c7392f4dd350@linaro.org>
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com> <741b68cb-2c25-41de-9b82-c7392f4dd350@linaro.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:58:05 -0800
X-Gm-Features: Aa3M54pFOZSSAX2yY9I-VZCpui5Vxm5HbkqVx3JXPid9V8IW3gehEft5mfdpUzI
Message-ID: <CALemegGwRnM6DwuGyXxd_spS5w3=fMLSRTe=UKontgpd6GAO3A@mail.gmail.com>
Subject: Re: [PATCH 2/2] media: qcom: camss: Suspend PM clocks on runtime
 resume failure
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 02:50:44PM +0000, Bryan O'Donoghue wrote:
> On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> > Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integrate with runtime PM")
>
> Not the correct Fixes:

e4a73365ec8c added pm_clk_resume() before the ICC loop without
suspending the clocks on failure (and 907488352d41 first populated
pm_clks, if you'd prefer that). It also reproduces without the CPU
latency QoS change (b2aa42597d06).

Which commit would you like referenced here?

Lorenzo
