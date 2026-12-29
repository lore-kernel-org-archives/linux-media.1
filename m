Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548892;
	b=rgrjZPBOfcgO9zrqXoBcMvMO6DntIo3mGryRCqAXM0V2O1YKxI20WlfY+RF6knDr0s2z
	 UcKnHuhHipmTRWpPaZz/Xlqjfeh6hFx+kdQFYqsaX65CU2vs9IPhJQHZPG8IkmbF2WLGo
	 hZvlGxiLbJTVsv62nhOIJqNmrYVRBfs3FJHnlXlviyJlxLTrw902sOSNXo/MoNcUDcyil
	 YzGIr0np8T+A+20dHIhdDzNOYRbwe+qnMBymzMSwhkDDr2GqCrxtIKq3rW8tOv8xTADE5
	 HL/DEMmZJe3nUYtuHbcnou3SsKWsVYUuM7EvWl0FYQDROPo8HIy+sS2mgCc8cPjY7bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548892;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=9571ADf6IRN8C8kKUKQPbYQ+hmBDYfgY3/yvsyhayJU=;
	b=PVCHcCQNebd6B4+HTwakjrKGGlbU9sHokWOkb2Akq40lmxYqagCjK5W+P9VcmjS57QJY
	 tIuWqhOguF22LAUvbXHYWg8OcQG5PV+pLa/XlobiDTIuNXF+gN3xjuSxuGbfmU9ykBRxn
	 BPyr41F8vF8YaHzmqMbWVDsR3uzEcN3RQogwB2ZNxT8nT+Zl2B43K2PQ3aZOts8XlHYDU
	 19IjM9HsukoPwT77ZXzFvco2vLncuXihltlTLxWUGdc+evA+ge6T37zdWP4aRL2QR2UVu
	 K1n6GmvVTiOEbk8eHMVpgMtriuN3T2lgP6iu+46kwyovnYfdjlx1yEKqmXi4oyHaaJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kORg2n5N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1597E606A699;
	Tue, 29 Dec 2026 12:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kORg2n5N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16C561F00AE8;
	Tue, 29 Dec 2026 12:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548891;
	bh=9571ADf6IRN8C8kKUKQPbYQ+hmBDYfgY3/yvsyhayJU=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=kORg2n5N3Tf3VQwhhWJhDmsAjOLGRAMKyw8aXktpnIahsHLhQgyuePMfuBRd+sAbE
	 SoL2OVMODSKQ3YJlnRkIUfPLJfmoMLHgd7TSw3FGOtmMRPSselNMOs3znyDoWwbuj5
	 5Oc23KPc+DU15T3WARNzxyqADtr+TCEu35FNCUvWThog062Lj7RA1Bx8H4HWZja4MB
	 P+MviWWdEMtXau1iOrrj38JC8dhE0H+twPEx5pkWFGMtN77AsK44gDgiaGKpVfl++p
	 S7bJkj5SCkrZt0/2aOk7cXMGVa/9pXbp+dCgdsH4W1cBUz8G38XvVARd85W+P1KPIF
	 r3bUGB7/D7Slw==
Date: Tue, 29 Dec 2026 06:54:50 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: linux-media@vger.kernel.org, mchehab@kernel.org, 
 devicetree@vger.kernel.org, krzk+dt@kernel.org, git@apitzsch.eu, 
 sakari.ailus@linux.intel.com, dan.scally@ideasonboard.com, 
 conor+dt@kernel.org, linux-kernel@vger.kernel.org
To: Mathesh Velayudan <123v.mathesh@gmail.com>
In-Reply-To: <20261229091725.345469-5-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229091725.345469-5-123v.mathesh@gmail.com>
Message-Id: <179854885326.1458633.7611639521334229509.robh@kernel.org>
Subject: Re: [PATCH 5/6] dt-bindings: media: Add OmniVision OV13358 sensor


On Tue, 29 Dec 2026 14:47:22 +0530, Mathesh Velayudan wrote:
> Add devicetree bindings for the OmniVision OV13358 13MP monochrome CMOS
> image sensor.
> 
> Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
> ---

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:
./Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml:119:4: [error] no new line character at the end of file (new-line-at-end-of-file)

dtschema/dtc warnings/errors:

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261229091725.345469-5-123v.mathesh@gmail.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

