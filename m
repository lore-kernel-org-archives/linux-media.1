Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949418;
	b=oSwTSJ17XirUCzbU3H9DJ+nCmti1EjK8UI7dr+yb2PR6gGrhpUUUOqAfvTYavHalzpnN
	 dqjV91GiF3zsgaBag31fauYZrFy8oZMrexBGcn1RbKRekqmknVB69vLulTledPMZhT1uX
	 WTz4nh7nQ+COziPcLmQmZ5Z7kBw/1ZAH3BD8aWyeuTLGEJGnwo9/IV9uvrWuu/s+UPMYr
	 lPMffolEftVikHNt98UlaMXCw8WeIlv3g68ifms9BBMYl3/5s/TSohh9j0veoPUi8eclR
	 KG56/Livh+OSZPf/2mgrOdEAUbbuoLZfs+7JvW4BARTiJZaaEUP+mc+bfCs6iKIyHtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PSbk/bKSsNBb/08ieEvpecbtqnIOBvWfPrF82c3Qi+o=;
	b=1ZY6jplFfgQrtkkiOH0+kt0fmizJvZrvbT4LXbJZNs/MmJCsVtflBiNBrVA9aY7wMuBZ
	 +g+LWf9bhWqfvGlVb08twi7kNMBD/ol+sK6WIlm9vZACNw3elS8WYgIJ4w7esrEEasLzA
	 PH4Fpq1mNKMUJKCph01DEtXiJyIeqe1HuhQhx8VWka6m8f6SwEaH+qWQ3wV0QhYTGt2Fh
	 aT1unBGkb5FyoRgzZGayFMPdOOquZWu9wemtvS5CBDDuzgc1iRGDW9B5yMkVuOZoi5uiv
	 oHKiHT5LK3xAC1ZwoJpWExESAM1jrpjXUu4SBLyy11T0jP0L49O8XNrCmTd9TjznO8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="R1Mi/fiG";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6028606A31D
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6028606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R1Mi/fiG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so3533275e9.3
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 16:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796949416; x=1797554216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSbk/bKSsNBb/08ieEvpecbtqnIOBvWfPrF82c3Qi+o=;
        b=R1Mi/fiG3h0JM9JpxFaUApXwxHkj+r1nGsccXr0QbH7tp4jNJfIeb9B2Qku5tDHrsa
         xI/QSp7//g26TTImQlElZorXBLX08o5qJKsAg0bG6BRfzadRumH6ab+uCAjQ0uEZYsXp
         t/7BV+/nPCJKRyBNVSiZiAgT6c+8Kl/z5I/bhARxp7z5ySW0ApT0vU+Ij4Eo8HX8POyd
         zS5eGA5FhrLENPsMO/aWeidMgP2D7wt5mN8wR2cdB1s6T1eqXlWdT9rvadFsp9UX8ur0
         YL8ONzZjLwOLNzcWtNJyZ1Es7obKTJyAJSs1e/xw5Jt1T2wJcuyrSyJrb3VpOyARH15m
         q9lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949416; x=1797554216;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSbk/bKSsNBb/08ieEvpecbtqnIOBvWfPrF82c3Qi+o=;
        b=1DjKMKboa711XkUBPtAf2CIE/Rg2tQdD2XlCYXKI6xFHg+HvtmQC939wvF05mUlC32
         2PXBFyHoVlvbHU59ZndhqoREVCS9cjvelVbJskOoqZyFF9MHade2y03AvnDpFkbjPjnY
         k144Exb0XeKY9/+VYtoyeEYoBOszfKgoMSJ9PnDmISGRN4lKMblhLsNSJI6Gam5Y6Es9
         P76f853zTLjJ9TBjws6o43//SrE5fq7l0Y/oHyp9oMWjGjOHkdElhxMhvOV72fYVA+fN
         zxJpmcDSRs/fjygRyJKHiQTFIFs+gLlz7NhjKOkoAi58uWvj9Hz6g0vb/hT3l2xJL4cc
         rCLg==
X-Gm-Message-State: APuU4Z9e2yDCxrU18bzksO60fttodGd6ZU0qeLCpvqUedPpt9kpyZUwh
	yjsVYlodG1w4VcJ3cnG86l5trQxrfrDUBj37tIBAYbGmS8K52RXM49NHT+4VG5K1q5M=
X-Gm-Gg: AZFdTZfHAPV8GH2petrE3wPzNqIo8/mk0Do9OmUogST11Eo3u+zX3FKCXjQ9QDeulGq
	jR7ZL8zcW+s88PDwfTHoYW6gCSx9EeWZGQKDpuvlbHqfr+zK07Fj0wEAhG9wH6gjeNAUc0bS+Uu
	CpsiK+66JbXm4KtxM2bPQbHNvEr4AOX63Gfanp7tVurC7Fmvzy756xm0Mp/avBvyfSAnUqdgHIe
	pR7LXHF9VOmGKjTHhtZbt2A1En90+3sxUpkELE4/10Fk4TwwxWZOvIzoN/d/8VQW+Ua668curzB
	vcmp+FpURqJoW+SLLWXXJMJa6vCIgqhAIdmNVQlUJ+h6rW9g0V2XfCRV/9rXyYPo4BD5BsObSfv
	D0ZZP+QhE+OzMGDqCt9Lgp1DLr9dUNcJ+djX7nEmd+Ygv6yrIKkZCG2YW/3cUCewFEhggHHzF4c
	gsWtFgqZa4q4a0/3A3IaSC7uWFHof/8MNrOw77J8HAYFuPLPMVHat+c90AZ4VSCRG7P4OPRzh23
	R7MLcaunlLGkCGfzl+mW8T+D1B7383AZpmoEANp1CHi0W6+Gu2KWAmo3SEsho0af9XVYlo8XZIk
	6MtgYjIXihr6ViRbH8Syiniwb7hdplpTOVwbY+aj
X-Received: by 2002:a05:600c:3ba4:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc27a4ef4bmr17761225e9.32.1796949416022;
        Thu, 10 Dec 2026 16:36:56 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm1712011f8f.9.2026.12.10.16.36.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:36:55 -0800 (PST)
Message-ID: <9e14dab0-cb4e-45c4-a763-6a7652c8e62f@linaro.org>
Date: Fri, 11 Dec 2026 00:36:54 +0000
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
Subject: Re: [PATCH 4/4] media: iris: Drop duplicate defines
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
 linux-kernel@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-4-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-4-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> Several defines are defined twice with the same value, either within
> iris_vpu_buffer.h or again in iris_buffer.c, which already includes that
> header.
> 
> Remove the second definitions. No functional change.
> 
> Signed-off-by: Gourav Kumar<gourav.kumar@oss.qualcomm.com>

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
