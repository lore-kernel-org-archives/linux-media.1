Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116546;
	b=rCxERV9Jn4PIGSINhGzFsqnOAStQfSSVPuHkeLNLxIwOSPZpOesRjDaUzwKt0DXZY93V
	 5fuyISmrA3bdJmdrj1a+r5q6f7g1V4DXTs8XCMJWFToWMMJsyt3km6cZFARFlFRRm7MFr
	 nMzByVXukdtTVOizKvKuyvhjOoDdxFkUfZYbTb2CtgEj6yaRd6oU45rpursvOUXdeSX0+
	 9ofaqCJrZYslKO8/VtTLWTpcHUTBFxiEJkDIjd0HYlL/5wPeneHlPxZHBn1cnB7GJ5GeH
	 xkzcPT50juSIXlJ/ngvji+iSVoR89tEwwim+BbF56eDdI9KaBLVrMxF23cw7lgSZMYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
	b=tOLbQGwlft2Lx2onOMNahlnZA+n9AdAMuJ8ftfuWuLUpSxTbAeGWgBdoIuRWkZqK80+E
	 7+v2sO8biFONmTohPL/mOL0YU9QGCQKtWX9oDwjOCbOu33jVAdtdnWYSvvXekYRMSd2dw
	 8X5ozh3HOBok9qdETf8aQCZ0R+aA1QNwMzyexnfJpHpwkC6uSrRYkSgijdfhfO0ir9jjs
	 DAIA/DUUjaTnqugc0qXxkwkCVQrCKz8xQ4v+4AUtSYN5fmZjEztwpw+MFAhwFgybRUQVa
	 bhM8qy5UN7OvVBmvEqUjywto9EbujItFaC5/FNMWqXA2DDkiFhv2qIh1adcScFEQ01w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pZSmFYGQ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BF1606A325
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 23:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BF1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pZSmFYGQ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so1036535e9.0
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 15:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797116545; x=1797721345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
        b=pZSmFYGQrJoxJho6gmrYuA9S+hcAfOWZPwS3kFsQtt/dGoPSHp4OJx5G4fAJUBgKqM
         GfpwPidMYgXzISESMSsIh0FhL+NwAaULFA+CQL/JuCN1LYrW6aMGpdkVuuvMVDE48eYS
         na9zMjQ7j7xRjlXldZGola4RiW+i3mvFAOAA2rF0KfvuW2ocYXRXKrCYUS/08mHvwQsv
         t8Wim0K+LVAbdINMbfbhSOAA0vu2/The5VGBXzoytGgM0ik8lC9hF1DpMh3WVPYP+AvF
         +lpY9A4gm6W9H0aoiVPEcwTC5YLHxbazYkLTo+RUKA6ycLOv13cdr+Pa+DDFWgsHwI+C
         CdMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797116545; x=1797721345;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
        b=CF9ShQntXXM+iTxt9NOo6xS4SEWpv625eWYm35FaL9CYuST7MTyxqMXtrOfQ/kNJOQ
         7b58HNU5Iqg8vQ2wY/vTf2brZzRno7kbfDAVXY1E4wzjiiJUbUW3O+1Ru9cEUdOIqDnU
         6xkBjPHvi3N5B28CS8M28oTktHk+ZxdOfEPbmIBGUxwj0T8GLA4gFwbK2mBLsUszxQd3
         J80/6eMwWIhV7Q4wHhtHi9D2HW1pVP3hMkkaiZBv6+Eg+h9Kefri0/b4QVQxQ78BsnC7
         ZWsvve3VJSjt8eqY/8kkBUloJ1GhVNcGg4SnebQH9Y54KxbNj5pSeaLxdPmCncdX4C9F
         TWeg==
X-Gm-Message-State: APuU4Z8/Pt48fAXJHqcgFHmQnGag9swqzbN8wv0eHWEzAIaaL3hISx7f
	WZs5r1nNfnQLYBZ1HvAn1pWVGicIuzP6oOIpVR+aNWCaj39ZiXMICMQPMr2gu0/sZjE=
X-Gm-Gg: AZFdTZf2CsZif3QSdHdcimvwdpoQDR7abklAjSUsaKh7qG1KAhKOGP+zi+u8CBtvRRw
	MrXYzd7uZdnKqJBTRRlQ/AqcBYxkQxrWp4XVvVmYvgLTyWdYEni8BVf1yPkjN8P8gF9r0Wf29nK
	tvrexrnHYWY1H8VBUFtYwXhFFR+0uI+2LKNOCABOr9Mqvq4SvNiZTuNlYvBGKdR7AJ+DuUtgVLv
	D//QgTCjdaQKTwD74I6eSm0KnrPeQbGnZZPsCWw1tZoZWd+cWaCv/DAN0D1uhloVCziLmqLn5X4
	T/p1r7AxzKKQ9xbSAQpbSc5J1tYGrvROrSp2qYSprOBfpNtoUc1CW43wCtGVT+78VLzkofZXI7t
	1fUnl2x/ChTOOCPbRpE/xD12Z+9DlbLH+zbZLuvH5ndbXIyorvo5DynMgELt4Km/OlrAaCwgqkZ
	jsBVxo4hecTgzxs6r/3qXcKe7E/SNppOzSfgbX3y9zMicpxqLAQO4CmlZ5LBrFOz00d09b71vpr
	NC78AjYcwK2wKhPL2r3zB1wy5TMn0zr2YWBZNcImQ5MjGwkgzi/S+1XUcsv86D6LJupphEDcPQ/
	tn2jff5Y3+kBvmOTBqJMINe6slP64wqietea1uY5pQ==
X-Received: by 2002:a05:600c:5247:b0:4bc:e426:9550 with SMTP id 5b1f17b1804b1-4bce426981fmr4428985e9.26.1797116544535;
        Sat, 12 Dec 2026 15:02:24 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2615adsm262799f8f.47.2026.12.12.15.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 15:02:23 -0800 (PST)
Message-ID: <202f1240-87e7-4f6d-b594-172248c2eebf@linaro.org>
Date: Sat, 12 Dec 2026 23:02:19 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/2026 16:41, David Heidelberg wrote:
> I'm afraid this commit made a slideshow from imx519 and imx363 
> (downstream code, thou still, not shiny ccs driver yet 🙂 ).

What's the resolution you are running here ? Could you post your 
libcamera output ?

---
bod
