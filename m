Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108552;
	b=fas3NI45Cm33qZREV+Kn6am1Dz/N71FwCdjbGNE+NIDIsh8w5tu4J4HLKEcAvVengJ6z
	 0sum2lEPPoPmKnnqYYB++yLCqBLuWw7eLO5Bcue/NU06a6IS29elArd0doPfN6prYgxlg
	 33zdK/hU6ual0Hfmwe05Im3v2yRpx3CE0wAB4/LHhpx/zNRzup6qKt2Yflz/sh4sAO8nK
	 6sWEXQB1BbW3lwwS1DHglLwTJMgc89cgTP0bKUGbw4LLEAd1BpHXuX4MrMUcVQ0UxGYzU
	 /1qt6L9YSWvSMsM06t0iSDWGSlTCn8AABeKuTaezQCVIK3Y6/4QmXr1XQv5zJDg4KCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1tGx9pNx7HQWMIdoQEd7r43pqEiExwR2dN3D0NqiPVA=;
	b=2RxT/36XwFPXgRrtuW7aAlm1JlMNuxHcKPqBqjrPKHI80hc22dvtC9j0ne9dXYRBfLMP
	 D+oG2leSp9cyY1UVq7a7AOOhzpdv1Vn1svdXiva84zUXaX7mtF8a5F1PuebEtW0nY9DCW
	 kywg0pzeeF1N/IaAqHDrxhSbr2DCBsBQZJuYfaxgCZYpCN5laGuI+d8VtdGAAp1eJpIyS
	 Hhdg419megRO+KLtP1hB0sTHEY04vEdJAbNo/alXmDIIcLiAdCy4heNZOTmJPX4L8GARc
	 oslD/PW2V25Xv0B9Zfc+gbA++gHCd+ZIYXQK5UuUL9ubZ/No7E9RMmvyy9KTeGq8kDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KxlFH1bU;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113CF606A31F
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 10:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KxlFH1bU
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso25709985e9.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 02:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108550; x=1798713350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tGx9pNx7HQWMIdoQEd7r43pqEiExwR2dN3D0NqiPVA=;
        b=KxlFH1bUMtcz80LrHnBMq6RGpzIAHGDXUIAfLPxH+ZgdXA3kvIdO433Vx8Dv0SNW6t
         +S5HliabGgH9ENvcoh0MPCZiDthycOQ5p1e8xfo/S+YkQkD0QGCW9OXS0YB/Zb89eYWd
         wfN9BRzPaQ8z7amnB0eLH1d8t+UBRm1Yur1t67BMw5FdRujJBQVYZrVgSbB8Tu2tXUFN
         lJjhoubnXwGnq6HSasTWkfYnG8bjDm4WGvvZ3mYM+tVc8Pyhf9BkEnG/HfIVOUEI4IQ/
         zPZO5fVkxLFejhfinpaegZB79Os7AwpvGG7AU+doyw5OuaOsHS8+QiiwetPR5hSOzLh8
         q+Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108550; x=1798713350;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tGx9pNx7HQWMIdoQEd7r43pqEiExwR2dN3D0NqiPVA=;
        b=rEDz7GRCk32Jt1EyemBaIaxmcrgd6r+4hyrYAY3x+j1rPdANjMdFHoWpzB5kT650oC
         Pteqkw+BsW5ZLDf+yPBvbMFaWatneHnQf5I3TxxfJCKFayJrYgN1uaYfTCDmfTrQcNWi
         ih5kNIEGvyQ4dOntjoD262jajx5FQqOlh9UEoU6KdIoZkYR7WCl7GrrLAN829d9bHnvz
         a+QSCmEXWbRqPejnDC7u+ilpT/ShO4bQRjTOWiyIk01DhZ74N4/ar9db8mFdX5QupoKH
         Wd16SOMLWCKAB6Zu/scF4WjUBMawg2n5zWtIYClQj6YiMdkkuAqjL0KpDhxKF8kaQ306
         pXHA==
X-Forwarded-Encrypted: i=1; AL+hErG+6hLpirzCNIObgtAGjuWkc1oltqM79hE9wErX6uqNXImviM29D/lCk1k6Fyq5EAuwsS7zUkTlvdIUMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWl9zv2eViEShgPbSbTr/1V2xX47iadHicQY+Aj1I/iHfuzWh8
	ICzBVuhXPoLNnTdfWMURK9ITwlF0u2zioIQzePhuznrDFKTz0m8rr9W594sqiB010LIoExtBONn
	cQR/696M=
X-Gm-Gg: AZFdTZcn0MUre9XXPiQQEHZqWttccL5lIiUuomlPx2oUgZtKbww1uLy2bnfj0o5JG1j
	e221LLsrBPf91a6qbnwBnyiEmPVwbLxOidXbJkAVtijSiLG71PvjZlW3C4vLjYL7NtTosvhgG2c
	sRPhjU+K95+SLrNiB0HP1UnBeWCwfcMBcQ//RaZ4Kg5FHEW6DKi3l0Nxu+TWaAByNrtewMjY5O3
	ercT2Dgf/evVWocfxYwJeUse08wBuzTxs9PJMVLcLL/rcFCL4EnfUtmIQG4So0+bqpHuKkf3EPZ
	Ecvj25nsf6/Ev+muo8vFbrwTnK+e+VduBcBuVc5L6u7oqm+nB/AGyboOjTxyy5zAQ0TOiCw2RkP
	D0RutojE4MNbuG/4MCsGVNl/bU/B7KytErZSn5txI4ExhhPZzb0u+vOsoAka7ugvTb/Ea26pOjf
	M98iOva3BQnucp7lTBxSyVuxwyXh6M1DkR2tSPp5JhPrwEp2k9QBaNCqcYl+DT1cYPQBoOQNwG/
	0X6/cOXTo9NqA9YXa+OkjW772JXB38yzluN/94Kz65AXjx0/qZiVtEGZJk1S7xnO/8lhuW5ry1p
	jZ1xt+kg5a7le+EcupLT+IXYzdWgED+5Nj65stF5hhrpeo3nwz2nm7nViCIvN2Tj
X-Received: by 2002:a05:600c:e547:10b0:4bd:d033:5ba5 with SMTP id 5b1f17b1804b1-4bdd0335e38mr96738665e9.29.1798108550457;
        Thu, 24 Dec 2026 02:35:50 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm24528185e9.0.2026.12.24.02.35.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:35:50 -0800 (PST)
Message-ID: <6d89caea-6da8-47ee-b23e-57856d85d678@linaro.org>
Date: Thu, 24 Dec 2026 10:35:49 +0000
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
Subject: Re: [PATCH 3/4] media: qcom: camss: Add SM8350 CAMSS support
To: =?UTF-8?Q?Arthur_Woimb=C3=A9e?= <arthur.woimbee@gmail.com>,
 Vladimir Zapolskiy <vz@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261104234533.3044265-4-vz@kernel.org>
 <20261224084045.1345-1-arthur.woimbee@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224084045.1345-1-arthur.woimbee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 24/12/2026 08:40, Arthur Woimbée wrote:
> For the CSIPHY part, this is the SM8350 table I used with
> phy-qcom-mipi-csi2, taken from the downstream sequence.  I don't plan
> to post it, feel free to reuse it:
> https://github.com/awoimbee/haydn-pma/ 
> blob/9888d6c9d0e8d53d2d5e36be69d1157c5def9a52/kernel/patches/0014-csi2- 
> phy-sm8350.patch
> 
> Arthur

Why aren't you posting it ?

---
bod
