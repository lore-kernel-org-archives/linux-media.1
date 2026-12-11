Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997796;
	b=E3qIVldaPXGQl1hNOKeWnwKF+dQ8R4ROwD/cmzlQiicE6ryEs/p80x9Vk1d1u5PTGd4T
	 Pp0ZQFYiU0YD8cLVnPf54m3xcfoj9iJyZ39TjWCjmZb5tu6NeShEER6RSeHEykmubNolO
	 WBm+/DlL396Y1avRVYQim92/1G89OfTVrZgrLenIKWN6CPvFhTvCjDwrciK1A9iGlkDlo
	 HWXt4Jt+MZFvM0QlvteOLJZ/dBmHF+/Klug+PQc3TaBG5Vk1jO6+8Adg5qiHUwPB0aGeA
	 GHEy3uYY7CsExbaZgBuS0Dw965MP81WuuYff71eppt7HVqDpQ1rPWTG7hbSMGBFlY+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997796;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=W3a9V2V9X8o9PamLCGRVNg58pk5MfSJh+GBtgZ19lHg=;
	b=2FJ4Kw78adE9ALH+MLqdReUw2200Y81UYvb/JHjMc2OlniwoHke7bNKu+9AV7WEt3CJG
	 5rLJYGqwe+hRGQYfaRZCUEiw4DFaBKH6R6kyD7NbuthfI6ptb0XAIMbXwe3dx51cm5yN8
	 rsv5ZClP9/SmfNWcSeffSY2KpdLVt3DPKNDfW57HSLN+oXll7ceIwHojWG3YHM/odQbqx
	 oW/qEWa9L+R/RZEJk9vn+f98zZ63D/OFAB+fB4LqClCxOJqSzxRLJhMTGyckidt1lbqqd
	 b9ss/JGiGulCzDK4BCH+IB8B+8e4kkJ4dFTJ9lvpGX6xrTzD7maujlFvfWRUpfENj1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=EYNi+OYY;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B6B606A31D
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 14:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=EYNi+OYY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=W3a9
	V2V9X8o9PamLCGRVNg58pk5MfSJh+GBtgZ19lHg=; b=EYNi+OYY4qGCwLOerNau
	Ul4ljd5E0rWN22RS2XlaMrOPe3pIOtvNdsxfxL9iEX3XviSMreVnwK1O511u4Fcq
	nYhuB5fscr+tksdBB75B6kFK51tVfRd2mOaAkADP4So2YjdAbPUEMof8q/A4mjYn
	9U5T3YOQS5nqxGjAk7YCtp4W6QdsoF2/E/Uee5/bo+9l4Lf9evlEI71vbO7horPR
	IAQsltnQfFqkNx5FL40mgUa3wryyLsmtSS0gy71tZV0aFJYue5/QcexAADneveYB
	PFiB53h1by1WT0aSh+OzuBBHR31iLIJ/K0iCT30hyvyqw9Z75xgf9w9FwjVcSrVU
	zQ==
Received: (qmail 1428653 invoked from network); 11 Dec 2026 15:03:12 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 11 Dec 2026 15:03:12 +0100
X-UD-Smtp-Session: l3s3148p1@K7MXJ1xixL0ujnvP
Date: Fri, 11 Dec 2026 15:03:12 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Suresh Vankadara <svankada@qti.qualcomm.com>,
	Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
	linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v7 1/3] dt-bindings: i2c: qcom,i2c-cci: Add Hawi
 compatible
Message-ID: <axwCoJDG7T8aLs_q@shikoro>
References: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
 <20261211-hawi-maili-camss-v7-1-708d817d7e59@oss.qualcomm.com>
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
In-Reply-To: <20261211-hawi-maili-camss-v7-1-708d817d7e59@oss.qualcomm.com>

On Fri, Dec 11, 2026 at 06:06:21PM +0530, Nihal Kumar Gupta wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Document the Camera Control Interface (CCI) compatible for the Qualcomm
> Hawi platform. Like other recent platforms it requires two clocks, so
> add it to the corresponding clocks constraint as well.
> 
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Applied to my for-andi branch, thanks!

