Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577022;
	b=4L7/KcDDvbvsHfnSyRAT9EKiHKeO7CJ4O5/e56PP+QgJjTOay3n5T7+fuyjAvK0vUS1+
	 ApamomReTBbWj9GGSLuYSFeaELnYNAQMEjGlpE9zlVUW/9Rih4o/1qsPa201UMNm0zKH+
	 ST+4B6QqCbYQqKdSHl4vYAt2haoOErplmhUNo8gAVb+VCuOuktYYDnikab0rZ9MRztvUL
	 FxIP7PlsLnWoSX91ww4I53N2AFTm4sG/mnpqAnElAJDGHsp6/4dDIe28osxAcJT2pbVxx
	 oFsZPBvjhl8SH0JAjgGy+taDxSC4jZCE0tCR0j/jxZHslIFk0nJYyzdSdq/0on+TPdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577022;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A+IAu8P/T/sv1bIvx2Pk6NU4dPl+CUDN1N8/qSGtUyo=;
	b=AcY/sptyllGkAdvfLxgJR/5t8Gy4dHsltb2t3WI98pUd1P3U3EUkH+bU5uxv314qcagq
	 EKlEmLzLCoGOgaY5ZI+W3/vgV885xWNFYT1RDy1+mrQHghw6oOOriCz6DyzvkPMvC4Kju
	 /RzlMQG3dTSCjzXrBNx/vXSkj3K4CxZT4mZDNvP2B/sBR4Hekm64pPwiwCwk/DRoLzA3/
	 6r1cD3XzLROVpt22ZcnLI0K0g7ykI8rK1rZLxnkWiVGW0kbrZF3LffvRl/4Zs9q+og0xT
	 /iN526Xl3ak998YUdXkPrKUOoHmC5+rnXYLDVP/+akXx+re+DO/VF97plK9tLu7oNpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoYrPQAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062C0606A32D;
	Fri, 18 Dec 2026 06:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoYrPQAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1A851F000D9;
	Fri, 18 Dec 2026 06:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577021;
	bh=A+IAu8P/T/sv1bIvx2Pk6NU4dPl+CUDN1N8/qSGtUyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WoYrPQAGM6TDGNHU8ssH0CaNyGtFHlYXlpVJPIqi05f9nxMeeOAR5vFECBh/YSwTy
	 6dJTLVXP0p8XA+bdEnM8IpzVR6/pfcIefjnbaLDI3IoH34/i50YxsPwHBXU8pf0V9v
	 OE3Xd6XUed2dd7jVtRaGGVR4Ic6GLVX0CoqQLqUxGZVh9I3Di8mwKCD4vnBnEux07j
	 78nHKl13S4JFnM18nGA/OMBjLnMOMvFD8GkP3OCVivLlk8GIVvMZxSBlmZHAYJRZVR
	 7z22cuvGhZKG6VIHLxf0eXP07kTCAs2PD+HlWcEAI/iKp44u4G+a0OW6Myl42/WcTc
	 qaiPsubExgs8Q==
Date: Fri, 18 Dec 2026 07:56:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Richard Leitner <richard.leitner@linux.dev>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Alexander Stein <alexander.stein@ew.tq-group.com>, Gyula Kelemen <gyula.kelemen@advasolutions.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: add Vision
 Components GmbH
Message-ID: <20261218-carrot-kudu-of-advertising-5ed2c5@quoll>
References: <20261217-vc-mipi-ctrl-v3-0-f3ae3b8cf5ff@linux.dev>
 <20261217-vc-mipi-ctrl-v3-1-f3ae3b8cf5ff@linux.dev>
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
In-Reply-To: <20261217-vc-mipi-ctrl-v3-1-f3ae3b8cf5ff@linux.dev>

On Thu, Dec 17, 2026 at 01:20:52PM +0100, Richard Leitner wrote:
> Add vendor prefix for Vision Components GmbH, a manufacturer of camera
> modules. The prefix will be used in the Vision Components MIPI Camera
> Controller driver.
> 
> Link: https://www.vision-components.com
> Acked-by: Alexander Stein <alexander.stein@ew.tq-group.com>
> Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

