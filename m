Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584302;
	b=SFe62fb570SsPGM+irDnx0C8S8TL532H+SHJ4+44xrs143Oi+SZP7T0TN6iHklbBKryu
	 7TmaTMDaGYyAep5xYtufQLrmKzWSOzpY4Bp8i2xf9afqEiehQZgsNPdZGaqehCOQkQkBp
	 T5C/NJDMOtpUr41R1ZDr9OMKCwJxg/7LXAlcT3FHgImHWbGKqDIaq/toppimJqUYE0dq3
	 WHYThpsJs9WkyVdO60Rr6K4lKIrNR3vSjAEiyTJTUMYnyRQhuSy0j35Jq69HW3gL079JY
	 NQoLakZLn0ky1BWKenZiH0ZzeNULpQnIYDLR07dZxyK9K1hLQrH8AoIv4VgJ8LGdXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584302;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KmcDcfA3mph41Zf2MAzqZLi6QFeT0Dlb343pmVJnsDQ=;
	b=Ia0+836+HXLLh2nzeFE6TIii6lc2twnTothy+iEc7pzq7QRsbHeT2y4Zjqy6o3u2hn5r
	 zUovK8On4/IeBdVMR36E3N0mNimEfcG9SXlSqd7DPHSTfYWV8D9w27Si7FQPwiD/myKSB
	 yb9eVlhtNyXatKd3TRIDCOt1BTAJVXy/G/Qjc4sZkmcPrN6r968i9bdd5rObUq/tSiNw9
	 LfrA/cgs42+0UHRQZ7YBmIq3S7XaGdLGm/hyxBdVa/GW/cyJ6EXROSwfsHT/5LQi1PM0c
	 LQTbHEBxoemOO+jLhMb4y9HLh6B1qFdGMj16eD9LAEXYTp2d1bHlvwEAKeK5SF5J5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsIZu2Do;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14654606A32D;
	Fri, 18 Dec 2026 08:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsIZu2Do
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3FFD1F000D9;
	Fri, 18 Dec 2026 08:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584301;
	bh=KmcDcfA3mph41Zf2MAzqZLi6QFeT0Dlb343pmVJnsDQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OsIZu2DoLu86vu6HlbUrDP528ppW9AGQKcFP5xYmLqDlf1d+6rHH12a+3ffqbdxV6
	 gftPTwAHqJfr/ZyP2QIpJm76rGBhV4c4/odUrL5MZOn3ezxyEe7xXCYusHbPGMHYO/
	 o4rvYM50Mo2syZNVyK3g5zEip4WH26/lk/7f7YHovvpO0O9vkeq9Q2sYNekdbo+PIV
	 cWUoifsIeFFj+6zdkcglzeoFO7kuwmtgFBVwz8F0LaXCzFcna4ScFI9KL7JKcVrJqY
	 R5i27P7CjvRkxsKF4sXeHx+Qy87UCjIRBp3IXnJ3l16ia6gU8uio/nnS35OzWZPwWv
	 Ripyl9EOlTdOA==
Date: Fri, 18 Dec 2026 09:58:18 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>, 
	Konstantin Babin <konstantin.babin@arm.com>, Linus Walleij <linusw@kernel.org>, jacopo.mondi@ideasonboard.com, 
	kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, dan.scally@ideasonboard.com, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2 00/23] Add Arm Mali-C720 Image Signal Processor Driver
Message-ID: <20261218-ecstatic-glaring-shoebill-6f774d@quoll>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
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
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>

On Tue, Dec 15, 2026 at 01:26:08PM +0000, Anthony McGivern wrote:
> This patchset introduces a driver for Arm's Mali-C720 Image Signal Processor.
> The driver uses the V4L2 / media controller API and implements the following
> ISP features:
> 

Changelog goes somewhere here as it is more important/relevant
information so we would not have to scroll 10 pages of text.

Best regards,
Krzysztof

