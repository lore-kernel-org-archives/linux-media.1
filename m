Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756177;
	b=v/2KTcmqd0IwBYKa5RITXg//wUE3ifUYepGw78Zt6zg9NKNHlzycScWy5GQQnn9NPp46
	 9SH4Tb+abSEaXPmt/Hj3QYldsytKW8USYT6pYx9ri30HdneuMmM+21FIUeNvybwdnXvtc
	 TVHFtg87A6YZP+N84gZLH7kuQ47whZvBLaVwhIwNBzZgnR6qmmE/OKcXOLvpit40ibKiI
	 fJ85aE4U72eGblE1+iwVlCi0VtHvaes9LyV/DclIihSRtbCtT0uRrinkL08Mi8RGoC+lM
	 PzVp2fIUHKQLbWibKGFClndvMdBRhuvTPBrVQW9MkZW9g0JFotKn9M27EUS2WnbsXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756177;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MRsCODCwk5oReaV42PmAo68P1vHI5jbHLP9PHDm6k78=;
	b=Ww+DX2rEcEaLKuddfuGrDpdnxlXWQwg2JzWu7N4ZPae6XwBfdHq3Kk4Gq0N33i1DejJz
	 oIIjVevteLeUUCXqqDP1rID+iJtBf5BdYDVQfdD78w0SgVy2IZbzhBkH7E8ThGJom/pCZ
	 pFOjnBq/5oESF7myqQVVtHr2jUAqjwM4Ykw9/DdKWmQ4hG5YNg21+cWlkCsocrP9USNGa
	 DCucUApVyzWWuRQy+YqsQ53Wjk/xYZ/vnpwKZizYuMzTn8/k9OYPcqz8C+DjQTyPcejJS
	 c91j7UgXTBxFFsdLw8Fq1TvbmQ7jrnS6WXK7Puqbs+9phLPYNHy/g2ZUmDs81xcbNVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMCkz6zP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE5A606A32F;
	Tue,  8 Dec 2026 18:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMCkz6zP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C41C41F00A06;
	Tue,  8 Dec 2026 18:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756177;
	bh=MRsCODCwk5oReaV42PmAo68P1vHI5jbHLP9PHDm6k78=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lMCkz6zPhSR6HxLqUX/Jnf7eRVqmHMX4ASx/6TWgpU+kgoA6oistDKRZ0G9ZJb/2b
	 cT84XctW6WZThm+dcfPF6PRrkdmpUvriCU6SpzrgccBhjybjy4882sMqD4rrKsEnoj
	 ljS+gmCDvIoOJT3Pvl0ojEuGivH/AIaEFynu3w5ALppiOY86fy/KYdNQye0VT5DcnR
	 tkWTqvtGXnOzoA0ih+A5Ny9zMauyxsTpoBsSaqnj2Ozk6y7+llaZlXKpesoDrLKRHv
	 se2u3Z/gM2zGyA9ZljVvc27CTGvKUcEJtHEPLjEGgxn9LG5Aw8HPsfuNOTHGAtsOfk
	 Ic1Otn7PqxxSg==
Date: Tue, 8 Dec 2026 12:56:15 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev, linux-media@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Subject: Re: [PATCH] dt-bindings: media: sunxi-ir: Add Allwinner A733
 compatible
Message-ID: <179675617481.1876482.2095701160691536813.robh@kernel.org>
References: <20261202150438.174717-1-tien.nguyenminh@embeddedlinux.blog>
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
In-Reply-To: <20261202150438.174717-1-tien.nguyenminh@embeddedlinux.blog>


On Wed, 02 Dec 2026 22:04:38 +0700, Nguyen Minh Tien wrote:
> The A733 main and always-on IR receivers use the register interface
> already supported by the A31 driver. Add the A733 identifier with the
> A31 fallback so future SoC nodes can describe these receivers.
> 
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
> ---
>  .../devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml        | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

