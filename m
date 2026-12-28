Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469559;
	b=Qwn7/0BcBRVj32WskwuSDzl+Cz4cdhs4NfQ1ZMkpa79dM/r9KQC39rUx7oMLCh+0Co/2
	 J9uzonaQa3qv/itKsC/G/1Wd7koE1dw2wNjg2IzjmVVUPjn5yQ7Qocj75Qp28bPq7Yihb
	 T4Uh75CnywR+PE4q4KzaaA4iOYJT/8LKVGkgM9dKBCLxMhHLF3e27ZN0EcrSuIZFh41ML
	 TJK1O24tH+sdeJatYXD0WdUaGC7N99Uicjn1ywiP+W1rsElkCGiFKxczHWsmYpMXeKGbo
	 aMxWqknb7FTNK+4n/y4M1bv1kIdhItEKBESequcdIGk0Ag3BBa9LfyM9jg93sGla+6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469559;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=r8DLszRPFEpa8cYpqne6lOE+l0mWEZDaH6eg+SQhQo8=;
	b=29numIzamLxEM5HWPKugokTb5Idy+BSqJBt+QANHtwiuPtBTRd63TBOxnNbmA5RXB1n2
	 wCZwlUadnciPNzUh2uHe9iIQZFjhcBhMNM7cV4D6k6yqyfFIYcSXyLO7x2iW5q8za+tuH
	 WNc5ZuLJnwLTeWb3Qlt+1pxyz2Ccb5zUZ0NZsq1WNYzxb0sYaNIkPVTr3+VKIzTiutdPE
	 D7qVtniVddpAAMMMga98C1CmigxsQofbvdziE0gohNUpdrrWuJqYJtvG63Tcmy+NzUCYx
	 AgT/5bnrhjCVHlnsGJHS0vo0S5xWBy5fzyoFIVFnAbjWSWmIkbq+hepVyzqDXU+kwPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jF1qzOyR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BB8606A686;
	Mon, 28 Dec 2026 14:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jF1qzOyR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D97F1F000DD;
	Mon, 28 Dec 2026 14:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469558;
	bh=r8DLszRPFEpa8cYpqne6lOE+l0mWEZDaH6eg+SQhQo8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jF1qzOyRlCV87y7yefLvZnSDjQ+yzct8ed0ZSlDeevy13nr7RJkbBBLfvj/RBXoce
	 fIxnw46SuBeAgghmhY2YoVViX2c4iicHZy0ji4jwqQPWVtICLPsuPW8dbygj6Dj4wd
	 dIRa4iLBUlKqDpovkFy5li0OUT+GCbxJrW3m7nmw5VQFyNnb4H5za5qcykTJ93AcAr
	 G2MpKIZ4viLAeW1+ox+VmarTBypTrUqVtF7u5iz+tKEec81Mpv+YRa+Lr0nGvy3zBf
	 /7XGo2HZ1GdMUw5Zvbn2sI/4AT5zuRpSMn2fOoQSHmnKmAgRm9yjFjbcEo0FJZL4tE
	 Bj5Q7ozwEhOEA==
Date: Mon, 28 Dec 2026 08:52:37 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Del Regno <angelogioacchino.delregno@somainline.org>,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bryan O'Donoghue <bod@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-media@vger.kernel.org,
	Barnabas Czeman <barnabas.czeman@mainlining.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Todor Tomov <todor.too@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: dt-bindings: qcom,camss: Drop redundant minItems
Message-ID: <179846955699.4170679.5221063713915094671.robh@kernel.org>
References: <20261223114908.90488-2-krzysztof.kozlowski@oss.qualcomm.com>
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
In-Reply-To: <20261223114908.90488-2-krzysztof.kozlowski@oss.qualcomm.com>


On Wed, 23 Dec 2026 12:49:09 +0100, Krzysztof Kozlowski wrote:
> When minItems for a list is misisng, it is implied by maxItems for
> schemas which do not reference any other schema.  Drop redundant
> minItems with the same constraint as maxItems, to avoid copying old code
> into new bindings.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/media/qcom,msm8916-camss.yaml        | 3 ---
>  .../devicetree/bindings/media/qcom,msm8953-camss.yaml        | 3 ---
>  .../devicetree/bindings/media/qcom,msm8996-camss.yaml        | 3 ---
>  .../devicetree/bindings/media/qcom,sdm660-camss.yaml         | 3 ---
>  .../devicetree/bindings/media/qcom,sdm845-camss.yaml         | 3 ---
>  .../devicetree/bindings/media/qcom,sm8250-camss.yaml         | 5 -----
>  6 files changed, 20 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

