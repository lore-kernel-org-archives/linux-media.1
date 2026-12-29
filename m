Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533305;
	b=E4UpXtfKhXJ478ODyOUxmZi+hn4wA+kSGd+wX+jAkptgPTppMvjsZReNod0M9400XiYo
	 Bus1cbsA2ZHyI/SmcvvihRPqAd4pruoTps8/3+5VUJYjKxAzBYFvKhkc5V5O9FDEXxVsP
	 PL55yFYCU8hUOS5gZ27xvyOQePwo+xP9PPOhC8eUuG6G4XqabJE7WpRTMKokt4MM7BRo1
	 Ywhk4wioMVf+9oljKYYcmTZ23507I4LuJ7Qa4eu8oCvM+UepuaTkZQwWsrKkGHT0vAPMV
	 RaZ8LJezIWd/07tSp0ObB8UiPJlrkYNlXsIJhjUf+dm5wiUaO9CEFEZl8qswJ39+PkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533305;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iV/C8z6LhGlZVnCraAgZe9VDWiupUbEH8zSnnFn7eXw=;
	b=kKnwUCps49/140Qci+nIDwLXFfA1dWbWzvQVQ+mmB9y9cKfUaUiR+6tRMgnLGvUaWdSZ
	 TZFcQXfDCEKxkBi3Dg93Ug6WbgmunFHx0hxN3lbEJblCpxZHm8dLWEl2hrs7HvS6o9Pyu
	 wNBjs6lcJJKLn2ZJaNcYw+TqNsqhdPn5Wv4/VFjW+EMiuyz8VPcgc2SqEhUyHiesxee0O
	 PCr7MNecIKdpggAlAmLyNHH+ahkgxFHuq+G+YaP+xuHR36P0MqQkVEF7OEitHG8GQ9/Qg
	 9v/xZQzdKn+drAPEb+myYLRVMZxCNo3uyqvKwqTDDa2s+8GKagOlPMiJPXbZI/uBYuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKETljXw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7052606A31F;
	Tue, 29 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKETljXw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA671F000DA;
	Tue, 29 Dec 2026 08:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533305;
	bh=iV/C8z6LhGlZVnCraAgZe9VDWiupUbEH8zSnnFn7eXw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TKETljXwSAdcxL5blAeMvRHjTHK4DHQx87aLtNheD/kIH2cXKonNXgixBlmzJMA+L
	 KpR/nq7YED0gqdCegIXeiDW4wufjH81VqRtvci57Il8gx6I/TIxDuowoogZT02f5Vz
	 JbnsD/moQPcXrtrq2ZVmhdlXbikRMrawZnUAAL2nB+aVNjeQ6h8C4MgFAPZyTOSajA
	 UFj1IoNN5lU86cXYZ1zzYoTD/xOQpFkoc5lQfNo83Y6wPTwtlMmFqzLtskLr1FyRtk
	 5tGV8WSjAmmVzOvXmMNSJy/eSObTbj3MhgP11SJc1OsSIosiETJKDxy8oKAOKunYfn
	 7gwTGuWjM7Q3Q==
Date: Tue, 29 Dec 2026 09:35:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: linux-riscv@lists.infradead.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@gmail.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Alexandre Ghiti <alex@ghiti.fr>, Paul Walmsley <pjw@kernel.org>, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Albert Ou <aou@eecs.berkeley.edu>, Chen Wang <chen.wang@linux.dev>, Rob Herring <robh@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, sophgo@lists.linux.dev
Subject: Re: [PATCH 1/7] dt-bindings: mfd: syscon: Add Sophgo SG2000 VIP
 syscon
Message-ID: <20261229-lumpy-hoatzin-of-feminism-acbfa3@quoll>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-1-f5e7c5b5377e@mailbox.org>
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
In-Reply-To: <20261228-sg2000-camera-v1-1-f5e7c5b5377e@mailbox.org>


On Mon, 28 Dec 2026 09:24:56 +0800, Shuwei Wu wrote:
> Allow sophgo,sg2000-vip-sys as a syscon for the shared video subsystem
> control registers on SG2000, including the per-MAC CSI-2 resets.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




