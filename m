Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785284;
	b=yxCZRAr7vjG6SfCxHKC6pO65lDE7dQmHn5b+qSMMFLrdHwsTzDMYzVT9jEyI0xriD5Pk
	 lDMU8Ib5LIGRW7HyX3Puinia9szA5FSEiYZ5O01rDIO9mcaghTvWQN6AKesjU7dBHBwBC
	 cad9nmsmjwi2F5SowLgI7Cv5yH7eBLVReG1npK59/A+4hs2+QPU7UliEjgjTiBtjzKY2b
	 PuMX1He2GnsEkcwBcD2eyK17PhzyNXKN5N2Z8HT9nj9jtTZQdYZcP0K4W532WLM5TYQA7
	 b5NMv3qPe7eqAjxmBBimu7eBbZqQRi89LpDc8Uu9sXmTm4sV7FH2pft59snovkFnWHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vH1nYS1b4RvIm+gJfoT4g69yyUy3jdMBrDy2fk84GQs=;
	b=Bm77so9PuKcwtqsMu9B6pS0o7dUXjpqFViBD6tDvt5tCjaPRy5ztQ7kAgHfniZX6Vdtz
	 FbNxbpSNYZUFAm1p1vz+j2WHnBs9XUomWWZAZ0UQTGp/OLp4vZxzJnskQxpzjBTd4b4Bc
	 oHba1cQgMiVvC6/fk/ZB4VuT4vCHfWp4CQc2yvguyROlJAzJ8Buj2q9zO74lvBfQkcyUH
	 hZvz3OD4U/w/Cn2Hx/xcGWJtwSG2P5XCKAPgN1YUniHUezRcezIfco9SzMWiV274EKsrG
	 OQqxcoyedVs0fYNhkilG12/YZL6xPoYmd6cHKj6kh4C4ISAZN2RigR+6fRVASxkrLGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OjOMENO7;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15877606A32F
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 16:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15877606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OjOMENO7
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so3186475e9.0
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 08:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797785282; x=1798390082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vH1nYS1b4RvIm+gJfoT4g69yyUy3jdMBrDy2fk84GQs=;
        b=OjOMENO7v4247y3Zz+KNFtH+j4EJqscck2UHOOFWLJ6UdUi/ewYiBwnsjVFdYwdqSU
         RIqoGMuuUKkJSYmWlADRlalwZok7weHZlvUYZwU+IBm4YjUGu3nNe0HSJk/Rv7zSUd4m
         VAEKFJ3hVTpUmaL3uz06uZBqL1lt4HF2GMxOjXaoc72FNpeR66E2cg3411thwr7Zi2Eq
         gxFmDK7ZOwSY4IHD3wtW2dXUGIsF9go26bWVGSUTFqv2evfqEkp/nD5lzUg4xwxacnqr
         GaQerOqY4yxbnjug889yn5+1niVxeSrAahUungMJ4xhptWbJPvZqVfllRQKgfMVN6DxB
         fJ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785282; x=1798390082;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vH1nYS1b4RvIm+gJfoT4g69yyUy3jdMBrDy2fk84GQs=;
        b=FgVRdc1yeoLoNhS9yECtrMOjgBYagVMaIuHKJOXojED+SIlSvCTS3JmNiKNXcB3Bu9
         2mOorChF8fDfmUpL6zD0f2GIk4Hytt5kGvmCUHjkm3cdY1G+ssjWTVOKZo8wHJsNUzAn
         JxF+1iEvyJhzIuaUzBE9Ish0BUr5DWMg6gy3lZowykZbcRAa4h2fCkR+HDHM5tAO1gbE
         8tLZ77SEO4HA3WNVienX7RvB55aZD2aXXeKHjbrznf9cwPR/HETu5Z1cXIWm5KJ4Fnq1
         MFfGJeimKl6M6uH79JnNK1aUqzCiUW+XAsAhoANy4C3vl8ZZQwvo/G948VllhkLbYlUk
         cLcA==
X-Forwarded-Encrypted: i=1; AL+hErHRQDCJV52OCUsdkhDAjmHcjGAUR5S+tV2uUfd8U4E6Icoe/SK2Z+OAjLlpedCS2n9TNgkfzYtoRaXENQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHt8lpYfhYBfS++6viQVe6D2c+RwcmGDNkUSiXwDLoR/QhC1KFI
	obGWUelzZXHdGOgnJCbbC6ObzClCUoDg5PN8hQBmnWLj847HmqFrvGRfbzz+r5aw21g=
X-Gm-Gg: AZFdTZc8HPNziwWj0Yhk176Xp4IU84GqF6kv5BsywDslZOeIwgr7rAMwsi1Dt/D5qHh
	kKvvyOJjwDZUmVjm1nbsb8NNAYFX/09l5uSv0BhB4BNO7VIbOOFUL7wNem6v+NPZoy/9rUGpgv2
	WoDdW7ysNkQ3m9+x6daMVz6rC6JkrvojX/IoYHNR2DoyzRMPoCCydniSwWSE/XVvge3KdomJZYw
	DWUmmPp9QvJ0Py89uvbzqt/SMMmFc5JY2EB3/h0qwBWgy6K/M9Hue9ubl4EGU8sFIcFx3R9fqWZ
	/+jQfNeBAAB9dnYUygN7b9srlUXceb92SxJDwqVF7cEpbqgJuXnuYB9jVCOOBNmkjU0VJid5/Fc
	apKtHJOxF/IuARGlyDGRrV0CXWdK3IEmdojMkEJ2zUcw6WWpFUsv/lNWVPGGtYfXDUfMr4IrhGi
	4ZjodCicNt7gCwQcoHEzhasbRmpTzj9E0rEH7jDhYYQGMaYhSR+Px2pmEYXZr2WBd3pLigVEiMm
	sFok5Ggx+vRvmy5VaM2Qgw/nbQ49yhCFhfhJo6dRALZMAHXvYTaslLjSSNXL1NARuJP7oSNumZK
	fZiQphfNwycwYlW0SzNRUGaEQ5VK5KoC6tHna7MHDxxUwNPvZQc8PAyVhA3V
X-Received: by 2002:a05:600c:6212:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdb2571d42mr74269835e9.29.1797785282085;
        Sun, 20 Dec 2026 08:48:02 -0800 (PST)
Received: from [192.168.0.167] ([64.43.38.41])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm140406605e9.15.2026.12.20.08.48.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:48:01 -0800 (PST)
Message-ID: <3dbe9e50-7d17-46d3-a915-282cb114c27d@linaro.org>
Date: Sun, 20 Dec 2026 16:48:00 +0000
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
Subject: Re: [PATCH] media: qcom: camss: depend on COMMON_CLK
To: Sasha Levin <sashal@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207002900.2387449-1-sashal@kernel.org>
 <20261219160157.4153481-1-sashal@kernel.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261219160157.4153481-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 19/12/2026 16:01, Sasha Levin wrote:
> Ping?
> 

I'll generate a supplementary PR to linux-media to pull in this fix 
which should then land after the main linux-media PR to Linus.

---
bod
