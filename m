Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937000;
	b=e3b7dvDr2Wnhun90zEPaPvm88GSMPqnbY2Xw0aEfJwjy1onRS0rsmHtVCxZLQVhCxqSp
	 EkBiObd6oKj0Lt1RC4aJkVNw1Sz1bwgEdMt/l20Y5co82j2lT4Fj3VDn19yYVa+O5Pazw
	 nK1u4vfZv7U40Boke3un9Ys+8pEqfy4/oq4pd9L+tuhvIPFYrs/qWNfM4B6tdB4yrFouN
	 8/YRwUQ0uSCi7HLBSYUuQEB2+ve+w8zXdfv0Hv88qGLT9NFIt1+ekJ5tjW9s8IruRqccQ
	 UJxuAOlVDUm7ol8291JkGiSm85I5XZk75Y+/UYQL3ggEZzW9WpDxMvOL0XTKl+kSOmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=afnMCrT2HuFE64I+BS44MmRPlqAinncdKRBzH/Be4ZM=;
	b=TB/Wzl+nvEkeCnOxbfqNgR3XNZC7oF7keBcja4E+gQeilx4LBi5NEHhOhuEEIKAxYmoq
	 72QdjkM/v0XB+RzfN+U7I0Hev8pOEnKboYk3Y6ZkmggMjHoBRlP2runmKsQttm0aQXL3x
	 uhpzjhoKFLTa1+RpJxNrNYMOGXunAqHhtCHkwIVzbvqAolRJugtrT0mKqDFMFDMHkKJ8C
	 IYVgs1p2RNoiO+r44a9+nXk1qdmHFiRrqE10dgnqvQ11XYbWx74Ch01ocrigxHDh8VoJp
	 k6zivvwKFm4du1OmHfKo+lLR0sxMyJ97mVx8jGcyf6rjXgBE5PQ0y8F8satRHRYTTpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CD47AT8v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C87606A334;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CD47AT8v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11B11F000DC;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=afnMCrT2HuFE64I+BS44MmRPlqAinncdKRBzH/Be4ZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CD47AT8v0Aw1W05PeeAOuaAKwfky8MumAc2pmQ7ueSJV51y2DjFVPqzR86N3zMVm8
	 dNzAxKHue0wh8dS3k4jRPgo1oynpzIeej413oKVS3fA1LmYX5PD6gvxCg1pN/ZDxNm
	 D+TK6Hb6yfT+bVsePUu8r3bt2HZA+Qxk93hztcyqDeS6mbVKLNXVOOSqi+s3nOKapl
	 SeQ2+iJx4Cay03amYel/q8xrIzFkwIGQTCFnV1+LiXkYpEM5CNcPrVxO5gmF7JiqAu
	 2HSUJUiXTbdXGGQ9/j4QiPWe/yqS+lcXKh3xiOlp+v2Aqma/W3dR3cyFRo0e7tjwor
	 QDO/Vroc/FrQw==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
Cc: bod@kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org, 
	andersson@kernel.org, conor+dt@kernel.org, linux-arm-msm@vger.kernel.org, 
	abelvesa@kernel.org, robh@kernel.org, mchehab@kernel.org, linux-media@vger.kernel.org, 
	dmitry.baryshkov@oss.qualcomm.com, linux-kernel@vger.kernel.org, vikash.garodia@oss.qualcomm.com, 
	konradybcio@kernel.org
Subject: Re: [PATCH 36/36] arm64: defconfig: Enable Qualcomm AV1E video
 encoder
Message-ID: <20261222-colossal-gibbon-of-patience-a5e949@quoll>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-37-dipayaan.roy@oss.qualcomm.com>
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
In-Reply-To: <20261217184700.2460913-37-dipayaan.roy@oss.qualcomm.com>


On Fri, 18 Dec 2026 00:16:24 +0530, Dipayaan Roy wrote:
> Enable the driver for the AV1E hardware AV1 encoder found on Qualcomm
> Glymur SoCs, used on the Glymur CRD. The AV1E clock controller it needs
> is already enabled by default on ARCH_QCOM.
> 
> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
> ---
>  arch/arm64/configs/defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




