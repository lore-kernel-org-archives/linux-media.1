Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408780;
	b=l2hXDYxLZQgLYggS0sboTpAZlNw6chzGEXW4DzGIx4cln5Qtzo8ohprnNRo27FMfQjA5
	 bjqgMT/OABblDnV/sXd5ERdKKOVFhz+DQWuyCrrYKscdiEeJtXA4BtoDs1yXm+/U/A8u5
	 /o7Lq1FPAey/mqLOM1i4WeOvzDDRV9a86ysL1jlobzxX+Pezycd4xnMNXGVbswzszkyI8
	 piVi1DHJcXp8PKfse0Iub6HfQrWTRN9KZazhqEZs6KStkpQ8rsY3Z7C7mi+OCcU3yjQTT
	 G91o4DeYK3aQuxTr/ko4hrQPv9qDWbYzhi08ll7oi8Z5xfucmFbSivpoH2dFgwDiU2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eG7eBduCJpT+7h4iPB5EVNTJgzjEcYkc3qGwEyGWmB4=;
	b=x3bTsA6DeFVeLqQX1PhWGUanWGVN1CqRGEbLml+Q9qbetYJc5vZD9nUXftmtp8eHNE22
	 JPh6l3w3HyCarRgHcVHOLNPV1MrxAP6zBkXs2Pp5MiZg5sJHWS9+uY+AY46A/oULGkya5
	 Jl91V+FG34HHS9UGpfCgqvAHUU2YxiGL5wpO8rUGNmpAnCJymaVCaHGz9yfHj+Z5R21tI
	 XNMBPhfFpAevvcF30SCWcd/BTRgfDx80/xiprFbk4SrklkJ+U/RceGnzqIf7ofNWqOxEv
	 zclw6uEhJTtodtfdEa4mv7ruIky8uCsWavfoG2iFvACzDPAzQGaOG4cxfRqtFMAx+Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqhR3mZJ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2CD606A320
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 08:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2CD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqhR3mZJ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so1245830f8f.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 00:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797408778; x=1798013578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eG7eBduCJpT+7h4iPB5EVNTJgzjEcYkc3qGwEyGWmB4=;
        b=lqhR3mZJ7vBOx3Wn15PTRjGWz72dEE0bPeRMuYp3Euymxdlll+LN36giKSXW3uJR89
         i+EqYDsvf74X0uooCDcNcmlRcacB9EqoCmMpeLpda5KO5cI7kiPnXX1i7RR6isitzCJX
         tQvjS2Tc6vWQ6iGWShoGDxa03l8jpSstquAoibO8zL2e9hgtg2N4Ue+o6GwBU4mttPpG
         d65PbrIugnsNqWsXTC+woYmenvo0zcXZUzJLI2Sqgc8G7lXLyXre1gY2QKUQz4CgYrQg
         Whs5XvrYODjdo3dNicqCXQXq+2Ryyy0Ewmu9NtULA736ta2yHgDKEmKSI4yi6krvS2Fp
         kxbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408778; x=1798013578;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eG7eBduCJpT+7h4iPB5EVNTJgzjEcYkc3qGwEyGWmB4=;
        b=19SJ7vCrogRLes9vjwSFxxYBLKr6DKrmz2Xw9AukaOL1N+6TfuAQOEfmrNfM67JcC9
         RWGfww1Uih0T+sEZtg1DDuCypDYb01Nsvxah1DhUNKaiUtgEjx3tGOkqtzWdjZ0Dt3aO
         hGhd184TlhQC26wb+qhKHe/Fx2ytePyIMfP+beE6KN9Ty7mVA4qWo3vs/07Iegzj9/k/
         F/zkbfl5W5TG81kJe7XyKcQ5UfDMRwTuRoHTmbJmBR1kPilVjoG1PgwPXWRriNrYEMVJ
         Ng/jp8zrUp/zhA1IwAaKe05/GiCv0RX1UnFHYMWKD0aGKDKeW+D2PMLZlJ5DFrc/6uRV
         lRRg==
X-Forwarded-Encrypted: i=1; AL+hErHBD6cVuz3Ifpqn8+0hsF3gq2PVufd9zKKBWEed/TS+loFmjdLEiP/0kS3kDEPQq3e0PoOiiS9UtECThQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF11CPZ07oITqPzhrLO9JGMpu/lK5+jWZyfn4lW0MxCswBoEhTD
	+T9r54sZh5B1RZOMhfMv1GMLZBLfave2D5LdPP5XSn5S2x297AfDilVEr1vXapTbVkI=
X-Gm-Gg: AZFdTZe7CjdII0qs+13glF8OpAU76JrxxzDikYM8/niZtDooyox/4iUSeHs1ebVB5lC
	2MLmF21/g6ThbqgHqH8+ikl1WHx18ZaTIweRQXql7qX905PPRjIwxysgBjZctAIm36f9y9nuXsL
	N29YYY4N3K+kinjlh2OoCb/zzlNpZMX5oXFXiHga31iP5y2IywFJ0TLEYpIakvsCumd59OHRVdq
	3OHbiIZ0kTNGlfHSTFcBFks8gE8njaEC1jE9J6B1EP/izqm8jttA/ZQL7X4a7+rzjX2b4UTYq9f
	oHiDvXwVXD0X2fYQBWIjXWzEo5+gyL/75Cgyy0mA7wyUg6u2bMWmDAFK/tbabo93svcenbQuPyx
	eAYwSRyytfETvWgBnbHyoTlfCiK0to4KMqRXbGLRpfcAR3FrHh64zDOaIS4EVf4FS0xkiUMItxf
	Ts3YZTtr1tyBZis367WBoTKQ8P8XSjnqOulgWwDdXnQkbjJutQtY6Wl/605orpwtse284YyopX9
	gpfkZ52yYgXvkc51ROlIXp1dSJ2sInwbDbQDTihIa+FQCoe+6ZOP37oukm1fmbnIwxGVPJM8RM3
	xyT5LkJ/pNGt0m/yChxTc36DK+zKRXlmq+elC3LpEvSAt6/IRLMLbL/3PsFI9Q==
X-Received: by 2002:a05:6000:4304:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4ea7a886aebmr2568446f8f.1.1797408777841;
        Wed, 16 Dec 2026 00:12:57 -0800 (PST)
Received: from [192.168.0.167] ([109.76.4.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm3822939f8f.31.2026.12.16.00.12.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:12:57 -0800 (PST)
Message-ID: <1d0a96dd-39f5-46c5-b5fe-5d256af86945@linaro.org>
Date: Wed, 16 Dec 2026 08:12:56 +0000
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
Subject: Re: [PATCH v3 1/1] media: qcom: camss: csid: unwind the power-on path
 with one error label
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, loic.poulain@oss.qualcomm.com,
 vladimir.zapolskiy@linaro.org, vijay.tumati@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216042310.3583631-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261216042310.3583631-2-xiaqinghuan@mail.ustc.edu.cn>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261216042310.3583631-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 04:23, Qianhui Xu wrote:
> csid_set_power() repeats the same cleanup sequence in every error branch
> and gets it wrong in the first one: when pm_runtime_resume_and_get()
> fails, the parent device reference taken by parent_dev_ops->get() is
> never dropped, so a failing power-on leaks it and the matching VFE stays
> powered.
> 
> Replace the four open-coded unwind blocks with gotos to a shared label
> chain and route the pm_runtime failure through the parent put as well.
> No functional change on the success path.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
