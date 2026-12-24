Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116890;
	b=iJXrm68IrkqlAONRGRPyb3ki1DdLWMlmmaNk9dVCrJVWF53y/mXBlQO1AV/KKDEUNtth
	 qHHgZih0WZ/3NlP6xKELMJPuwuZd0nawwOcFR9RzDv8JL0E8qC1a9MzAU3bQ5lPYrF+tg
	 zGmDdhrfru4rS2m61IyWU8Dl6ScvkV9atGcsEW9PK9imgBy4z2bv4XNqrTuNwoqvz/RN9
	 OK5MReaJT3dIGGAof8u36v/eqj8DThr8b79mBV4WXHtS022QIhKxA7M5tmYo0kNaAjgeF
	 jbPBO7kDqrbTnqnBIg5z2zNgOpJQ2nVxMy0MNfa+5eXKiSX/Rnh0LJ2uDft/pODJiQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116890;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=MW5Pwznt5k6W+ZQZIjnkHveTst1MU/RvTxeg0/0ANM8=;
	b=pQYfWRKi8fryarXIrX7gBAUkWd/WuPcwHnfCZFHHp/q1uyZurkejYKINjOE0iDPFKrpi
	 yIaCXX2F0TceABIVqZZybPLes8jzqLFp79kuGEJzjZuddOOkHkTzIXvYyVljqSilk/YIn
	 4NsrW7O5esfSOZEY9MrBBSvA5asj6t0XSdNBitN4k1HA0giXFNhnXUXX9zu+PPlb26sJf
	 b5lapqqNrhLxSrVzw6eeLyJVp9MHSTcQFAsBISCzywNBEZGJJQAin5jBBSjPJ7+wBGxKb
	 ga5a6IROMFiJJoLxdj5gXqq4vFgKp4gG1gR78YYFkvVtifU0AnQ7Ejvrdhd9ked32CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAjxfByL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9164606A326;
	Thu, 24 Dec 2026 12:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAjxfByL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6681F000DA;
	Thu, 24 Dec 2026 12:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116889;
	bh=MW5Pwznt5k6W+ZQZIjnkHveTst1MU/RvTxeg0/0ANM8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=EAjxfByL4QRgVL/4u3BmVwqPeVD1ZkYPwMJDknVVgeCxv3xXTEzlve9Z77/ONQUQb
	 gbkFjDDOe5lgzQktZortIqPVMoGntbQYpucFR7p6lGIXQpOAq5K7n3pMjXOgp3bKXb
	 a8rEbcMRDUC7gt27JW+25ebPWqTPOBdgXAWlCPIMcuivbPbGce70K6fPzzi6GCzdAq
	 ahjaTrFUColxpLr23bHuaojNnxkVvJ5XlTc5S/9mPgUcAPnySLdnuaN9zL3dfBpFEt
	 L6UCxc9ksLBnWb/jUJm6QPHU82vUsTDHPQ2N1Oqtss+H/9CXI8GKzWLZDLctTIXl9i
	 5DLNTy0qFfGOA==
Message-ID: <3e7142a4-7aec-47f9-81ab-881c28463457@kernel.org>
Date: Thu, 24 Dec 2026 14:54:41 +0200
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: microchip-csi2dc: don't put the input endpoint
 twice
To: Yuho Choi <oss.patchbox@gmail.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
 Jacopo Mondi <jacopo+renesas@jmondi.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212184326.1160370-2-oss.patchbox@gmail.com>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261212184326.1160370-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 20:43, Yuho Choi wrote:
> csi2dc_of_parse() passes input_fwnode as @prev to
> fwnode_graph_get_next_endpoint(), which drops the reference on it, and
> then puts input_fwnode again on every exit. On OF_DYNAMIC kernels each
> probe leaves the input endpoint node one reference short, and once the
> count reaches zero of_node_release() reports a bad of_node_put(). Take
> an extra reference before looking up the output endpoint.
> 
> Fixes: 2de0b3c0f678 ("media: atmel: introduce microchip csi2dc driver")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> An LLM helped me write and run the reproduction test.
> 
> Tested on media.git fixes 870d766e7558 in an x86_64 KVM guest with
> CONFIG_OF_OVERLAY. A test module applied a DT overlay with a csi2dc
> node and probed the driver twice, once with a parallel output endpoint
> and once with a CSI-2 one (the error exit). Without this patch (3/3
> each), every probe dropped the input endpoint refcount by one (e.g.
> 6 -> 5 -> 4), and removing the overlay printed:
> 
>   OF: ERROR: memory leak before free overlay changeset,  /csi2dc@d0000000/ports/port@0/endpoint
>   refcount_t: underflow; use-after-free.
> 
> With it (3/3 each), the refcount stayed at 6 and nothing was printed.
> 
>  drivers/media/platform/microchip/microchip-csi2dc.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/microchip/microchip-csi2dc.c b/drivers/media/platform/microchip/microchip-csi2dc.c
> index 0368f3e80c0c..fe18180f6b0e 100644
> --- a/drivers/media/platform/microchip/microchip-csi2dc.c
> +++ b/drivers/media/platform/microchip/microchip-csi2dc.c
> @@ -593,8 +593,10 @@ static int csi2dc_of_parse(struct csi2dc_device *csi2dc,
>  			csi2dc->clk_gated ? "gated" : "free running");
>  	}
>  
> +	/* fwnode_graph_get_next_endpoint() drops a reference on @prev */
>  	output_fwnode = fwnode_graph_get_next_endpoint
> -				(of_fwnode_handle(of_node), input_fwnode);
> +				(of_fwnode_handle(of_node),
> +				 fwnode_handle_get(input_fwnode));
>  
>  	if (output_fwnode)
>  		ret = v4l2_fwnode_endpoint_parse(output_fwnode,
> 
> base-commit: 870d766e75582759e2cb3d214a4c39aad4b031ea


Reviewed-by: Eugen Hristev <ehristev@kernel.org>
