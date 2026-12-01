Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104443;
	b=YUHcOinv0eOF7o/Bes5V0fQ+ZBl8x/CGUlJDtu7/FrkMDVmW0XmCOPp2UuzGkDq1qYdH
	 zEZbT0ZhXoG4B5ONhtJU0Cybjlu6NCNikIXW0djY+4CF3EoR/v/Ttva8ilfUG6Qcs8X6i
	 IrTKiZ0iF6NGfPlk950cNK1YZGemcx8osykDHwNk/6KBQuSpFVTOJsrVKziPt0llQ+q7+
	 xmNXCXOZgOwj8NTxG0QB2bN1Fijob5L8yBMu3/AmhCbtXuPaxtwgsuEndlV0vTA+3S4vE
	 fcxRBvQaB8ukCjdBjyxe6R9i4zPjnrY2SJsflDNeyJnd2dtGIdYXGBnDEnEzBUPC4Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104443;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=biecWffCiJ0vv6ESlBoiAvnYUF6UY4eiR8g1PVl/QTo=;
	b=lM1CuTEdPIm14ntQRb+/Jfs3q8a13lD4mfULwP3pPUMX++5YwpLC4/l/oBkI8vP2k7Un
	 v0/616paSrWNbhOBHqQBXTVd/vvZsXbduQBxPNoYEDAdqppKU6jCNj1pzzQWDn+O+YDzs
	 WKXmDVybRK9vgfknsGc7D8N3JgfjHMekiW6kPiSDiLkYGUyzAkVuqnbUr/2P7BpgEaUc7
	 vQEdoPzVI2zQ23AfFGrxTk4M0oD1tEt2OF7P1wMjWiBGo5U4UKfBhZLdmlvSWmya53nrm
	 KO6c4vNktsmgJQFyqy+Frn0ASVIzFBbwabLgPJP4KL4cFY06uE5Cmbac+zr174f5LEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEu31dxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C6A606A31A;
	Tue,  1 Dec 2026 05:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEu31dxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 642501F000C1;
	Tue,  1 Dec 2026 05:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104443;
	bh=biecWffCiJ0vv6ESlBoiAvnYUF6UY4eiR8g1PVl/QTo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OEu31dxW55Pr2ZtnllzwiM8xZRaMZz3f05hrTp8W4DrDpg/Hjipo2GueILFv4vDTr
	 r4YZ2k85QUllURcrwDEZe1xV1TsDOcPP6F7Gm9riE0TWurK3+mv7YnmEgGH62hFrfo
	 7twddd6BMXAszCfn45l9pW8x48fn4HM3X4mWkP0IpkQfaf1mRBKWCOlWgpTkSMYslV
	 WMsIDtdjjTT1COuFwAFigtXI9jA1IiKM+kCnsGKsr1Ir9WsStVbEW10+VBlSa+zpO5
	 XbkkNPCR0fHqbSOaW3rBu30EvhsG/Z7rdMY/joJL8FamiwVz0Ccs7yLN/gAM98xlm5
	 E8hkGNvuKkiLQ==
Date: Tue, 1 Dec 2026 06:53:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Suresh Vankadara <svankada@qti.qualcomm.com>, Vikram Sharma <vikram.sharma@oss.qualcomm.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: media: qcom,glymur-camss: Use linear
 CSI ports
Message-ID: <20261201-academic-knowing-mackerel-fbec34@quoll>
References: <20261123-glymur_camss-v4-0-d7db74f59e22@oss.qualcomm.com>
 <20261123-glymur_camss-v4-1-d7db74f59e22@oss.qualcomm.com>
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
In-Reply-To: <20261123-glymur_camss-v4-1-d7db74f59e22@oss.qualcomm.com>

On Mon, Nov 23, 2026 at 05:05:59PM +0530, Nihal Kumar Gupta wrote:
> Glymur has three CSI2 PHY connections: CSIPHY0, CSIPHY1 and CSIPHY4.
> The binding documented CSIPHY4 as port@3 because the initial driver data
> reused the X1E80100 CSIPHY table, where entry 3 maps to hardware PHY id 4.
> 
> Fix the current v7.4-rc ABI to use linear graph ports 0-2 by replacing
> port@3 with port@2 for the third CSI2 PHY connection. The matching
> Glymur driver data maps port@2 to hardware PHY id 4.
> 
> Fixes: 1e0c8f82d710 ("dt-bindings: media: qcom,glymur-camss: Add Glymur CAMSS")
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

