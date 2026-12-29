Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532403;
	b=A51V1UShgdxaU3owqEvWo7r/ILFI++Nfu+sx+d6DYHeoKQhVD+q5lodILC5o1ZDT72lN
	 w8TXnaoc1Eduu94VIAE0vFBBjhnf65s7Gw6C1X+yKtZ7FLTY/vBROppMP7LMdSuOwyK0K
	 b+g5GyVDuvun0ZX1JjjhAu0Tfaihw6os4iwwXCjqRiBStbG3/wDOdV+YERGzrmI9qT0Cg
	 w5j5MlRnVxde0hJSvFn/qhe8h+w+UQEfb42du4r+d2z17S06Q7QHWXQR2QU39DbWgoGrG
	 LJcs0LR+n4cKRB9RAMIa6YZbP1UnVq9u7jk8Fryl3Cj/87QLXG9j9TgXQ1Up3fBbESQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532403;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lR9tfvOQy+2vcszazjCdMpI/Jjq8xS/lUzCnSKvKnBE=;
	b=Tcyg9E1CHHhVC5qd4WP7WrF1chsY6U6apA+yuJzxG5F4HeFYeUClIFCDHOec9aqFwbTX
	 KHjez5H/SoIRMv2GDSGfcoy55qfzcnd9b2C0mSH//cg4gY7CJo2dHSNB/Ci3J/t/DFuBY
	 PIiF9kUaJCMawO8Ex1MziTKj/jogRoxqmrdKBCXX8uglb2Jx76RBNccpvciYszF2z7X0t
	 1YSlcJ83M00T7dm6VFZSwvu5TwX7ElZkYjZ7FoT4sd7yXwNKBqCQspZqSsi5W0FiNhGR/
	 Oocz9ZbUV9f0FD23WJSNaCoOOrbySwyAUoOl0nH6HmdONB8J2dvHOvLhgSF2YjH/14Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xvm9/hxb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DB2606A330;
	Tue, 29 Dec 2026 08:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xvm9/hxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD55C1F000DA;
	Tue, 29 Dec 2026 08:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532402;
	bh=lR9tfvOQy+2vcszazjCdMpI/Jjq8xS/lUzCnSKvKnBE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xvm9/hxbCwJR9eDrM/1gz/0QORAXRY98NyQZeykLEIyT/dQKmNKgLaEZWcNkhb3EN
	 vDgRaFGVNuOySh1J4MHSNrcWuQ1fdZ41B83flDR6wEFSe9M2mKK8cecPtH4nvZksNt
	 bSKqfVu/nkXNL+JuY9z1/ppFQmVj3uYXHqZNvx48C2f5KvDu1mFaOcthnIPgnpAizd
	 qP4OYncOy87Ip8Eg1L2RYSn44zka1gM+uBWUpPi9quBNoDW7t/hvBoC4B6DIWrNkA3
	 Ddu7TBhiUAPa9mnAwUxYGz5Vxan01+WMTNi4qmX7ENb1JuF2wTtClHLP2jQSG/RVdk
	 lxSt+cwjTX6Gg==
Date: Tue, 29 Dec 2026 09:19:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
Cc: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>, 
	Conor Dooley <conor+dt@kernel.org>, Jai Luthra <jai.luthra@ideasonboard.com>, 
	linux-media@vger.kernel.org, Himanshu Bhavani <himanshu.bhavani@siliconsignals.io>, 
	Hao Yao <hao.yao@intel.com>, Kate Hsuan <hpa@redhat.com>, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Walter Werner Schneider <contact@schnwalter.eu>, 
	Hans de Goede <johannes.goede@oss.qualcomm.com>, tarang.raval@siliconsignals.io, Hermes Wu <Hermes.wu@ite.com.tw>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	devicetree@vger.kernel.org, sakari.ailus@linux.intel.com, 
	Cosmin Tanislav <demonsingur@gmail.com>, Xiaolei Wang <xiaolei.wang@windriver.com>, 
	Hans Verkuil <hverkuil+cisco@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	krzk+dt@kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: media: i2c: Merge os05e10 into
 os05b10
Message-ID: <20261229-reasonable-exceptional-muskrat-781c9d@quoll>
References: <20261228075155.26506-1-bhavin.sharma@siliconsignals.io>
 <20261228075155.26506-2-bhavin.sharma@siliconsignals.io>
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
In-Reply-To: <20261228075155.26506-2-bhavin.sharma@siliconsignals.io>


On Mon, 28 Dec 2026 13:21:46 +0530, Bhavin Sharma wrote:
> From: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
> 
> The OS05E10 and OS05B10 need the same DT properties, so describe both
> in the os05b10 schema instead of adding a new file.
> 
> The two sensors are not compatible with each other. They have different
> register maps, so each keeps its own compatible string and neither is
> listed as a fallback of the other.
> 
> Signed-off-by: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
> Signed-off-by: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
> ---
>  .../bindings/media/i2c/ovti,os05b10.yaml        | 17 ++++++++++++-----
>  1 file changed, 12 insertions(+), 5 deletions(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




