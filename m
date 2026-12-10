Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941399;
	b=zK8o6BbQAZOHM+aH9pa9a9arb7xRKYxgpJLPNMxdHTht7PboZJTntQJYgay9t2btxAQj
	 ipE4GhyfHDwKvv2UUQ0BLQSDdWzMRF9uXO8DyP/J2GLTg+wyjM0n8481Il1qxFV1hPttd
	 P7dhA5x9RFsJr3xSB9nsVhTG8luzwuXZI4Hveu5QdaiLsNpp9Wvq9p4PBDT/jNM2b0DQT
	 xYWtnA9mHDQFNME7MrkQ4X8y42NL+PI6F7hAIlEe2Ze+kyVW07yrFsvnGLVnUSWeZGN/I
	 j2Kj1mnExgqtVkbylaQPTFf2DRt7f/pLIlLxv9duXycEF5Gy74E2+Ds8a1fpRi/9ndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=l1qAoauHQQiB1Wk0GPVbKyi8w0Fk4bcnBqB+XJzpUkw=;
	b=LEMcDiJgAf0ciG4xinSgoBA0ANbdCH9b8iwi9ViWngQnKg5OCZFvWswblHNiCKgD6WsX
	 sATTUZrpRdGUOF0PDpnhp1qEtwomVEUDKunO2O85VM/Jn2drdFh8TKQovsafmhGfWjzDd
	 QQ8eiLK6VGRafBF5LMQkuo19yFlReBKupU1I8BRQfBY6lRuH/jYLryrDgnzQ7LplgplB6
	 HPvlhbXDfgxdmfnB4GaVa+2H8Y9SSxh7JsrZfkZPxahgmmXSYXSD5Le95PCucYh1MiFu4
	 SHtvlhzqaWqN1BLluykMhRMmgx2/GQZOpQmdXq7Iplg19CpNa0zN8nYOSkEXcb7dOlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hYhoQN+5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB40606A31D
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 22:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hYhoQN+5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2948c65dso720035e9.3
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941398; x=1797546198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l1qAoauHQQiB1Wk0GPVbKyi8w0Fk4bcnBqB+XJzpUkw=;
        b=hYhoQN+5TZgWAWnhtIsbfYZ1/dm70jS7iI372IKa/dmJ3kYBhfWWK/+0Kivus+AjKz
         zKUBE2AhH2Gy+gX4NFU95mYnbssIHSnXfFmxLFAvsratWYaMp/wC+AJuPR8AxJo8oSqY
         EJQfxcdOODoriWbcEO9KJNNjjPLvBu/Mu+bqCo0g+ydk0LoWo4Oa7v8XmjHRg5DN3Cbq
         RUJRXUW6mxHgTmGyTWvsl4pTTz4TVzUtECyJkU6bFxpUnlWoFew6cxQfJyOJ6dni4O2m
         jfOnxH4AQ+Y6pJ2lRcYuBWqITiVOf4/O1P/ey6h/8DVlgaI8i8jA1ODOYo/iSCQSsJys
         IW3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941398; x=1797546198;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1qAoauHQQiB1Wk0GPVbKyi8w0Fk4bcnBqB+XJzpUkw=;
        b=P6/DWAIOET64Q4p3EcbJprL8O//OZtdMOhveyA3+Twroimw+johWfkI2lrRcQXdREp
         Qoj1D09OElWvXiw7fs/a1U5K3V2Yh0I2NbsDZ44i7kTHWaqaHm4CcIL2UILixW5E7q2/
         hFhSNTAdUK/g2tBXj8F9DcWguOuoX1MiECJkt9YIK62jLi/s6cOG5JOFo9+H4vRdZfKl
         TyQTZulQJBucMQ2J+rsO+9xXqhqe6HurWgZysBXO/XH9Zoh9o89APgPyXh3zEWj/W5D0
         aCszcc97oQkZe2m9GC/YiSL02uXGDjRgdrSL2aVDpG1CGQI2qOvJY9UAPjon/p9HVQVE
         Lq6w==
X-Gm-Message-State: APuU4Z+DwRR9uNdxkR3l7wltO7L50osrRGlqEWqq3KmkYtKO3fpSo8QK
	dZu+SftnAAt3tgNU17Lf4uGk/zzfDqNmCNBJUYFrgGb0d9XO7DHV/spxB4BpnxTyJ0gE7Iod9qk
	N9knuENE=
X-Gm-Gg: AZFdTZdij+hpDrivSVxIzfYpVwTxcdwRlyDEOQ8XXUjPH+m8sNqvPOMyiOjzAmS+BKT
	moscTyH6gJ1Ga8OMrBeNyJq8h2+eQ98LhLu8fVE+SWuoFeOmvILMO15MiJcTedFfnhjSBIxzDt7
	YPbvtyXj7XA2GjRhVK7Uekw7FnsmarKxokhn1TPjBMkRAxBFxNehKbf1dhlFyPHuTwg4mgqapFX
	qFw1SNny3eN7RksU5BPJwepEU4xkrH/2dHUDIAsiyk3IQ8tUNOvhfmoxnhpcxDhx4y0aLjWeWiY
	CzrA33Ui5/p/7IKHcUwIJzkkQ8cXvX22J45wnHyACTQDuvq/tHpG/H3t3KZkdIqQChh78w8TM8M
	ech9G4TlD0BswzpqxysIdUPo+9e8Nky+Kr5z4XUC2ctJktes0XxQGn6gqF7jRiOMmh+ofBsTYp8
	JXlBQLYm/ZLBVvaBFq8j9dmOBhttKcqrb0bqpiPa798sjDYgXdW7t5LH5vKZ73zsLy/H7c6oxPK
	b2332+dt9sK1CvT+3zJ99Dotjw0L5r66hL3Y7PKRmykAsk9cNnO/4foYGO8xqOmh1bIRyrA+IBG
	7OD2FhSYxG0NQT4VEB0YJDA7xPETDW+5iihdl/gM
X-Received: by 2002:a05:600c:3e0d:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bc27a34038mr14088455e9.25.1796941397594;
        Thu, 10 Dec 2026 14:23:17 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm588515e9.6.2026.12.10.14.23.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:23:15 -0800 (PST)
Message-ID: <0a838c76-80e4-4f90-a9a1-9b4eff5f5bd1@linaro.org>
Date: Thu, 10 Dec 2026 22:23:13 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 03/14] media: qcom: camss: csid-340: Report the
 hardware SOF timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org,
 Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-3-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-3-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> The CSID latches the global timestamp counter at start-of-frame into a
> per-interface register pair. Implement the sof_ts operation to
> read it, so that the frame sync event carries the time the frame
> actually started rather than the time the interrupt handler ran.
> 
> Measured on QCM2290 that removes around 36 us of delay, with ~8 us of
> jitter, from the timestamp userspace sees on a 60 fps stream.
> 
> TIMESTAMP_EN is not at the same bit in the PIX and the RDI layouts of
> CSID_CFG0, so replace the single define with one for each.
> 
> Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
