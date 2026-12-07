Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654135;
	b=T5kzrEFK6dKORb2SBRrb967Tpm9xCrFvJTwdzfv23Gbej31SyI1EIsfRa52YWqgDZPl2
	 dw4PHg9OdkM4HjIPlgeQ419I3cLgQSjtgVUgQUDaD5CuNtZ6QAH9hc25dMXemN/BhKd6j
	 /NV2m+z8iUYQ2/V2D8j1Lbg83EubRxs+8TugsnWcfxfkvpVyJEypVKdKaH8vHO7M2cZtH
	 phRAFfOm0fKFH95BXBanWFq7mB00vyjpRphl7widW2wGN7Gv0apQ8POPJKwn3irp8q7/3
	 kz20pOjBxWOK6cFVkb03qyRHQF8MjLMNi7ZEMzrJVPUwJ7bMM2KvI7efwNh79YFi9Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654135;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k5ufDOKM221ii5LhMEkNX+MuSVaTwbHRmzkMeW1usWM=;
	b=s8r+9xicga+4xVVarZ4fcLTRXAixGQh8Ro4dvx3avW3fyNEEBUoVjDlvP+vLzdvpJPs0
	 JHX2lOsSYdipI9I4XwzdBUOwhNbiDbWTnwMNdpOfL2VFWo1LjbkMVBMms5bPO3/goSk5N
	 ggXj4kIJcafkByZP8Uai9fEch5uLNWjnUJvVS5/9PdO/fUKdbffSJvrGM+68jX8Rx4aea
	 Xt/0k73uSu/YBDDrnUQIm08T/caEI3L2hlInueXKFSao0U1Qy/7CzWDw6taTIKtE6Iq0i
	 gqoN7GQQCtz4nuLguDjIamN80YeEyatdJbMFsI/q8X5/NuhvEp1o6mV0osx49x4evPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mixtJdVt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED1C606A31D;
	Mon,  7 Dec 2026 14:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mixtJdVt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857DF1F00A11;
	Mon,  7 Dec 2026 14:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654134;
	bh=k5ufDOKM221ii5LhMEkNX+MuSVaTwbHRmzkMeW1usWM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mixtJdVtndAm6t0bTIpGKlvJ/Bl4CMtoB21FFqjuq1//ppPsSrjfpCBA+cyEx1nnw
	 IzkAxbbMBXZJ+jgknQ4l8mhWyTwwe+U2KTAb+WZIyGJwQ/c0ZfmOpIqc8/i6aLPEMp
	 7PFncF6FHzw66oIN1mnEzfQvLaEyOn3VYhiPS9gO9uGcftB250vbHgPRevboVxx7e7
	 R+bAOsiTN3fobpJt+QWnccrgfwJ294kGx43CZLKmZN3csOE7SJjkrCBa8t8ISWeiS5
	 Q0JkdDC0rSgNFWo2XTBlE3ALrH6fwLgCC4sL7N3ftzgggts31pVa3rpFDS2E13h57/
	 8dpvfIB8+0Urg==
Date: Mon, 7 Dec 2026 08:35:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Conor Dooley <conor+dt@kernel.org>, Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: Re: [PATCH 1/3] media: dt-bindings: mipi-ccs: Allow 90 and 270 deg
 rotation
Message-ID: <179665413194.4024329.11116905071245063135.robh@kernel.org>
References: <20261123-op6-upstream-cameras-v1-0-234fb3b7bb18@ixit.cz>
 <20261123-op6-upstream-cameras-v1-1-234fb3b7bb18@ixit.cz>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123-op6-upstream-cameras-v1-1-234fb3b7bb18@ixit.cz>


On Mon, 23 Nov 2026 02:21:46 +0100, David Heidelberg wrote:
> Driver works with it without any issue.
> Also allow orientation
> 
> Fixes: 72aa1c5f1d0f ("media: dt-bindings: mipi-ccs: Refer to video-interface-devices.yaml")
> Fixes: 72051783cd73 ("media: dt-bindings: nokia,smia: Amend SMIA bindings with MIPI CCS support")
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  Documentation/devicetree/bindings/media/i2c/mipi-ccs.yaml | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

