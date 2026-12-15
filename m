Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346247;
	b=N08mEQJPuggvhyhUfRC5k3WGuHj6+MYwul4W0DxhlE2zWLMWSMXQJcROHLOO3/Rd5g0y
	 KqLys2OvjhPMYu+8AIus0LX83LM62E9U9otZZWdiNCcQz+hpG73aAjjDIk8o//OfyJK1B
	 S3PYSnyEkaMdUoVSOyzSkAzg9BlsQOk99wq3LUPVEUrTC6ga+8FeUm1vGy3FX59qnlPoe
	 9FBJCdGmiU+OtwunmHdsah9KEncXIgZnzsTfFwaLtvpEl7vIBrrW7gtR4L1p+Hg97t8fX
	 jVcVwsXxAHlJmPS9h2ZIEmcdg0A/jCTnkSO7GuRgPWL9L+M35AvbTWe5VlBzhXiSaLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0v/8WdDJ3W9yJ7wV9G4Q9SXqFdKYrvEhx621R0T7J2s=;
	b=NvWBb2qbWinUcjsiWurRjz1Zv/DKAjsYBTqk+csUWgWJIWjfMX0KjECaWbEHIxGXLzuJ
	 Ih8awTfZz6IX0G0hXU41rMlAX8hNr1BuzXpPgIZ5wWWSAO7Pwh3l9/LZbaqTGj+YHqfYh
	 IgAHh7bq2wIjqaNW2ThsjLumXgE1KBTz080URuXczR73vxJhQLxuIDuVVFGObtKC/3t69
	 KXKdylHP0qv4Jtl9CRs2c7QiSG/K0CnFD4TwBQco3mjO+KCA7c6xLzplHY5TJaiVxjvul
	 QzDZ4tPiP8wcoUSZjoZ4wyR8w/c3sPoCTc600yohhu4aqT7q6brwk9QEDHrGkLqQQGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vj8VR+Dl;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0DB606A321
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0DB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vj8VR+Dl
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so8734675e9.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 06:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797346246; x=1797951046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0v/8WdDJ3W9yJ7wV9G4Q9SXqFdKYrvEhx621R0T7J2s=;
        b=vj8VR+DlHLXfed8LFR035jDOQaW76O0wxg3yrRmyLEf2Hbvpl4sRj/uuYYg98LNcbT
         iu8IhYPwjFGkvnCE1elQjc+UkGrhzJo2JGMXT3c3Ndp+khO5l3ufq3QCqfUkmpBMwvAS
         E6Oy1ljHmFZqos70vHoqODh1to1r9dImUrp/4iYlDb8EYkqvtIv66Y4tupjV1QmKTcNk
         ytg0GGsAoiIMOywoerAKtRp9jact4qOhzWt+EB275RJRD86FD0JKbn2gBMLTb7Sfof0B
         FUKP97qa6/P4OE7YDKPl8uiGW31hT2nLxZ1Z9B7r79MXkMqKDLJ2OWknjzAcMUJGXNVW
         CttQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346246; x=1797951046;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0v/8WdDJ3W9yJ7wV9G4Q9SXqFdKYrvEhx621R0T7J2s=;
        b=Pbh4EMInhjxgsMKDAK9K9xLZVy/I+bQTbeSJv2thcLfGn9rCeDrEty8DldwAELXoLk
         rCkb3u9nkJDjo0MUXh9OGTs4foyD69Qv0As+q8Ybm4tyf1Y45+8pDSsioYomnc57V30u
         OdVFxcoXvFJZJrBOqj1MOnNYMuOUSzhdFgWQdl3evKweCc16SU0ZEWAYhSsviXLJptCm
         nNZeObr8cfB57JBy+ZqmSK6WJ1MfuJFGtDoy0+RHL8UwyGZvYG9FzQlt/65LdqGgw+o4
         BDpO39aiM58Rs7CplalJKFuwDl8IjyDcT/xD76Ngu6W7haEe6vjEC636qyux+mQq6fVK
         On7g==
X-Gm-Message-State: AB4q+uEC+vXFGnvaLRdMdfv0ZHwyl5mP68dTNR2DBvuZi2/Ex52ds9BG
	FFbA3pIknx47rmHXhgEPWzGdaCaRkJBOuLwp2QjrLFtk0o7Och2dDZWaLJOXx2vdNZA=
X-Gm-Gg: AZFdTZe/Uqhge9HlCihLvrnhNrU6rDLKpZhkIEq1fIcPhDU9QIWa4idlvJqqcBgV6d+
	97PHlIONWzwRVMCwcRtaCe3Edz31U1d6nderWjcCD7XkiwgTnNFAxD5Vtr8znzrzDeXe3BLtehW
	+U6gr4U5Kh3qU8oU452w4jwLPinnjkx4+lFUFtJFyKobhww/LiutjsLEAToRAF2kqGc5nR4RO8G
	GRiWGjLO8Ew0MS9UnMYQwCtnuIF29bUUMezRQXACGiAsI5vs0SRMHM8mHIbsxS3RZjpddIF2MeO
	dTGidnlczOQOcG2iIqZYEIvd8gyRwQc2JbPhMCjzqmt+xJ179Bgd6FHc0adxkbW2Vo/fQuKUq6U
	R1iSRxXEy22vrhhIyzvrIH3YSvgLOyi2CeyDGoYsg9elGEGkjkWRpqbZ4NlIYeVY0Ru5QTKQakw
	jUm66nKPGTt4NRu8XflzjwlvX1Vl0fK88oiBcAyLBmKxAkGSaf3lUlMJsfTCCLEUZfY2/R0ehpL
	HihihECByMeMDu3bZoyBkq80DXKgrYjc5/H+NnnwMGsJMQF4JWZqpDYerBjriUsxbiuilmR/qC7
	deCccyYso9Em6Us3FnI3p3lhRoDRol6XpNmaq+zHVrfWITAlYBh1S2EU5616yyjuICY/Q1zis4t
	TUuiyYW+JY04=
X-Received: by 2002:a05:600c:83c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc368cadf5mr163445505e9.33.1797346245822;
        Tue, 15 Dec 2026 06:50:45 -0800 (PST)
Received: from [192.168.0.167] ([109.77.132.124])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm60265015e9.13.2026.12.15.06.50.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:50:45 -0800 (PST)
Message-ID: <741b68cb-2c25-41de-9b82-c7392f4dd350@linaro.org>
Date: Tue, 15 Dec 2026 14:50:44 +0000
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
Subject: Re: [PATCH 2/2] media: qcom: camss: Suspend PM clocks on runtime
 resume failure
To: gollusciolorenzo@gmail.com,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> camss_runtime_resume() enables the shared PM clocks with pm_clk_resume()
> before voting on interconnect bandwidth. When icc_set_bw() fails, it
> returns without calling pm_clk_suspend(), leaving those clocks enabled
> on a runtime-suspended device.
> 
> Call pm_clk_suspend() on the error path under CONFIG_PM_CLK.
> 
> Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integrate with runtime PM")

Not the correct Fixes:

---
bod
