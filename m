Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243973;
	b=aLgL2/2SU5kezCvF8wRWRltriT39dDawGqJBU/FABp4X2x8JgkzKh5ggsVWfp1oLIGtC
	 c7a2TktNYET4QCESqqA2MapkQdAAUjFYzCB6pKma7/qI88XMA73IjrHYAGTIclruWsu6s
	 6ZQePRwmtg/IW6NU6h9gQ+ydaoxN+hK5vFs75d1t4Q7cXGzJfWRVpNxXdAACwWiGJCDy+
	 O4Bw89W5oJDYYQkPuqrzWZ6kMa2f9/vFNGUQ1b7DquVp3lmv90lXrHMlZvwllR2+C3oiU
	 MLEr3QpTOWSTGuTEit8trZyEHKM7Q3FaWknfyt3ZbZ/UJ10eKbBFXeCjLByuPxrKOJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
	b=FBLfdFIV89+LlWy+7My4kqBoNxA0iODrjtF1OKlfLWm9k7BqwYG89ELICerbHzkQ1XLG
	 TzgcTLNICyTM8hLLN+3kiB4kdJYghvEsRvsieGjYKhK8eyj7XYIGnfprAcJwiksqLA6zW
	 wtncN+t0zCn/zmj2T9EN+wOcgB70Coo/632lvMNrnbLuBRzdg5neW9Kua7bTtlHNJLb7v
	 Hw42Au3RSKv4aNLV6sA5Bh33wFafL+FjPpBdqafHLuxP4/DwecYL3dfrptXaRjBq/UQQH
	 woxptQh1rQYhDjeidSqj3sjhwYJGtE4sF+e9/XILnZf2eN3844lvb8YaYHUoYk2zn1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dakUkIUF;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0D9606A32C
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 10:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0D9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dakUkIUF
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so32796205e9.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 02:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797243972; x=1797848772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
        b=dakUkIUFhl7zXukmZxVs8yiqQozBcNSImTtvfxBEtLLMZMVx3kZOb7+yhmoNUTHohK
         uPqf5j1h29hjxsaHoCcVB2IaCN3DXdpqRqpe4AyU7NWiHb95QjrqadOttfLD1hiAGuwF
         y80LekdyGbWwwMBUWrqHByTvo3wM/1Iogay1y0qJAg4kMtk0JAdrmSLpIQrAhzZ/hQMa
         awahF/Vpl7zStL1luQC1TMPvcnMkFI2powQwuXYYIoZI8H6liEnrND0faYqTMZ/sk0xH
         BTYpPytjyGOC2eRXfYhZ1JmmdAp7f6c4c4BAfKQdt3ULeqGnjSWXaORMdShkSSj+gxcL
         xPyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243972; x=1797848772;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
        b=pUa7sG04Zhwta21iz4+F/wo6byLdtbDZ4cuATLvV+zSnnYCdYs00dct9Yq0uMgPLWw
         YeRIrKdxvjndlUGQasFltRVlZW2WzSBa77yEXdSyWA3AQNcrX50SuVZ7WoxVsMgo/SUt
         MBy+kCk8Q+Sq6hw/XTV64fm2sm2SEBWkm6ln2vot1nlXj8go3d+R7hTn2taBHU5AfYS3
         20a2oPLhjuG3NqpSNVuc6vj3+PPmaYVm8cdcnhgjLd4n1iBzO0RVsPWtBNwWEJWNpA8L
         W9znbBM5ipRZOA3hOAqVtAyYjP4J6SGfk7C/FxtcnKKbo9ADk7i10l71y5yCQsjCrAuM
         jwwg==
X-Forwarded-Encrypted: i=1; AL+hErEFtRWfRWzQCD2+T4RfXDGFQjj45wjFZRzzqBeLKp7vSMsZmdueWNgj87p1SPCHAPRgKxvTsi8nhPozJA==@vger.kernel.org
X-Gm-Message-State: APuU4Z87rqmBpC1CD7aG+5zsCSeZDedinrpQbep5q63GoTG1FS/8u13h
	oxsVZ9vTqrbcYS3ntutJp6zQxU4kHVresQLYkSPjqdZ8IsvsPtljnryFs1sffM/WUWU=
X-Gm-Gg: AZFdTZei7DJlShI41QFIcU3gg7ItfuuXAZVj9xx5gKQoWQGMhLB1rLqCSxP0JZv2gRZ
	7sxX0N9rNOelWc7/g3C/WtYuztwjj+wcGWhxObn0+qZf/lQL/mFP0h0FxSO8awWHFE9tFRP6hoB
	ZpB9uuBK/FCs1jVFOX5ODUWsmkFvL3GE7v+iL8BORqheajelqfQAVvCRjwzVQUMj0w52dY4AtZq
	1TS+ofw42a06TC5pRfY9bf2y3atJg2Ev9XU3GwOGfz6KOcEiUMa2yV3NSrTOPycvyt9xG7R/iZN
	IufcysmNSbnEL2FbHn8baEuXT2fNVH9uZ8B3D41Nvmjx+4cfDHK5m1vUao0MuGAmyklLwzkmQS9
	8wIQ8Z6I7tfyvzOtNryJRxTyHrSxj89ibQyxk8qoaYIEJvpzgBmgCZqUU6dCa1fM3APfk2UPVb1
	YxvJAj5SRuSkiQQtUmGPrink4FlaBcM9CcrrvUEM1OgTlWUfiTIz/c9pAsH62QqdXzPzywmz1gl
	i9gipQT3JuyE6YNP4hLjuYTgGkjUiKIWo9MQPOnCSHCEjfE+ZMHeMW5DjkTKlE1N+n3xG/WN6aw
	s/5S0JxKBPySODKC4IkC7HPH5npXAerTCJRsBQDJF6S6AA2Bjlvt46kLwYJV48M=
X-Received: by 2002:a05:600c:310f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bc368a4f9fmr101969255e9.22.1797243971845;
        Mon, 14 Dec 2026 02:26:11 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm161805695e9.4.2026.12.14.02.26.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:26:10 -0800 (PST)
Message-ID: <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
Date: Mon, 14 Dec 2026 10:26:06 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
To: gollusciolorenzo@gmail.com,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> Commit e4a73365ec8c ("media: qcom: camss: Add PM clock support and
> integrate with runtime PM") registered shared CAMSS clocks via pm_clk.
> Because pm_clk_add() prepares branch clocks at probe time and
> pm_clk_suspend() only calls clk_disable(), the shared camera AHB clocks
> stay prepared while CAMSS is idle or suspended.
> 
> On Qualcomm RPMh platforms (such as Kaanapali and SM8750), keeping these
> clocks prepared pins parent RPMh oscillator clocks (bi_tcxo) requested
> across s2idle and blocks XO shutdown and deep sleep states.
> 
> Replace pm_clk with clk_bulk_prepare_enable() and
> clk_bulk_disable_unprepare() in camss_runtime_resume() and
> camss_runtime_suspend(), with a devm cleanup action and a
> devm_clk_bulk_get_enable() fallback when CONFIG_PM is disabled. Also roll
> back previously configured interconnect paths and disable the shared
> clocks if icc_set_bw() fails in camss_runtime_resume().

Just in terms of a patch this is a classic LLMism - too many things 
happening in one patch which should be separated into at least two, if 
not three.

You're trying to fix two regressions here - so each requires an 
individual patch and appropriate Fixes: Cc: stable etc.

---
bod
