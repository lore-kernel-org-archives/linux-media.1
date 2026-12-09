Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803596;
	b=XJ2KGtTLH5GY4oLsHQ92KnQpgs0r5YK7N6hmN/VdGesJZ22Q5BRRSaRMoOP5fs8ZWu9B
	 gHY5og0b4zc+hEsT6X0u2qfQ7BUlkl5G4V4u2tezBIALhtvKyquvoqb30qgGrzf0l2+a0
	 KlVTp/h0BsqODW/PZl4K4U1hG/scwGgmhWv1OqeXaoJ7Dg1mgWr6AEIeQPwyo9yum7dJD
	 G5SK1XJEKhde7ro6yQ8sPEqg1yHf6r1fDLI/jAVQhFJ9W2Hv9M3hqyW1qEp1MO6JfsABa
	 vbwnHF6liDPraN4xZzN5J1pzKF4wv6i2t5pBAPChp4+FmTKpqaMNfmPpFLXakcdMaDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803596;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OnDj4gVBhwwV1immKztMX67VdCW2lXoGNnCVxDc2eEY=;
	b=eyvKUrKhNwDC+z/X6yiKBQS3pz4YFtad7AuybFAp+T+DdOsxmOpQOclhJ+LiT3m+b3l4
	 agMq5GEs8JqBoCaxHEDUEsGH27zZt7CyQrObD3WvH5BQOxkoFjJeHz5H9WCP9XWpUJrdk
	 Oi+H4ONNgQSuH8ZWOow2f/YQutVeG1HFDnfyh1lytixILigYWPlSYUnoD77PylZ3fLHY0
	 2H5ahMqqRHa86/OQf7pnJYyfANZRvX694fRfjlVXjd4dlWukByUCtIPNZYfp4UMqBIfAX
	 T/sb+rmBM9/vdQRBkUIxe/5zANyi/ZICVChhzWGN08eXLRT57s34DRydaMsLI77nQVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OSQrqd/R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8416F606A334;
	Wed,  9 Dec 2026 08:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSQrqd/R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192331F00936;
	Wed,  9 Dec 2026 08:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803596;
	bh=OnDj4gVBhwwV1immKztMX67VdCW2lXoGNnCVxDc2eEY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OSQrqd/RxYthWuMPUzVMpESTzJ8vyMvz9frK9SaL0jIyWpfKXMWUzAikeu5Pe70Mt
	 sA1nGC7O9VbHeKAZHT17a2Fs8A+1BdnB1VEjBGJ+IjhkqcB20HdlwsAEIHnmyfxSYJ
	 FeJr9ZSNeYrkhMgxIYObJAUT/TY4fMp22XeuAAcM1gHbL8te8k/+r6b7dR0MdmtfGX
	 bEkk42fv6BfxrLty8PRpJX9ypGbXga29RIm5XzI6YPX1129+r2G9GCFIjjTic3tFq/
	 r5YSYfpKYTjXr3eCkVJ8RzZd5fJnCTCX1IaLs6AqYKZPIKHBJtCrW0pUObIObYbH3J
	 cdlvFMkYBBRBQ==
Date: Wed, 9 Dec 2026 09:06:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] media: iris: Add support for mahua platform
Message-ID: <20261209-silent-outrageous-termite-c5ea8e@quoll>
References: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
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
In-Reply-To: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>

On Tue, Dec 08, 2026 at 05:05:25PM -0800, Deepa Guthyappa Madivalara wrote:
> Mahua is a derivative of glymur video accelerator with single core.
> This series introduces qcom,mahua-iris video driver support.
> 
> This series depends on the Glymur Iris enablement series:
> https://lore.kernel.org/linux-media/20260917-glymur-v11-0-e0c8bc914742@oss.qualcomm.com/

Please post it when dependencies get merged. It's way too much in-flight
patches for entire Iris and camss.

Best regards,
Krzysztof

