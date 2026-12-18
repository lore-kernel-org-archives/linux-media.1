Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575206;
	b=bw2VaqT/A15KFw2DFMEa5eJu7gtehClgbMT6ZyyXhO5j81GyJzV0jxTo17f6qIcqy/a5
	 kTIOPLyVebkrfTyhJQDN+fkJYBg8Ovqd6OFJwXs77SCbdWNH4r67ez/U0javxfAJ06NiX
	 zc7nEyIpuz8aKS79TcOCp+5m7eJ1VY0LYthn3x4PFkA3HdJLoP8K2ZQvKXAlBco2X57pg
	 8zo4ogfVxvN6D0qWV7LB4RgQdnt7ajji74Ha1+nI6++bA6Z1sOxYhrIpBH8YPPwgHUBTH
	 81Ef3K+18yGCSgXEWQd0GdZFFDNBagziBDoHgyssJlLmLJz/b3GKQMI0qLGVnXnKDOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575206;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tlX/8hgszaCv8qk/pBrisPwkS23fsH4vKzv7dZxzrqk=;
	b=NDzT3SbWM8ca7UssEbOhLPIvxwAf8febXbyu/HEvBGfbiq2h/mNtDqoc5hKrOWqlR1I7
	 79xpVy5ooNCAvGWE/Qn1UE1pI+4RJdEj4TM7tuYVgxiuLUSfNALbkPDI6geJ6a/fXpQOt
	 HoFQYTAWUkRRkWrNkilc4rVGgnAsPSaF8uWeTmI75z/pASgD2BeZbWCBElWTJ/L6JYQsx
	 7cEGMcCZyiqoUBNB+vBoq+0P7WLLfR0SRrg+zSm9y41u38r+VcgYR/dzo5uZ4+W0v86hF
	 pX6VvVFoKe0B6B05cwWfZACSdfrG3QT6y+dw2gTcANNRn7lzBn5PU0En5vkb/o1CTyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0Bh5KK7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF83606A31D;
	Fri, 18 Dec 2026 06:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0Bh5KK7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A63BC1F000D9;
	Fri, 18 Dec 2026 06:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575206;
	bh=tlX/8hgszaCv8qk/pBrisPwkS23fsH4vKzv7dZxzrqk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q0Bh5KK78iWg5tnboRXD8URkZzUszYgo1NkpxFgOfjPcsc1fJV6QXk7K3lXGPv+xi
	 E/su3bGogSblUMcH6MWoBSdt20zA8C7H7JnY2sI5e/1Peoy8PjkS93Zr5f3jAY076F
	 OthV8HKAKCCnYGOdwmI1P27cnKEyQfjU4a4j0LL+ybCuwdNqUc3mEoploacaRWbqqN
	 2W6BDZsYpdUlpT1molnxEy8h+07/zwY86xhg2Adtm76DB0196A52s4HARStnPChatY
	 9XGkQfv12MslXXXtHFHLTn59odhBILkEGeo7JSfWBxapTFRjAT+j+c8bSCyqXHJVlg
	 f3U4s76/E+WbQ==
Date: Fri, 18 Dec 2026 07:26:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
Cc: sakari.ailus@linux.intel.com, tarang.raval@siliconsignals.io, 
	krzk+dt@kernel.org, Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>, 
	Himanshu Bhavani <himanshu.bhavani@siliconsignals.io>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Hans Verkuil <hverkuil+cisco@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Hans de Goede <johannes.goede@oss.qualcomm.com>, Cosmin Tanislav <demonsingur@gmail.com>, 
	Kate Hsuan <hpa@redhat.com>, Hermes Wu <Hermes.wu@ite.com.tw>, 
	Walter Werner Schneider <contact@schnwalter.eu>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Jai Luthra <jai.luthra@ideasonboard.com>, Miguel Vadillo <miguel.vadillo@intel.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: media: i2c: Merge os05e10 into
 os05b10 bindings
Message-ID: <20261218-esoteric-adept-degu-ea277f@quoll>
References: <20261214105015.77205-1-bhavin.sharma@siliconsignals.io>
 <20261214105015.77205-2-bhavin.sharma@siliconsignals.io>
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
In-Reply-To: <20261214105015.77205-2-bhavin.sharma@siliconsignals.io>

On Mon, Dec 14, 2026 at 04:20:08PM +0530, Bhavin Sharma wrote:
> From: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
> 
> OS05E10 and OS05B10 share the same Device Tree binding
> requirements and property structure.

So maybe they are compatible?

> 
> Signed-off-by: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
> Signed-off-by: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
> ---
>  .../devicetree/bindings/media/i2c/ovti,os05b10.yaml | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 

A nit, subject: drop second/last, redundant "bindings". The
"dt-bindings" prefix is already stating that these are bindings.
See also:
https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/devicetree/bindings/submitting-patches.rst#L23

Best regards,
Krzysztof

