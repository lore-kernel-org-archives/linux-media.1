Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941569;
	b=ll0qHrQ2UVVsJ2rjHqyywFqDPBYBluNuyJBYZ5U4lM++nfQU4sSQEdJWWnJGh3dHZcEM
	 DafD8XM2meCeUWpT2RPuHt6zRBU/b/mG24zcN/IpCKUH4Sa1PiBdVunyUi/Vtk5QcOfBt
	 4K0eB3a4ajKBqNlZxfuYmbIzcBLSLzBHh3eMjR2gZijI7zgSb4Yv0Piyw2TK8qWLg4SKF
	 Ps9t9p7QkU8OJznNMazhMuC62Gu7dVNa3LqIl2s2hego3uTXIApwJuVOzvfFoYXISQh5f
	 hXmVpQ0M1H4YOhrZAKyMyZVFM3hXCTHtn135zlGJRDzrfwMEGViO20G8htRRIcNxUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p0KnHfj4itoccLfxdTyIVILaW1VKK+vUNK6eeyeM5wQ=;
	b=3PUCOR4xE4hjPOa5z0JYRvy5h8XqEYSScTH3FdN7krxl10xncBe3FiLOf9zL2J6hCmLF
	 q46lL3Rc3hEdJGN1P6pl8IPGX6yg38KmLLQ2tQ1rAzRj/tZEfGUijeCgT6gIscNLdAmwz
	 GXOWaRyOIDs7gDFiKYRMFO9vEPNFsQ8w4Sgr/JrX+qhvNev678+dX8rIhPocAEeMX4Gce
	 as/9E4g31btBfwstGL/Ge198MZnaQq7q51PV8CbGCe6W17R5of8cQ+QjQ1RQHoCN3c073
	 ypSabPtTb3YSzFJJ1QD11226asRF5IAijH2aaFKlGqtcEVo/0U5K3C8mi9eUDQqk2zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B8wN1Skp;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6215606A31D
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 22:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6215606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B8wN1Skp
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso215450f8f.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941567; x=1797546367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0KnHfj4itoccLfxdTyIVILaW1VKK+vUNK6eeyeM5wQ=;
        b=B8wN1SkpaC8TD5mRbc4/Pku1kxCiNQVZgUGDTdTaEeJpIupIqAPgWOhFU+6WD1iRUb
         64V8YTyAcSBm51aXwagl4RrDdypXHXnbn5M6UZoV+vwejsc9DXIuC6PlISo8KMtnJm+g
         o8BbPiX5S+VLf0UiHyUt4qcvLhpMV2ZAn+Fv0x9VWPdWRSC4yf1BaaQ8bbsAh/Lg0172
         fUqMsc5MfpgLsrQaL0aCu3pmlBymmOp33fTVcS6/8rytrIwXnZ9xj2Cpbq6/oJm/axGp
         MWc0qXNkS7qTjwmbch38nYwpSLfoBIBajTtZV8EZj3pCU0FTqP+eL9/Noz2bwGWKiTna
         jaKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941567; x=1797546367;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0KnHfj4itoccLfxdTyIVILaW1VKK+vUNK6eeyeM5wQ=;
        b=lLXswKtk2BxHLL1QplJzalWLlU4b6Mf6fJ7GjA89jTBUbKpXfK9cs2NTJyzJxaGtJe
         oTPcl3BZYfRX3/cvpIspEdJsZT63C9r1cDZ0PsM078c8OakzrrM471D7Sniz2gZybNJD
         sOe529uM9eUD8/5SgWPTniRZ+ouy2TQFiFdoNuxkvc9JexwEKMjXZlL+7gqbcn/qpNgz
         hZMqCvjOS8MLaS1T4QDplu34kMZ2mF1y38zL0JHTl4Nzi0ZtXHrZOEaBE5zlP1KX7YVM
         Wn1yuNXDw9RJYBY2MRrjdePpHQwcMz1hEQDK9Z06BuH2BEjXjiuNI28Y6n3gfQyac3If
         jrXQ==
X-Gm-Message-State: AB4q+uGJEn8/Y9Q995lZIk/44XA9IHewVMnld7pF1Q6JqfYiV3jOsBbH
	F/fVpwVdR/aDewOrUm2tjXJfVBxJF4vEyd/lVy6WKH9f3j26zYGon+lYhrdEz30qYUA=
X-Gm-Gg: AZFdTZcxfva89hcMlDQ76/RBUmI3eiZKm3X3469kGxwtahODpSdjwVX4V7ftBT/WOy1
	4gkUsynVVerKWJ709xVAGMWc4/Kq5493SE35NoXfJABKD11i4kMikDa0qDy9H7YX7DXe+SOzXdz
	cbpKFqqDyeOAafv5GV3GkpkiV7XYKEJZnwweHhd5DsaBXcUKAu2sn81y24YWaxbObPRlyBtOv94
	6k1Ggs6W38+VthHjkpNtKr7L0C8vd3jVDdRd5tOjTvQ6IuKn6fTGBoLhychhi9TmwVBRLNzql8S
	ArQo5Jd+AQr+pNpyLz+p+TOFZ7pMx9RAeiI5Acj6Q2NQuS+uIYOY0TS9x6jEeDormXePJOlaCE6
	JFmfAJf/nEBZkEVWcAaMtxdiTYbRELgKvqqpDMOpVLArZQfCfyn4N79FXTK6Xz4T9o3giz/1s1l
	HjQAjH5LqJtHOWmsd2RW0dbV2eNlIYka7qwLmyFn0JkIAObXd8s+hVJ/kBrKLs1ShOKS3SfZkT+
	0UYqYbYJYpKYc7TUzt9uoUZXUJ8cbKpUiykXO18b+ess8/NxgBFxv+1p+Al+Hm0JKio3X/P9nxm
	UAl9DpXHKWCN5XguYaSlcabd243nDMya0lv9f4xg
X-Received: by 2002:a05:6000:2c0c:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e33ed50aa8mr994564f8f.30.1796941566733;
        Thu, 10 Dec 2026 14:26:06 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b730asm1119660f8f.57.2026.12.10.14.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:26:06 -0800 (PST)
Message-ID: <c03b125c-c8e6-443c-9c1a-361bf420e939@linaro.org>
Date: Thu, 10 Dec 2026 22:26:05 +0000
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
Subject: Re: [PATCH v4 08/14] media: qcom: camss: Timestamp buffers at start
 of frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> Buffers are stamped from the write master done interrupt, once the frame
> has been written out to memory, while V4L2 defines vb2_buf.timestamp as
> the time the first data byte was captured. Use the SOF time the CSID
> already computes instead, handed to the VFE the same way as the SOF
> sequence number. Hardware without SOF tracking keeps using the buf done
> time.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
