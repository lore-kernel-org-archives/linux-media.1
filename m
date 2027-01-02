Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889518;
	b=i0H2lnbUO4X2JzNhUOt+iKh2W19Y8hZZ/hahUlvvhBkoZUUwcRVq5yLA2L7EQIga87oO
	 mX8a3Bqg3jLmp7pacRxfeGQNt9c+3o/SW55KsWRUOYzRhqFhj2bc86rJu773o+oTrcaGx
	 cBzPpiZHSlGjHXZScfaZsNnxJpolUcDjJmztVQKGH4D10fi/43YMkQjNkhrF0TfF81Lhy
	 8isezwhm/MXgzTX65ukaRD3EVLLWKr/t7fbFPOVM589Hj1lz+hJEXfJyQ1einLeQCpZp7
	 dvzKV8nWro0QQk/DLvitXksvJUenSldiscvk8CwBCaXYJEZvSswg1ZyjzkY1CR0vhZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889518;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GixmUTzOVTAIUpMXpvPMHTqW283haSQqRwQLFwTnW3E=;
	b=ky88zVo1OAq7GETSczXDsOpFiuq1dhCLTECqRvH3PRpjjf1eQXiYsMB2ZM2Du4TqjQoM
	 PNYPePtXeQQALsuUFi4OS/pk2fM+KgQULfsOFvtQ9B5UVxFSDWiZrQ3mvIjat6a2vkcHp
	 R3wFAY8Y7gSSFrzgS6kz7tqvo9AQs+zG/Xmax22E4bKwcLpk2M69MGHq1PU2oStl1Rduk
	 rrn+3ZbTqC5OcFBLi5XjBxXl4e82Mi/SOd+QcWhQIW0qwLl4V14lbov2Hd/eNvCka3lRx
	 A2wEkjoIlmo2FoeyRGl4VFzWjxgzHsSvaVn7pX0Fa/y2FbyHqUZ0RQWnDnBl8gzwt2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ha48Schg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0959606A31F;
	Sat,  2 Jan 2027 11:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ha48Schg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10AF61F000D3;
	Sat,  2 Jan 2027 11:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798889518;
	bh=GixmUTzOVTAIUpMXpvPMHTqW283haSQqRwQLFwTnW3E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ha48Schgw0R4vClC6AHsuBUeSOSXCs54WWyTKam+3pp4g5JkzIDR3qj9NPgJw0hwL
	 jltxbunH8YIwq/MCzKxVCD26DMR2yN45KRCco2/7wnofr90MFaUv/ZfFR3K5/NU65U
	 ndLMyA3/lZKDzTLJz5l1DJtId53h8MnegFeyHU6M3UQX1ByGlScsQ7JscI6B90aYuc
	 HwvwKIZ53fer0gT5+gkApQgIAYKoPt7nx0u7PpBjjsUxB8w3JjMaA5P/Zw6Y92ytRa
	 fFKPFIzISW5b9/6+ynMMLBBDqt4mYZhjamvMu7pNFY0c4Fs51Ex6nARGte1eYzReH+
	 Y3uTaDM5611+g==
Message-ID: <4b91e622-ca50-44ca-8fee-07cabddd180c@kernel.org>
Date: Sat, 2 Jan 2027 12:31:51 +0100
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
Subject: Re: [PATCH v8 2/5] media: platform: mediatek: Add MT8188 AIE face
 detection driver
To: Justin Yeh <justin.yeh@mediatek.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Project_Global_Chrome_Upstream_Group@mediatek.com,
 linux-media@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261216103924.1202381-1-justin.yeh@mediatek.com>
 <20261216103924.1202381-3-justin.yeh@mediatek.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261216103924.1202381-3-justin.yeh@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2026 11:39, Justin Yeh wrote:
> Add the MediaTek AI Engine (AIE) V4L2 memory-to-memory driver for the
> MT8188 SoC, initially supporting face detection.
> 
> The AIE hardware accelerator provides face detection, facial landmark
> detection and face attribute analysis. Start with face detection so that
> the driver can be reviewed one operation mode at a time; the remaining
> modes are added by follow-up patches.
> 
> The driver is a memory-to-memory device that consumes a raw image on the
> output queue and produces a V4L2_META_FMT_MTFD_RESULT metadata buffer on
> the capture queue. Because it is a mem2mem driver that uses the request
> API, the per-frame parameters are carried by request controls
> (V4L2_CID_MTK_AIE_INIT and V4L2_CID_MTK_AIE_PARAM) rather than by the
> buffer.
> 
> Face detection is pyramid based: the image is rescaled into up to three
> levels so that faces of different sizes can be found. The result reports
> the detected faces per level.
> 
> The hardware is configured through three tables in memory: YUV2RGB, RS
> and FD. Each is described by a structure, so a field is set by name
> rather than by masking it into a 32-bit word.
> 
> Userspace input is validated before it reaches the hardware: the frame
> size is limited to what the 11-bit hardware fields can hold, the crop and
> the pyramid level are checked against the allocated buffers, and a stream
> that fails to start returns its buffers instead of leaving the queue
> dangling.
> 
> The interrupt is requested after the register window, clocks and the
> completion workqueue exist, so an early interrupt cannot dereference a
> half-initialised device. Teardown drains the workqueue and unregisters
> the media device before releasing the resources.
> 
> Signed-off-by: Justin Yeh <justin.yeh@mediatek.com>
> 
> ---
>  MAINTAINERS                                   |   42 +-
>  arch/arm64/boot/dts/mediatek/mt8188.dtsi      |   13 +

DTS cannot be mixed with drivers.

Best regards,
Krzysztof
