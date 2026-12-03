Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316569;
	b=g1k7n6zhu5NJbQcTD4mEx4oeOIb2FrgV9hAL6XXOP8zWeBsbyAOzK+LIy0yNL0jiAtqZ
	 axmHUJ2oOJ95KO+60wyGUyeKPfdTHcylwxoXm6HjlZolslQM/tmHqxUcu7bKY35rmzcKn
	 PW9HUVit8UbVihAXdOw8DKH/2gJWZxp+TX+hWTPVLtFnFvmuypnqqrGN+0sZ2E3W+0yWX
	 +cd4E5PRhkTlLeDrbz2TR/eUKbK+Xb0DRh+8KTo194QoHr/eFPKMhWwpb5o6uk6F7DVq8
	 rQXgXDfbNNbJOvfzyDr6IsWEUdRYg7m3q5eUeg+5CVvQ97pfMXiFypC87wsGohwAFVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
	b=RvhvwwyN83RhgPUGsGgoUxNnTrIUsU5NSEjwu5t8O6GF6Z4oshOTMcjMwFeJ3vhZlgyz
	 30KnPpDMqiJxXwAsroxTLxAzLINbgCnfEfcVGxMU1CNzvIvlrsHBoy8p451D03+e6OOKG
	 QJCsxRp/wVwol6Cy4NYIvgWJS52u9URDM+xVctOE3c9LpxsMHgzuAK97TnQ9EGfrn7RJW
	 RSB2HKzb81gSVHsoiKOJ+d4HJYS9Jso3nApLIoSI5USxGj+UiLZPDQR20k1WCezLfdw5Y
	 vuqxsdVPikIEc0dbzUhqzrCbsK3s3ALayFkP+nKR9TvbJg5l8M1p4siSFq4vHV+PQBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ILWSQgv9;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291B1606A32D
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ILWSQgv9
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492f0a1b685so65323f8f.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796316567; x=1796921367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
        b=ILWSQgv9W9At1CfVyB8p4UsiSqCHWbxn77UUYQZttYr6UcggakgsTJQbCVZGVTRLNe
         Hbum4wJYcSC2WWjy8c8Iv8c0ye2puCNckpxlq4t2lLvX8n6eQ+bSSKr8VV0DIheV7AYm
         StbfTlgzdS6w3I2PSlNzmEB8c24NZLk3XLpT5AFkdsTL/Dx0PwSUNjvNtpc8UvLGdBSe
         JJpdg2C2QcfaGW8DWoC4V2GHHp7n3rFlMZhJcah4C+QIPtGEOQBGE2Ir9kV+inAanuXv
         1HHx/ayAwhRMQn0hPFowutXPVhOlUXw8KKJDQH7DHgUdPk4AtfmGHjcSdsQLiqFR/YLG
         3WRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316567; x=1796921367;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
        b=bikqShkObV9PBHpwtnN7v3B88tQVT4OS2EWdojPRHWMJ3oZrl7nFr49pIlLWZqYLyj
         lDBVl8RLwYmA5OfYruVXIHDQnoK0vTY5YrVeIf5mpuJF0MEHG5r02wnTp68jzMYLH+NN
         GoH3hesmt3ynuJzzmvpyHt3BndNbTQ/attQLuojMnSek0gjZSmkAf1/gFUWnjcyLkP/d
         +x+kQgx6fVDCsgEzRWOA4c/DrPF2XALRQmnOH8A6qz+mrYHN31/4X5Ug5YqN9UshG0OE
         LZQwtEasg++zoqXnoFTxx5L/OcT8zYVT3vDEaGZsQbp9O9J0UbwJtcEShEbg15e8YsWR
         h+NA==
X-Forwarded-Encrypted: i=1; AL+hErEFdcB7QIS4v3SQR7lgEd2WnJuIGrTrqVNZjymfzcFxNh/4a6Vh6pBeL8JQvhK/E75cJ7L0iX+niK34wQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/EtZ0/wxttvdH0iawWpCwznEHr8TEZxeMZ7TaWtDBupPScwQqy
	lnimdoD4pV+qIwmXBU+Um7iAUiXMSEtoJiKlZcUrHE3HUAp5ErPNeHZYxT0hCTRHYJI=
X-Gm-Gg: AZFdTZeZza2jGYuoWwn7SsDgbl1G087a0CImSeAEdq9kjhASI4Jcy0tB3nE5PlY0bMn
	4Cs1CDRSUOacD9kzPsQqEU8JrqV24hKKSQ+drztM+cYTiIll0BQB8/JNIkT9Du66WxUgrqzrcU8
	zPbr6B7gbDTYUJFLgy4IUUDOi/gD1MzDA7MdobLkaTe5eNihpkzkPoxNJu1M/g0lVfo67lgbTI8
	15eaAJ/zclEQn4lMRq/JEZz++JEqdMa3EOaVHVL9FDC2bG7ADZYrGGhv3Qc5Urkh+95uC33ZGOJ
	vrRJctTIKDCru1qEc81MffNR88AgRwLZmoBTLKCITCPn46ktfiJxPiPHGN/UEMtZuiI9jPJKYIr
	xdhLFJBkBEIezGQ2ppYMG9LEaTWikP5H4Kg6aqHx06TG/8YYXbTvFCHcnkiUq/Xkq4f0/+/XO/e
	aJ0lZGaEsP1tLriV84pVE5n8FJ4O1DQp4QAnmw6aOxavj6BCTTo1MMzoBurJbJ/XsJkANOTTF+h
	gCeVsW7db52rU6mcnfBgsQzrAqZxfz7+HhXj2QTQKiiiwbNoy3auIo04mGeDcHCrrg5q3DS2poH
	H9DNht2pxFeOihyJVOvKECcGhiyGftokn7B0K9wk
X-Received: by 2002:a5d:5f08:0:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4abf5b0a8fcmr77712220f8f.4.1796316567557;
        Thu, 03 Dec 2026 08:49:27 -0800 (PST)
Received: from [192.168.0.167] ([109.76.79.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm152956f8f.53.2026.12.03.08.49.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:49:26 -0800 (PST)
Message-ID: <05a5ab30-ea60-4bcc-a8db-0a2b2b380a96@linaro.org>
Date: Thu, 3 Dec 2026 16:49:25 +0000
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
Subject: Re: [PATCH v5 2/2] media: qcom: camss: Add Glymur-specific resources
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Jesse Casco <jesse.casco@gmail.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
 <20261203-glymur_camss-v5-2-960a6030ca6b@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-glymur_camss-v5-2-960a6030ca6b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:21, Nihal Kumar Gupta wrote:
> Glymur has three CSIPHY instances while X1E80100 has four. Reusing the
> X1E80100 CSIPHY resources also exposes CSIPHY2, which is not present on
> Glymur.
> 
> Add Glymur-specific CSIPHY resources for the three available PHYs while
> continuing to reuse the common X1E80100 CAMSS resources.
> 
> Fixes: 09d6c30d3fae ("media: qcom: camss: Add Glymur compatible")
> Tested-by: Jesse Casco <jesse.casco@gmail.com> # Asus Zenbook A16
> Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
