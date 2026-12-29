Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548890;
	b=ea1LYFBPsWHXikSQ/nN/cXOJiPKFtDfXzdx270I2L8pfgHxUMANion1fMteeDtOgPTEa
	 C4tVx+ZueD/9nxauoIFe4wQS2wJVwktwZ3ti51oJQrGl2AV0xe5h8YhDlyUmzghJvnLG2
	 1X7bUQZuySPZpBsaea3Zrp5MCZj90IRQIUHOyWqzbGrMEVd9WTFWQs1mxPL68TG81jtok
	 7BiqoaHeWUNyQSIVbW+Gdz3ZtqKDwMH1b5QEv2WBk4jg+P69vvneejU7qPG0aRVZvgS/Z
	 MSOagF1LoRSfVLLTkdwXFeySmWnsx0VlKpUL48C+vYb0gbNYTlhXy7M1Ks6Cgwseh0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548890;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=VabNEadxytTy17ohqY87TcgzIBNYRR8TfVd7eNwJ9S4=;
	b=nvuLUvNqclBlNXxgBaWOpdR4oCReYZTupnDyshJetTVgGa3AaFeoZW9YitHEDhy1dAZ4
	 DsjVD8V9e4TK9jnZ6juT0peB0Qg4PLXT9YkynvfukAZ3kADtHo3tnoDO4wU0w7lq9rCTh
	 och5DFOhu17pcPMwl6g2nOaXC+KZIEaaeBPVm9mDKIpI0VV1QxVndBkyHanrYZ+qr4li+
	 HNugMJTfxUhmkjmRIXng/1WVfL0NaH1peo2zw6Lub1IFn/bYEwt9EiixSsAXbHdxLsaiU
	 XsG8PxNJq1eYn2HWUhRh5f/jKLbjhc1tqOjdduGQnIuYl1Kftogi25wShQeSj4YrnKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCxOjbHg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3008C606A684;
	Tue, 29 Dec 2026 12:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCxOjbHg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D12B1F000E4;
	Tue, 29 Dec 2026 12:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548889;
	bh=VabNEadxytTy17ohqY87TcgzIBNYRR8TfVd7eNwJ9S4=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=oCxOjbHgTxrLPSleBHEBXgW+9V1L2yg0o7npEdbq/bIzhsSlM/lyQR9Z2sCBuqIsT
	 WnowlBRNu2nZhe6zechN8ziMoY1Qs8zCggMAlTd2bn7z54bGU1jUIbjte6V2fTn1SL
	 2wX8r7rwAF5ENLy5p2gElbvzUZfFFFyzJFd68aAje54o55OUR6rP7bffTtylP/RkIV
	 kg4ZbewtjOr5o7rnOvs7uhjF2ecSIf4/j01baZ403eVaVjnyqwxVGsfVReAbjXylYE
	 dUDCD1cOJIeWotuuNsFGv97R9zo4G1PyqFG+1YrdcyDgAIL1jFWaR3XfSzzxSCvX+T
	 8EN+MJjE78Ppg==
Date: Tue, 29 Dec 2026 06:54:48 -0600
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
Cc: mchehab@kernel.org, dan.scally@ideasonboard.com, krzk+dt@kernel.org, 
 devicetree@vger.kernel.org, git@apitzsch.eu, linux-kernel@vger.kernel.org, 
 sakari.ailus@linux.intel.com, linux-media@vger.kernel.org, 
 conor+dt@kernel.org
To: Mathesh Velayudan <123v.mathesh@gmail.com>
In-Reply-To: <20261229091725.345469-3-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229091725.345469-3-123v.mathesh@gmail.com>
Message-Id: <179854885178.1458556.9929365502607196628.robh@kernel.org>
Subject: Re: [PATCH 3/6] dt-bindings: media: Add OmniVision OV13855 sensor


On Tue, 29 Dec 2026 14:47:20 +0530, Mathesh Velayudan wrote:
> Add devicetree bindings for the OmniVision OV13855 13MP CMOS image
> sensor.
> 
> Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
> ---

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:
./Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml:118:4: [error] no new line character at the end of file (new-line-at-end-of-file)

dtschema/dtc warnings/errors:
Error: Documentation/devicetree/bindings/media/i2c/ovti,ov13855.example.dts:21.9-18 syntax error
FATAL ERROR: Unable to parse input tree
make[2]: *** [scripts/Makefile.dtbs:138: Documentation/devicetree/bindings/media/i2c/ovti,ov13855.example.dtb] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/builds/robherring/linux-dt-review/Makefile:1714: dt_binding_check] Error 2
make: *** [Makefile:248: __sub-make] Error 2

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261229091725.345469-3-123v.mathesh@gmail.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

