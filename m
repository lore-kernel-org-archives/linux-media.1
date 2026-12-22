Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974546;
	b=COqkcvhSr6C7NmlmAzdnFTJnDnJWsO3h/waQSe+Q5ingtgLnoTMpe6H9Yt1u8W1+I2lz
	 lx+vbD7CEptwL3enHLP5iybV+6xO6XfzTmL6IYSdictyuZV/EFzoTu225fgOZAS2TFPTa
	 V5ostdXg/3tuOuwFJjybVYppvdYwbaNsBG7LZO0MgO6uSsB3imlhCQMwaZVSoBsx8/elb
	 aPqAXvO0wNDUdPRKlkQIxTDlgZ65qlioy1fzU7P238/hVtibGHcWYRQbGZkkxYDFEpZIj
	 uyphOdHyeBQhhDsNoliZ/graN8Hd1ryGD006vvMhRQJIYb15fedVYsd0/btcso4AibA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PPjhAJ65/7ksB9lX9lZRUMmITbdGbTkjQ+HuSfi2kv4=;
	b=BL7s6lhuJzs2DUUiGpMGm54pnhr3xE4uZXKSk1O6LghOjqLc+PPWjid5O7d/m9Wc11vZ
	 p94R47KtI67G7wKZhxvuqJH3cLKaAi5yH1agvLcMaj5Iw1QuVhUwMglzV1TKcCIh0aLFp
	 F47pu6tnBjz5dsRBh92F8o4GE4vmTyRiDwRsHYFeRXTtviGLkTJddrrlBWwlZZR5SG07v
	 lW1azJExaswX1Ei1uGeJ3Rh6L5BuHTJY0r+AGkj7ZNWhAlWHdXrIdqwZcu51iJ9sbmLmT
	 7aIX7pnJor5Q7e1nhqOmIMlRUO7mogyupbiAs5QoFx41fjcoW8OiNk00URTjV/g8QiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OU8D7qAs;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33996606A334
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 21:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33996606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OU8D7qAs
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd87fca09dso455145e9.0
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 13:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974544; x=1798579344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PPjhAJ65/7ksB9lX9lZRUMmITbdGbTkjQ+HuSfi2kv4=;
        b=OU8D7qAsbFLEJQNAUdr0fJL7ef+f/wWbG4+Rv8ivjXFnM0OIRSDv8DF3/7TwzfXZbQ
         bx7ZH7+N4a8h2ss/wuARKOlwtpqmezQ/e/mP/Sc64RDUvfktgoChTkXTORYHgq48ARck
         A0bMhblgwPMje/jSoIAR8R1aFXhnzi6e/fyelBt9AV6QsvB0yVLyaRcS8n6aYALPDcAZ
         txQVHbl6pFYp95S+PSHb/XTCGiK9Fxsf7W3VVkaABWSTtAiFa6s60zPKqFNNFIDhA3bY
         RbodTKclLsTa5rIwl8OeUinfBns6fSStzU2cPT0sMRFxY2tLtEGegPf8RTJ4emiynas1
         rEFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974544; x=1798579344;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PPjhAJ65/7ksB9lX9lZRUMmITbdGbTkjQ+HuSfi2kv4=;
        b=TG7HKkxPxqPFs3QhZ5k+/ANdwsWrCG4hpY5GKnJpkEI9V9TWQ1Ks9S90RFcT5ko11R
         O/HBUiCIArPpSMRBx7l2lORRFJODgSxw/OwYkkLnmdxJJP+M+3s6ooXuOMzzzIcyzH8c
         JAZQG7duo9vI6EcFx91rDBd1XqcEc6JiwHKkhzZpUVFZVp+2B16rn9k6CE44r0mdNQEq
         P6tJPtugRVS2LIWNKlyGCyIA+NocWxVZSbc9fcaX+YZGPJPyjvWAX80QYSyCdmKnhjhf
         zPRA4j7UxJA2q0FDooX6Z08ZQjogQEMgGua9H4W72fDIW+yWaY2NW9sRDBKjGtix6VIo
         oG9g==
X-Forwarded-Encrypted: i=1; AL+hErEez56ba0EynroSDCOoGjgwjKvcUKir8LKzkJCM9GaBJpN+nozZL+gB77Dybw8K0vP3eL/XtYRtyw9lNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzuo7xA9ll/si5UeacWB5cGvPeVHfTFowVdV0g61YuFgh0IAT2
	4cyKjKc5FHOyPSbuKEexld857zM6E1aoyfmgTWIq/jgQgYolHjexw2pr
X-Gm-Gg: AZFdTZcrbr7ftX7ktv02wAh5bhcK+UtYsk82dB5mZRcUWzq4T1YOlRBIY8s881uHLt7
	7NDbPEHmyXZKniSRG7BNTImceKzaEPmWW0vNDP529aCrBkGb7C0MzQrRFrjuiToyHXQNsKKwTbH
	F74pbV/HXuOM4liDXGBqgK9xHEPEDyw6D/Z/dqfWsUdy6khnqJXNVhsOh+tKKSneiXnldSu3l92
	llkRiAPd+igFyRp+9FEUn3zeVNBp8+o4RpSTa1/hl6e22i8p9QD3ihYtSsUDmKbfsP/ZSyEJlSJ
	smz39Ff0EdU25/CEXPdxt91nL9+23XiBXZnF7KU7n5NvQ0aDawhVsTjUdqHTHiEqi1Cz1kvWxmK
	VIMNbuujn4Hfb98b9KgdzItkVXkvNigiIE1ACXnqSxQEuacGxVbVwTMduN67718YknkCPl9bedS
	yrmeUrkW0uXMDNITCqkNp3pIcOxrRU3/xX6Ls92r+pDaRAdKNAuUNNF9doOc9BoOuc0fraRGq/i
	/RxGjFEiONfcNu77w2CkXdd0RlSgjmuAhr8r1pGAV9y9feqWFD+r4aXLPD2scfKILAQOJPd5zR5
	RDueP6cBU6jth1p182bgMfc86+3LFbJ9m/ENCOK7WszFZxKmXjT4elc+K0eVeuoMT4O8DbtdYYf
	JuylaCNql93yRY2caj0nLOPpK9xmz1ZFZaF+YgVq3IvmU8x3s7FKs5POs
X-Received: by 2002:a05:600c:4930:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdcf89498fmr43958545e9.2.1797974544459;
        Tue, 22 Dec 2026 13:22:24 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm405848685e9.8.2026.12.22.13.22.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:22:24 -0800 (PST)
Message-ID: <d0da09a2-6272-467f-b3a4-68abb242c19e@gmail.com>
Date: Tue, 22 Dec 2026 23:22:22 +0200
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
Subject: Re: [PATCH v3] dt-bindings: media: i2c: dongwoon,dw9768: add Giantec
 GT9764
To: Mingxuan Guo <gmx472@qq.com>, Sakari Ailus
 <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <tencent_D9A0A9BF766957BDB9C77A8EFA5941993908@qq.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <tencent_D9A0A9BF766957BDB9C77A8EFA5941993908@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

For what it is worth, this works on a second device. 
The Motorola Edge 50 Pro (SM7550) front camera has a GT9764. With

	compatible = "giantec,gt9764", "giantec,gt9769";

the existing dw9768 driver binds through the GT9769 entry and
moves the lens, with no driver change. This is on
v7.4-rc5 plus SM7550 support that I have not upstreamed yet.
