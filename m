Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949051;
	b=H2NucCv2l4zt0AWbPnIXUvWsyv7rE0HGbIRVwuNBsUJA7HTI38LNaPVJ1MePWhecF8qU
	 jsxGtUaHWhE39Ys0yfAneaKIjPVRkM+V7Po1hA8CO+RS0SM8fwZUZdrotvZmgu3J6X8q1
	 VrMina1WAGB+RXLW4PhGlpSL6oV3qDB2vVsn717JC5z6IzL1gezP+AHV+/JDOWJpTPz2F
	 mhByr9wfdS5WPmo63eCZzK5GSl14/7TTJwX8bFNBsdTxUdDl+E154OnioyDq6cKm/yOCm
	 TBmvbWbCSDgTx/xu3/rtiFDBXxe5uJVJ5sviRLCcBbrk8i42iLm2gz/u9gTr81alXYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
	b=wPNFZJNhxunpVCmjuo/1ZugHBh4MdJCld4qDQlmI4//XEHzhk+on4hqL0Zq5jNK6ECdJ
	 wxAzllotko67C2vl8dSqW9Eu9myXY0BatgX3Kva0wJk6x3qTQOsPCYntcPAa8Ia+5mfLV
	 UQhGmUkyyz6YOFM+aaOm9BdD6MD459yFvYVO13N6JPfjUGOaa5ZxDxXdVW6mPEuPQoT4Q
	 lyv/Ef8D4sRiQk54ijPVDwUM22cIF0QnRYh0Tkul5+LuCF35jQ7mJ2/8FOkBiAbXKvE/k
	 Dh0UUI06JcctQXlhWrZJTHwJPPAG6STL4rTd4rOqvJbv9EomBWCcYecjOIaKPBJ78jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=djYtzq+P;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB3D606A325
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB3D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=djYtzq+P
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so3169725e9.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 16:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796949049; x=1797553849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
        b=djYtzq+PMg1E8sb2FF4MoGzg2GVqu+ZxM7FMRTr7sBnOVMzFuCNdaRnQNGsv02/Y47
         4yVuXnxWgR84x0DxAJkceq/jY74nDC0lz5nOr3+L444GC/RV/cWYpZHgJ6FP0WwH4H8J
         08zyXfaXxuD4aN87ZJEJ6Ml55B0EAb9PcvkLXLSSJ2qxPjnFcSstZq4D3HZpFZt3UVb3
         9j7NqSG3mv2fbp3PX6maeS4UTHhz3qBXXRLUfBqUOQBS2ym9raR88BsvUhRWhnoGhM2T
         8cHD/Mw3J9Qr7JcAqCDmBFm8jQ5aDk3IwuMkdW3pGwXFodf+WkKnadi7gfhUCtPo7CuL
         LFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949049; x=1797553849;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
        b=FiNahsc2y5YGeJPt2EDtsSufN5pdWEwzP8tqkQQqi/aFjDSj16IUuPdnNap13+5Wyy
         7QNbfjGpuHqJa/oC9KlgvbegMucafwBL17aRThzngxKRZs4JJq0zjvEROrkmMx/EM5lD
         sRrGr41AAnbr3wFrbDAps1R88tQpGp0lW7TwraffG96tO5iRv/IVQ+YlV/QBIXZe8PTC
         ySdZM/3B8vcMEnleYKUpuDmcIreq21LAsbxZec84S4Z0kqbO3z0G74XDUV29+rMWlptq
         TH7FUS9r8+8Il7u4zWaVxjxZV0aVZ7J55QSb2C3th7kPc0kuEAWX0P/lEqQsUdY2egRA
         fs7g==
X-Gm-Message-State: APuU4Z8lORQfjwXnJzudcwA4mR8PKyo79sxsT9Vp5mKhN1kzOsWReY65
	V/dDpmdqZLYPJlZS6NPLqpNMyK1tENqlxnrHeVxui75tQ0IaeElbvmnosfxIppe3z2k=
X-Gm-Gg: AZFdTZeh7m53D50vty/TdZ6+CEo34QNgsAw/vJylqlVI3jyPdlbwA+IM3PLHL4X6+Wt
	w58Xq4QgvIQn9nsGhwtgT4SWp7WW/fryJFFx8JucQPGj7hK9AmG741AuNgrJFf2NfsQtcgiNWAr
	sp4vL2e/+wcTseXDe758MU0S+i+P9jD4bkQgVP0tr0Yqzc6/Vdc/BEE9NI43bYhvINr6fHr337K
	64vD7UogbrCmtmBuCyssq2jI6uF+orBvWs48hnC6Y+kFxdZELyfPSv+/Y/VjqKXKW1bGJ6NwwK2
	HYBzU56pxBygyJ3Wc9FdNhE9Al9VREdM5SSB0rBnLTLcGlkjD+gpSx1EbAz1hLcvfMbKV0o1Gar
	1wREMXw3DQn1dWsrFbbM5mS6w+kMpV0CJQe4ZT9g2ynvXUFBnoacq3RMZMQcRqnH7ulNveY9nB7
	sdxV2il5qrXFhdZkqxPZP4uRtcqismowlnGmZzEJFb8Uo5jnhDl9sA4gYItQJzTqi4AfcsslDKi
	hShiOqlnCSGMpmiaxvpvjcNfrSyDo3YY5jETvLo2IWWIvvH8qR6IUrbdYJ1HDp5GUrJc9URz1t/
	H6mmqPIIHaRpR08b4dnB1m1Xt3sAYQjia4NbCq48/11kMny3QNUuTM3tz0wiOg==
X-Received: by 2002:a05:600c:5486:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc27a34021mr17016715e9.20.1796949049315;
        Thu, 10 Dec 2026 16:30:49 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm1808097f8f.16.2026.12.10.16.30.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:30:48 -0800 (PST)
Message-ID: <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Date: Fri, 11 Dec 2026 00:30:47 +0000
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> The decoder instance init uses the format structures right after
> allocating them, without checking for NULL, so a failed allocation
> crashes when a decoder node is opened. The open error paths also leak
> memory. If the instance init fails after the formats were allocated,
> they are not freed. If adding the session fails, the control handler is
> not freed.

Break up your NULL pointer checks and your error path fixes. Also nice 
catch on the free() of NULL can't believe that code slipped in.

---
bod
