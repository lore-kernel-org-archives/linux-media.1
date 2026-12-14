Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262417;
	b=1pGxts1M9txkhRjfdE781hq6rz7yNZm91ZpY27hkFSeva2xU/ZfhYvVzeIn3Um0opFKv
	 UJjfYl2PHaazWjNEHW02E2YUSvEdIkSKc8LCZq2bMDoCv9By0X20+dDie2q2kKjdysdyV
	 YUO5pR4jfQCb7i4iCyM1sf/weElB0Pefq4IpQoV7BtGlni+prd4i2M38f5be6lYu0gMzi
	 MXtGLFOcp3m2AK393JXG2QAf7x0N2NZgkYwbkOhjTPjtJ3WyW9+tTQaHvVL1Ylxmbf+JI
	 wq5SakY0s7Chpng5sbOHVEK2yCiPqHSryztA8PkqFnXvb1dOTPLk9/CqcNLkIxDVDHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GL2hLhpMu8F2dWPjxVIKEI6V1XYxtUgKF82lgGZbCl0=;
	b=eJExB7mOL00mWJxDa7RDbt3mmFJ1dYP2pNmB75bm61FgUcX22JfuULkphxCm+RbPxgYr
	 4LZ29ws3u22KmbdBnTbVFNhm9uLO7MM0BPGLiRocLcESx4BcDqksYMYGFK3/jqUXq2zVB
	 nwdHTOAyd+CWWcdx1fMssd1Y5QcAr+v25l4sqRey12aFnhlZTcKdDRmDn894b2WaPo5UH
	 CWT0Bcdz0Cm9HpUvxhZiSKTly3IDVuC2VCXKRQYzdMJtFf+Z1w3OuRxcrmQLl+0r6Sg3p
	 SES9Yhs1Jf/bSePcseQ7yKHyYjtf/yVR+o+llhvaRdRYggwesogDWGTulaAm9hxAxrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aLiMofx4;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB32606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 15:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aLiMofx4
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so36010265e9.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 07:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797262415; x=1797867215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GL2hLhpMu8F2dWPjxVIKEI6V1XYxtUgKF82lgGZbCl0=;
        b=aLiMofx49miJY6pbErkye4njdAQLSvMKK86uE7ReqrtzEa20/zQp74PgY40AmiggcY
         3c2Ppj+xlfw2PAukbrWWM8dtjYfix2CMa/cBaRs7sd225TeWEVG+ExSFESzOEGl7BKEL
         VTPnJICMA10IcoZcik0mZScH3y90Di8583ru2m0lQhN7eHhcHuLIs2UwVqplnlAuRMi6
         +NzYeRbObuWO5jFIk4DKp1LAGShXz7kQF8NhgoSYEyIF4JkR9TMc22uGFCoOUigZaSwp
         uik9qFiqjuCo9fHylmqrUtE6gHV55b4SI6BNUYJb4qzxpavUeuuQA9in4uqODQ2IfKEE
         IH/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262415; x=1797867215;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GL2hLhpMu8F2dWPjxVIKEI6V1XYxtUgKF82lgGZbCl0=;
        b=njfJDBeGtVC7u1jmyUV1Km41DDGoTNqBw8k5u7+2F1uh89foAhIczl1ULzuWOMGBRZ
         LOtfOZP3JAddrSzW71h5RVnr63LvUDjzEwCg5LMSngyt5yht1BfoTP1OTB8/5Tf0zga3
         5hixallhpg8V4yof0s0PhU2NCdhsgC8Co3benAMoILcJiUJsGYbRPNs/C7jcSCEDIeRx
         b+tYv8BNTS768zUu6VSX77DoHD0HNXoNU9EPFQpaxf48irfpcpkE/p9rZXWOLySy6Jkm
         IPxyHcuyFv3Iq5WdR/wMhXtacIRCLCJEpj5rLU08CYZkLFMLw1hfTrFH5zAxMlEDN7Ld
         2ekA==
X-Gm-Message-State: APuU4Z/o0vSLeAshcj4ffnlqGgG0D3M6o1sjzqmsy8AZN3B/y9Mb0Vb8
	1QqqngHzuXIfom+2Vx0oAztAl1MiDMDXJRhu7vxK0zM8nbnPmpYCfQPpq16/0tN0kFQ=
X-Gm-Gg: AZFdTZcMFwiYdE/IKocDrTaeoffarhnd3DSFGOws1wjjtUlpgTwN/0PB6ieIQwBW91d
	W4lahL6vqHiRSiGz3B60ufpXWiCR3FjVKvdzXIZrffJz2CcvcVkJ5qt//qQCFPtBpN+iaNb200F
	shsoslFZ0fwpcYsS+LQfaeD17ENkoNyRL3hJxY5ZHg2TI1Z19EWgHexZOqu6QqvyRlySxbokaXk
	oIinNOsMbd7HylBfQ5SFTab4GKse6LiqP9O6YU28tmC+rKg39bG6llELhFE2IgqWxgoj6ABpzRt
	fmEBtFqY87z7n0bpzChWo4FYd4dprp+hYMgFQkSHeYI3tyBEQlw+Co4L6MJesbocqscjMWY4V3w
	/ut2H/l8dGDRtitKVINqXtfGazsNdse6+KA5SRy20kxEkGz3Xd5eenPduxCQJwH7eJsDBdmY7Lq
	PavKi1HdJQY9aEZZUHZrASLto/RJzkFE2JmNrf1Ce++E6Pa1t00aZHjd67GnBejz96r0xH0IlDY
	lQ5UoKGuV40avI718C7uWzYB1MA8+eGNnO2ZBxXqRnhIkFv7c5gOfvW9Uw023J/jCmJd7WVK7yV
	pLfBCqsyKlpFAEBxIqaHtkI052zT99Xlruj2F3GBgyKGhMsIZiK4zLsd4vsC0Nc=
X-Received: by 2002:a05:600c:a11b:b0:4bc:549a:d4b with SMTP id 5b1f17b1804b1-4bc549a0fe6mr79871415e9.14.1797262414842;
        Mon, 14 Dec 2026 07:33:34 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89709469sm6449855e9.2.2026.12.14.07.33.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:33:34 -0800 (PST)
Message-ID: <8d4971c2-370a-45a5-8d31-f951aaef3d1f@linaro.org>
Date: Mon, 14 Dec 2026 15:33:31 +0000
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
Subject: Re: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>, bod@kernel.org,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Allan Siriani <allan@fatecpompeia.edu.br>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
 <068091e6-1b7e-4ff7-bcb8-c032ee7a5af3@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <068091e6-1b7e-4ff7-bcb8-c032ee7a5af3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 14/12/2026 15:01, Vijay Kumar Tumati wrote:
>> +    camss->has_iommu = of_property_present(dev->of_node, "iommus");
> Should we rely on iommu_get_domain_for_dev() -> IOMMU_DOMAIN_DMA 
> instead, in case the system disabled IOMMU using kernel configs like 
> iommu.passthrough=1 although the camss Device has iommus.

Sigh, I should have just reverted the other patch outright.

You're right simply having the IOMMU in the DT doesn't imply its used. 
I'll V3 this.

I was really hoping to fix this before -rc7 but too late.

---
bod
