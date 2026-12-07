Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617138;
	b=AzxRZxgvJgqe65rRvlQKESE+1H0AKQtgIGPXAEaiT5uZOkcHZ2iYSRAWkVIR21pSTQ+z
	 n8RHU4UxF4cZ96yMgUoJgmWq9OBzZjtswT8BEHTgDHzn0a0gkNbBVTBw+PdysgzisRKFr
	 WkiCE42hff/x9i3xV9xyZyZ8Jq0D28W0a8KsvlDbXydt/EhYfg2rlJM64QN1Wy40E1O1q
	 D9yxgzQyNPW7b4OXjXI7ESCCF+lKCao6E+7KyDqvlXIeR+8xwyzA8CdiZ8JDI303+QzeM
	 x/t1ypTaCHzP2Sdl2jz31Jt9bj+VfCzJt8mTOFRIh/jt1TG1qnxlv/e7wWuQSlQ2tRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617138;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=Dt26V77krblUasaW08MNNMlq4s1fhxE7Lpwn4skPpN8=;
	b=QukwgXqu+eVfgOrzwAANReWUkMp95jLW35TyEYmfdxNHEas5a/jH0OhoIM/U55VwZbFr
	 4ScgDeyhI2M49PxTZ3PL4L4tAYIg8oc75BcULrx38xYm6YDt7Wm7oyVO5zSBiqNSHp0ht
	 G86erwUoMUxKU0PR/quiaK8Fc2qMTKNiKmAJkdADHttrxJiF2qIkMr3x+yMwuHwcIrsLk
	 8bBIRdv9fJqOKat3mHZUNvd20Ct9lb6SvZS3Y5Kwl1cz/SHRIoqdE25Oeus/mR2K90xbn
	 bNpyTZoIaEMUHGZLtppDIG4kchszrlWZZn15UGgP0SVx8t8DJWDIHXxPHeevMQf9GAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcDqDZbs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56725606A31D;
	Mon,  7 Dec 2026 04:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcDqDZbs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 163F11F00936;
	Mon,  7 Dec 2026 04:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617137;
	bh=Dt26V77krblUasaW08MNNMlq4s1fhxE7Lpwn4skPpN8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=XcDqDZbsGz4AGeveBcY1KLGoDh8P0P2FLu5+ViE0qyyRPdr+govpguHKw43eCXOdF
	 MGfnvpgEphH2ht9xgcpMcGYwxYmI2UYd6/Flh2E+WRWsyzn8F1RiJTRnERy/KDL2E9
	 V1NwbEVb41toWX8B+SX82APC+THZcG31twBE5s5oQcojX9aOguB65LHlzEdnWCRERc
	 ULTgXl2LMaM9VHcv2SaZTbrfJbkMOmPRMNB3Esatg2l4ui4BjaLltvJOm/697f6PAJ
	 HsOserX0PHvGJLDGvlHuCjCXVjDAAuniF/iwj/qmd/0Q1JcRDvfgyqx6IKJkzKR/UH
	 Qi/CC/TTacprg==
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 3/4] media: dt-bindings: ovti,ov7251: allow
 clock-noncontinuous
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jacopo Mondi <jacopo@jmondi.org>, 
 Todor Tomov <todor.too@gmail.com>, Daniel Scally <djrscally@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261206-ov7251-strobe-ncont-v4-3-f4562c3cf5b5@gmail.com>
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
 <20261206-ov7251-strobe-ncont-v4-3-f4562c3cf5b5@gmail.com>
Date: Mon, 07 Dec 2026 05:18:53 +0100
Message-Id: <179661713395.531324.11436943405336457859.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-06 20:31 +0100, Robert Ijtsma wrote:
> The OV7251 supports gating its MIPI CSI-2 clock lane in LP-11 during
> blanking intervals, which is required by CSI-2 receivers such as
> Qualcomm CAMSS on SC8180X.
> 
> Allow the standard clock-noncontinuous property on the sensor's CSI-2
> endpoint.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
> index 922996da59b2..8aee4c9799ae 100644
> --- a/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
> +++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
> @@ -60,6 +60,8 @@ properties:
>            clock-lanes:
>              maximum: 1
>  
> +          clock-noncontinuous: true

It's already there through $ref, no?

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
