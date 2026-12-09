Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808556;
	b=LNXbAaSPEokkljWQRpw6CB1eow8qguoHbFWdkSiXsZwA10Bzeg8uLKajh8m72MbvBlGi
	 nfdE5qmiAn6CneDJslEdEO6vlgNrfwgy0i0I7esP9Hx/JTwQHA/E4SCSUAszFiPGkcLJt
	 NLppyKirh3e0S0d9gaMYAeCTUICoWuARJ9ys7pJB1M9/fF+vO/E2g6QfJPAwAi9G5HOhD
	 itUYcl+BohfYO8QWjo4ClP+KWuLuAIesfdOjBOQ+k0wVtOZ16DVkuq7UH+hnU6WI3p8hB
	 wPpo+hSUzLQF/VjzbGZOuryBGb2Tu9KuZhtH4uCvD3uXpg9MIFbzwevexVsMc9djGyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808556;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=D5N2jjYiwnttMvLSnTI04+uxykYRKXHsJEEhmuu3wvg=;
	b=CgTQ7EMz/2c7IdaoQjGja2ecyR20Ea420m7NrC4HnWAjrmOTtAcah8dT5jm4CdzCkssy
	 5q4XGz897u3ZNoHSpFOsvHMhRetJFATMLv2Z7rPr1e6GMPa3nvCrj6k5FP897wgryMr+B
	 VzQIEojbbuUocD/NfcXmW5h7b8/ycaVjruy2WlNQrXE+gc2HFH/rIBkk7IkCgu4st3ge9
	 lOmqp0sG2yOYHDV3wBtDKetShG3Ns0v1HnTmqFdutwyTqJsuPGyclmJXChumhh06SHoER
	 ci5pFqsLGaDVQgozHCEJGjR3sMXPaxxkNPwopoqaU5my2KYiZjIdlKRNf56f/C7au/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LABBG96P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C1B606A31D;
	Wed,  9 Dec 2026 09:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LABBG96P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0391F00A04;
	Wed,  9 Dec 2026 09:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808556;
	bh=D5N2jjYiwnttMvLSnTI04+uxykYRKXHsJEEhmuu3wvg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LABBG96PCO0kaXkbMAD48ygbzhtNm3Qj30KHPR51QC9pMcnR0X8lNCqfj8Q09A9XD
	 onjPMMvkZXiw/kGmTG1XumRHIF+jrL+lG2KQF5TVeZUyKz4mHuVxCy+aCU5feFMCYj
	 a4N8BP/gikYsIMLRZ7mniE4N7XQvS/Y/MYwqh3Vj4+5/5ACY/OuDosX2jdtov2EoyP
	 QEMKs9SV28CVxRyE5XYcNtlhEv+BW23+MWtg5HoQPOkS0BUOAp4J4hs4LNL4ZV3O4r
	 So+ExeE6uLmTKFmt1NCUqureQZmUsY+iRVC3SwnLDHNWR8lqDZmwZA+f71ny7x+5jU
	 y/qqjcQGuKy9Q==
Date: Wed, 9 Dec 2026 10:29:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
Cc: sakari.ailus@linux.intel.com, tarang.raval@siliconsignals.io, 
	Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, Hans de Goede <johannes.goede@oss.qualcomm.com>, 
	Cosmin Tanislav <demonsingur@gmail.com>, Xiaolei Wang <xiaolei.wang@windriver.com>, 
	Himanshu Bhavani <himanshu.bhavani@siliconsignals.io>, Kate Hsuan <hpa@redhat.com>, Hermes Wu <Hermes.wu@ite.com.tw>, 
	Walter Werner Schneider <contact@schnwalter.eu>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Matthias Fend <matthias.fend@emfend.at>, Hao Yao <hao.yao@intel.com>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: media: i2c: Add os05e10 sensor
Message-ID: <20261209-quick-agile-mackerel-af4cb4@quoll>
References: <20261204132832.130979-1-bhavin.sharma@siliconsignals.io>
 <20261204132832.130979-2-bhavin.sharma@siliconsignals.io>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204132832.130979-2-bhavin.sharma@siliconsignals.io>

On Fri, Dec 04, 2026 at 06:58:24PM +0530, Bhavin Sharma wrote:
> From: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
> 
> Add bindings for Omnivision OS05E10 sensor.
> 
> Signed-off-by: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
> Signed-off-by: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
> ---

You got some Sashiko comments.

Best regards,
Krzysztof

