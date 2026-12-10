Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892966;
	b=F8IN9SJOntIIcRdyGfqZ+y1Jdum3emshFmCZP3brHJu2SVn9afOK22VCiEbBIPCGfTAa
	 C+zY8pqvXrc4p5jG7F/sVN7FHeIxxBRuxIbANpf6qZx7AYvLALR7CQQEs+tPjW54YTWbQ
	 jHaYn2bMVj8X3iS0c39f7GEiqWGQ5dPznFoCuF0dgtxQ4YFbq7BNaXChbS4deNnRjgM0D
	 ggLRkMrWi6n05wi8Fu+5LpxMOSJYeWwJUjxlLZ7MKxLfKA8iyQbSnmKUSgovyJ/jaCxXQ
	 EDGOp7rg0LIFuzvXPjoRQmy0W5Aa82QIMYM+nBdQzFN5pIjVM7/pcpAnfx+zAgxjiMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892966;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=efjrLOOUfkF+fqgfHgaQCpxlzVXiNWeza4ZUIuO7cqo=;
	b=gdQhdx0V+DVfWidrT9qxdvgzQ1+0cFYZVUhbelhjH+7GNCmlSWn3AlVX2/yLNNImiq1O
	 lthbNSdi2R9q6BjuCXlJgewCtQ61oTm1tXKrVteEB5Y+aoCbsa/yZUtcBaNu4UDKp/yn6
	 fc10ajADaeOcp7CpBVdqeXbFIMfWzBSmkgU/rF5TlgPIaCQ127W0EgWlLEb7ljAP4kTYo
	 syuQt+uUalmTzF1r6zhyvMcaIEvJdbJc9ueKhlpIzCAJATrGIFQk7KYlg7HzGdnOcsYTw
	 n1n2vbcyRp3uf2Fyh4udjyxHsjkUffLYxhi6rl3B8Bo2UJuHoRVlke0klkdlHaGsOGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBtZEQLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CF2606A31D;
	Thu, 10 Dec 2026 08:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBtZEQLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46661F0092B;
	Thu, 10 Dec 2026 08:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892966;
	bh=efjrLOOUfkF+fqgfHgaQCpxlzVXiNWeza4ZUIuO7cqo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cBtZEQLvX21WPtYzHnnP/dwvzv8m0fw+CzSHeo6BKxEiDqaJbGPIa5H9wyNSQPcsz
	 PrNiz/Tc5j2JNUM0wr+zw/9sc82Mo8B4fqxkkDdImtayBlJXhPREmsOqZTjL7ReOiS
	 zdl7lR84q3UxKoD/T/7YaDhv3XJoHeMzKTs2aVHJ4mWII/ZyMY7nlgA8CQedM1I/Q4
	 YWu8jgh6t4+gg5ZaUH9nNNSEQRCypb/XSMn6WvmDXB1J10FM1vycAAQ87VlrrodeYn
	 VFcEh9OXMyUhP1fmp+rUPsTJh4h76Df3i9XluzTWkIUWE7neNh40Lb1/k62zWaDFH+
	 BOE//FT5FNiOg==
Date: Thu, 10 Dec 2026 09:56:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Charvi Mehta <charvi.mehta@arm.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Rathinavel Sankaralingam <rath.sankaralingam@arm.com>, 
	Shobhit Pandey <shobhit.pandey@arm.com>
Subject: Re: [PATCH v2 02/27] media: mali-vpu: add Mali VPU platform driver
Message-ID: <20261210-nippy-indigo-bandicoot-3a7b30@quoll>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-3-charvi.mehta@arm.com>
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
In-Reply-To: <20261208175752.2626037-3-charvi.mehta@arm.com>

On Tue, Dec 08, 2026 at 05:57:15PM +0000, Charvi Mehta wrote:
> +static void mali_vpu_assert_reset(struct mali_vpu_dev *vpu_dev)
> +{
> +	if (!vpu_dev->rst_count)
> +		return;
> +
> +	reset_control_bulk_assert(vpu_dev->rst_count, vpu_dev->rst_list);
> +}
> +
> +static int mali_vpu_deassert_reset(struct mali_vpu_dev *vpu_dev)
> +{
> +	if (!vpu_dev->rst_count)
> +		return 0;

I don't get why this is needed. Above and entire wrapper. You requested
optional resets, right?

> +
> +	return reset_control_bulk_deassert(vpu_dev->rst_count, vpu_dev->rst_list);

Open above function and look what it is doing - what happens if
num_rstcs is 0?

> +}
> +
> +static int mali_vpu_get_resources(struct mali_vpu_dev *vpu_dev)
> +{
> +	int ret;
> +
> +	ret = mali_vpu_get_clocks(vpu_dev);
> +	if (ret)
> +		return ret;
> +
> +	return mali_vpu_get_resets(vpu_dev);
> +}
> +
> +static int mali_vpu_probe(struct platform_device *pdev)
> +{
> +	struct mali_vpu_dev *vpu_dev;
> +	u32 pid, rev, patch;
> +	int ret;
> +
> +	vpu_dev = devm_kzalloc(&pdev->dev, sizeof(*vpu_dev), GFP_KERNEL);
> +	if (!vpu_dev)
> +		return -ENOMEM;
> +	vpu_dev->dev = &pdev->dev;
> +
> +	vpu_dev->variant = of_device_get_match_data(&pdev->dev);

You do not have variants, how is this possible?

> +	if (!vpu_dev->variant)
> +		return -ENODEV;
> +
> +	vpu_dev->regs_base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(vpu_dev->regs_base))
> +		return PTR_ERR(vpu_dev->regs_base);
> +
> +	ret = platform_get_irq(pdev, 0);
> +	if (ret < 0)
> +		return ret;
> +	vpu_dev->irq = ret;
> +
> +	ret = mali_vpu_get_resources(vpu_dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = clk_bulk_prepare_enable(vpu_dev->clk_count, vpu_dev->clk_list);
> +	if (ret) {
> +		dev_err(vpu_dev->dev, "failed to enable core clock\n");
> +		return ret;

Ddon't upstream 5 year old code. The syntax since long time is return
dev_err_probe.

> +	}
> +
> +	ret = mali_vpu_deassert_reset(vpu_dev);
> +	if (ret) {
> +		dev_err(vpu_dev->dev, "failed to deassert reset\n");
> +		goto err_clk;
> +	}
> +
> +	mali_vpu_read_version(vpu_dev, &pid, &rev, &patch);
> +	dev_info(&pdev->dev, "Mali VPU device product ID: %#x, revision: %#x, patch: %#x\n",
> +		 pid, rev, patch);

Drivers should be silent on success. Above also does not look even as
useful debug, because this is basically static data - deducible from the
compatible, no?

> +
> +	if (pid != vpu_dev->variant->expected_hw_pid) {
> +		dev_err(vpu_dev->dev, "unexpected hardware product ID: %#x (expected %#x)\n",
> +			pid, vpu_dev->variant->expected_hw_pid);

Hm? How can you probe on unexpected hardware? How is it possible? Drop.

Best regards,
Krzysztof

