Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091468;
	b=4Ady1ivWpPjD+otfvvNiOL3tP42hImHQGPYpCd+bIBsKL+73SHW+Tv9iCszWuRrkhbqb
	 RbYxXQYSUal9wJ4XRmXRRszST2fhBZobbBAm2qw1Zp2nYyBWqwGno97yheGmGlGdyfATG
	 98wlAgoc4N+3iK4aLZzJE4vLKj26gLWtG0PNuimHcBZ9qej6MT0SkpLcJ8Vd9mz2Mk4e5
	 b9+BpxkuDhHO9Lw3LruEf9ncS2pId1OYak6+zL0GQfQxn95bHs7byjP/nHKp9UuZLKl4J
	 Ir0AFoCPO7aWvAYqaqB7Arzzz/UD6XwK/fpKlS/7wz2v2BV0dtdkNvyH62vqHnwUTKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091468;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bCPQEgXUh9oguPxlYdv7Z2hXwX1Yit2KPWglASjhHF0=;
	b=Or46I27vOJYC1I3z1ZvpkPU/zG2AqcbJVS5cwL9DPBvTcfiI5QHbVwXcG5eZYSokHq15
	 +2n5YX0i73ct6eTDiGsAjAobGk/ggY8PoyKWd4TT/X9sZlGv7ocSrny2UKavTP/QUY8qR
	 dyfiU78Z4o7oBwdk1eWUx76TC0A2geL91XOuffmRT8zvgTrnIQf8F0wHtFbdzC8dwSEKW
	 +hcA7p60VK2KapHpnyAsU4famPU3prQhAPJffb5lXJ5pd9FEi0/926TIE3vwgDJ+PtsxG
	 Q4DyhhH01wluRQIy1Gwdc+LNl4LiFB9LTJJYgq2sWRACFvRBvoQZD76l7nW6wiuclQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A99606A31A;
	Sat, 12 Dec 2026 16:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNzB-000000005NJ-2aaH;
	Sat, 12 Dec 2026 16:04:21 +0000
Date: Sat, 12 Dec 2026 16:04:19 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Mehdi Djait <mehdi.djait@linux.intel.com>
Cc: Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] media: rockchip: rkcif: fix the MIPI stop path
 locking
Message-ID: <ax1wg_L24sdZxb26@makrotopia.org>
References: <cover.1793702189.git.daniel@makrotopia.org>
 <744eeec346f96d580a9215c657951f5a737e734e.1793702189.git.daniel@makrotopia.org>
 <avstwwwxx0KrGe23@mdjait-mobl>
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
In-Reply-To: <avstwwwxx0KrGe23@mdjait-mobl>

Hi Mehdi,

On Mon, Nov 16, 2026 at 05:25:52PM +0100, Mehdi Djait wrote:
> Could you please add this to this patch to fix the timeout issue when
> stopping the stream: I sent a patch series to fix some issues on the
> rkcif driver.
>
> I fixed also the stop stream timeout issue and then I saw
> that it is quite similar to your patch.
>
> You can give this a test and tell me how it goes:

Thanks, it is folded into v2 1/6 with your Suggested-by. The two
belong together: with the source stopped after the wait, every stop
completes from the interrupt handler, which is exactly the path that
took the state mutex.

Tested on an RV1126 with an IMX415: from the last frame to the exit of
cam, a stop took 1.13-1.21 s before, the rkcif one second timeout
included, and 0.11-0.14 s with the change; the slower stops that
remain come from an out-of-tree ISP driver further down that pipeline.
Ten service restarts and a forced line slip with the restart from
patch 4 ran clean, and the interrupt stayed free of unhandled
counts.
