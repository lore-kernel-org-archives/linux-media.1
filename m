Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666704;
	b=uIf8XvHoS6+tidd7Pym2tHVczQv+qmSS2xVaV2cCe2pN3ATjNsTG4+XN1BwjL/jeLbOb
	 BK9UQ5Eu+wVl9MOfiy/aGE0EuWkGDgrZyKwJ2dYJSbuPz7hgInix2uxPjcFrkYJ6x8br5
	 v+TvL4+pCDbd72ZGLqXT8Ut/nvbehgOBIlhdCAoOc82HWDox9NpLwRK1FCs0IadkV6CNV
	 GOumna/A+Hn/2oCfpbQ9tKgRQxONcqWoSc8JXs7DCj6OfglOj8wffXBoAwTaj7mErciGQ
	 v2KuCOqg3pQKSF5sH6Bf+TNfIoAE40RyTBA3k/TMWWGoVaWE5BDa46NXfLXPULujOBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666704;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nxW7Qv4TMx1vJRImaKX0cC4UYe4nYiLClETaLTxujr0=;
	b=Q3Zdk/pzkn3uHQoH7HNiqL0qGo9B71Wl/Oh3AK+LSKQmWK4FqGthvfceu4JcljS5+UgY
	 toNZWOLnorYFP7Zg3X4NO4BhqruyUMACX926bKPIP8lQdU0i8QL7I0NBt+Jw+rCO0hNEQ
	 EI/2FtB9RdcF+Ki5VR03Xuev+7s1yw1rBE6983jUqw5uv/bYVbauAwQzxq2nYgBwF104s
	 45wNRWgjlJkViUs6QsMcDSip62jWW6ltpcUEm5mOpiLKO8TtSvhHQj4031PS9o5DduItA
	 AS3PrbPD4RGzLbhQocjwqcsIDf6dRalT/jLhltc3hvfEaxAz4bsXvS1EA++qUxV6cYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vi2bDbP5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B7F606A31D;
	Mon,  7 Dec 2026 18:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vi2bDbP5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CEFA1F00A04;
	Mon,  7 Dec 2026 18:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666704;
	bh=nxW7Qv4TMx1vJRImaKX0cC4UYe4nYiLClETaLTxujr0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vi2bDbP5qZsPhWqp4DXSUcvCqTBtJGr7eDkzuaS/aeupE4wxRoEq32Iyc4zElWqh9
	 Y777tfvc6QeVQJYMMGsBWbs4NHCSWvd6WWJXjFlB1zQ78KMr5nunVbz0IFTJgVRJty
	 W992Zycg9HqIw/fCLjn/KBUj2DW7xQ+r+y7Gx5aOjo1swSZ5EQK4YjZP+uP7LozDnH
	 1igwwEg9e2JbAy7iMMdoLoCox8UdT55JYP4ROyFElAWgrTRxF/brgCblj0SRLSSIwR
	 lB77korvVHhje0CdGmY2Rq40q0KyruWFXxOGBH5lpUitMv9zueJs92QeixfXhl/xdH
	 eEv55p44nEFIw==
Date: Mon, 7 Dec 2026 12:05:02 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Cc: Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	linux-media@vger.kernel.org,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Subject: Re: [PATCH v2] dt-bindings: media: qcom,nord-iris: Add nord video
 codec
Message-ID: <179666670237.1446542.6541997553906748833.robh@kernel.org>
References: <20261126-nord-iris-binding-v2-1-95c960de80ff@oss.qualcomm.com>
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
In-Reply-To: <20261126-nord-iris-binding-v2-1-95c960de80ff@oss.qualcomm.com>


On Thu, 26 Nov 2026 18:49:27 +0530, Gourav Kumar wrote:
> From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> 
> The nord platform uses the same dual-core iris video codec hardware as
> glymur, with matching clocks and power domains. Add a qcom,nord-iris
> compatible string that falls back to qcom,glymur-iris, allowing nord to
> reuse the existing glymur iris devicetree schema.
> 
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> Co-developed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
> This is the dt-bindings patch of the v1 series, sent on its own so it can
> go through the media tree. The matching DTS patches enabling iris on the
> Nord Ride Embedded and Nord RRD boards are sent as a separate series.
> 
> Depends on the glymur iris binding, which provides qcom,glymur-iris.yaml:
> https://lore.kernel.org/all/20261125-glymur-v12-0-5c34dfd73fc2@oss.qualcomm.com/
> 
> Changes in v2:
> - Split out of the v1 series and sent on its own, so it can go through the media tree (Shawn).
> - Link to v1: https://lore.kernel.org/all/20260919-nord-iris-v1-0-94428761ec06@oss.qualcomm.com/
> ---
>  Documentation/devicetree/bindings/media/qcom,glymur-iris.yaml | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

