Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591811;
	b=bYsZYidva2ezw5sfHll0XrwNXX8h9vQs+NeVboHwK0Mwcm8uk9cvGtmC3I8rjho1AzVL
	 5EXzP5nFienn9Kj8Cihyn4CcXL7G3sOBKsgI8sVNTmId/71b0Nx8cP2v6MH2iuGlfYBKh
	 e6jJYWjRtqMNVWJzJ1ENLR8SPADpvZUG+TvK5nChHeSiWSXKepoAiawgIMDLIzqxl2Zr1
	 iVHo1EyzQiXcOmY9l7lEfYafuleJxebm0auGMsuc31+IBw/HUiIe91GX6co61DJJXX7yJ
	 Xvysz7Ki2qPbnjfSgtNpjrcpX5H1ny5tNy9vEGtxRi+1qk7LDkVVUtTdLb/3TrVkSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Zrgx3ECJr+Ll/vz2X343P9WlfLqABBXYZINHl0gogiM=;
	b=QPUL2NNwbvJTa9uwR7eT36ezHFMVBb+7BGyZPjCbrNQqI2y/QrmiJLrPGsiCceyp295I
	 YTl9Bjdz1oS1Cc4SKxlRRVWwH5zP2lXxfDiL8dUfI2RsQuOhkQgCPQiXUFg6EhLS7v0An
	 bRMiieuLHc8uQFJh8CTBw2eIT79w+UHXKN0InE6u0CDWrg1iVeoa5jyQm6oXTvitm5il4
	 U9MStqXvB4e0xqLNGkb6+taQX7uHAcr2rsqltCdAO69MGujQ01Li+cnuCo0c2dTc75V6H
	 AOWI/pKj/DMkWXF4r9wDP9fRBtHV15wayLnAmriY4dWRTSkCHLGxXHWiVg3nJS/PZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LF8gCfLe;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE92606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE92606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LF8gCfLe
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1068037f8f.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797591809; x=1798196609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zrgx3ECJr+Ll/vz2X343P9WlfLqABBXYZINHl0gogiM=;
        b=LF8gCfLe34NDXysy78Uv87MPksX4LHApTSpPh4/OCeU83k4Co0Wbk+7oHbsLw5cfNA
         oTBMFhPHPph8hqHzeUohhOPATWMwHi/fD00LddigphnOfVVnCxSh8l1V7Nmz9eIGO8JB
         lYkU5ev95D+3z5HQoebaqvFs65VWgGab06yXE4vSZMheCr/rnOfu836zcCPYu3/zFKJ2
         rQZCIZ0IiBeR2sKQXed9n/JEQumdi19b6dPjumqgnx2Yw7ZLtrRNiLsUcKovuBVxQ4ZQ
         8aHE51iG6NQdiNZtmADVG7PTrQCVLe5VVV3Dl81D0K6t9CUU1d+4U8mElPR28GDlfOX8
         WHSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591809; x=1798196609;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zrgx3ECJr+Ll/vz2X343P9WlfLqABBXYZINHl0gogiM=;
        b=IlAzXdC7LLf63NsrB4PYXcBe69liFc3xDuZ2WJj/t6sCBe1qHaUzwF+9vo8mY/3zoG
         ha4RUogw46cSjp2VRgVUXF2R04PJo3VWFQa4m2dVos27w1KU9Mp+0aOPoNaQfiBSA7ob
         R+Micsrl5tWyg9viR+TZD76lutI8/cbeu8BhQroVO3PnexHP3R2q8cJhaDgYWNt029QT
         BwBK+FisFVznpZuwxzgiE837XYoKjdPS5ROKTWvxvHXERmHbqQEGWlYfECEONPNI86Ti
         rY/CGAhX5+v4mZp61j0iSki+BZEgfu2kzQxh++3QGE75fvVZWhEW1+pYKccQXu2o2U1k
         hGlA==
X-Gm-Message-State: AB4q+uEheAdJfPRUHaBYE0/7k9SmvaU1AKckvUJClnEP86e5o8hg4iud
	k4m5Rs6YzwEY8AsiHjngUmxR/OfzCSX6MJylI7bhxJ8B894i8zMvInEe2RWA1tUJq1g=
X-Gm-Gg: AZFdTZcJrIQLTfeVNBLg5e/hmmmV+BmA5GgawMgVOQTLll3zTR/a597XJ6PjepvvEep
	9NMbhJPjWX3ZwbPUbaAEj0l1NgqEZPoLuQ+x4uUCNJkM9cnQfmSiAtPXZhXVZdGljRQ6e0gOC3x
	RfKnuSQR2TE5vos4y/Vpxj0ZZlACh72Kp5zCRRFjtSHL1r0qxMZdBHguvE36ebmiHjiXyOc5miS
	wzHsHZlRJx9/ZslQsLKClmz2b2JZn/2p44sl4ZFqPI8CGNgqUvJvK5odIQ8M7wjNStFZtird1Nw
	cRoxbwz6D+QYddIAYyqIQOpqWDJgFAtLAq4MYDZtinIjIFebsUlJKpCXjcC8MyNOX+OJl9Ka4C3
	REReTmvMfCi6QpH3NwOZeseQ1f40Qx9d3Jbi+P5UtOMIxgAYgFdcoigfv0XUEePyRMcPVebHleY
	vMbeb0txs3G/9+BxN8sskdfWnl//4PNaWUC62wENihaLvUfFiPOwnINXIeD1B3YxOlu1CiUh/UG
	6N/zR0J+ieloBhu/WRVbh9AtplC7u8unlNYQwognug7jZDPwASMvq20PRdA9+zeuS8i8sMKaedP
	IPdjlZ/msFhzLA8YqCIIccCQ8+z3a3AiiZz3KxLc47Yz2rYqAAFzXiqZ4+Krgg==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bd9e0fdc3fmr94968775e9.13.1797591808888;
        Fri, 18 Dec 2026 03:03:28 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm8633307f8f.1.2026.12.18.03.03.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:03:28 -0800 (PST)
Message-ID: <04cefe8a-b5d0-482d-809c-46d233883168@linaro.org>
Date: Fri, 18 Dec 2026 11:03:26 +0000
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
Subject: Re: [PATCH RFC 2/2] media: qcom: camss: tpg: Set entity function
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
 <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 10:53, Loic Poulain wrote:
> The TPG subdevice does not set an entity function, so it is reported as
> MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN, causing v4l2-compliance to fail the MC
> information test.
> 
> Set the entity function to MEDIA_ENT_F_TEST_PATTERN_GEN.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
