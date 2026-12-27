Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798378668;
	b=AaA0e/Tv3tCNXAbIUSOifs5XvRtBvLcCn/laU3Y9ANUFEHnApve4ZYAwJn0o0uovHWf9
	 65vubD1ZO1Ooi62xMTa7x/8Pq6VsAkaSuc4EuVy0+nr1X9vfXZGlRndZdGmWhEn3bplk9
	 D1/YMC0f/MfIqZxdysmHBUh9ia5T/3abxdrYiDhrXQDXuVIQDrDaVlr8JWl1LQ1UID4Xr
	 slhOfRx5y2ePNeg/HBIBkM8VPNBm/u+Ew9xGz2xFa2AUMfWpBoLZ9aBSqvrC7MbGEXcRC
	 taw2zCGnDDG03P9OHotfcgsry+fTW2NXJQQaeZAB9DW7K7sQQeQQUbn8yUTZlvDTydg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378668;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KmWi7htthnuBj1AjlJzREkkKSECpCYSkdTVlUqvcyYI=;
	b=qKQiagpxrNbtUwZDW+nEGiJzz0tD10F9ZZeQ4LqZDPbwg1E4NooeHbqT18erhEOtMMpq
	 lIFUBEhwn+Sy/pHV5wmWim/qOyD51nC9fUTiiNzlFHep6EjMJnowe4FcAg8RRGzZTnwSg
	 lZqnb9PZ3fnVDgqMTmU+V0QcaLze0seTBcYZ+BhfO5HVHGDbrmXj3EuBtI2T4T/df+pZk
	 TxelRrKlykIpb7XupIdNtnYbNC28UfxDTeVFqnCwKehpIKmn8PO/xqaiOPPTTx+Qf2slD
	 PbmwwcM2ueoMnnKh+BjKTwsQhkMmy6h10qJDrGx6MZxunJ0j+eLqwAAyXFe5WMEFOOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ey9lwBNE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A5A606A31A;
	Sun, 27 Dec 2026 13:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ey9lwBNE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C885B1F000DA;
	Sun, 27 Dec 2026 13:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798378667;
	bh=KmWi7htthnuBj1AjlJzREkkKSECpCYSkdTVlUqvcyYI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ey9lwBNEsbGyXhtwroS5ttb203PSzf4w5k4jAvXOnOGizXnGpLs784eBkagGTZlkT
	 MhSbZOZIqqFK9GARHtQkUOSZowoZ1sA1SZy+yC8Hstbk4a2JFYRZVeAW7MdP6rvcSK
	 x6fMUez46vNXfm9ZtB5hyjjhmhNNqzcszyorwvlqSKBSjMgz1EbLLxFt/zFJVwp7zP
	 bfH+B8akbt89o507rFhH5bbo4odB3SAp8G7abOvaenZtDtm1fPwe9P/QJCwVwnTrg8
	 96P1VhWJz6Dp2WrYNJ2RaIggev/vhKYfjwg+glw60jS0NEp1rJYTTnuPFeVm841XmB
	 eXrMcesxdQl9Q==
Message-ID: <36b5cc3e-140c-4f97-8672-c40b9ba5a87a@kernel.org>
Date: Sun, 27 Dec 2026 15:37:43 +0200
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
Subject: Re: [PATCH v2 01/14] dt-bindings: media: microchip,xisc: add SAM9X7
 compatible
To: Balakrishnan Sambath <balakrishnan.s@microchip.com>, conor+dt@kernel.org,
 krzk+dt@kernel.org, robh@kernel.org
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 mchehab@kernel.org
References: <20261223130545.696994-1-balakrishnan.s@microchip.com>
 <20261223130639.697250-1-balakrishnan.s@microchip.com>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261223130639.697250-1-balakrishnan.s@microchip.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 15:06, Balakrishnan Sambath wrote:
> Add the microchip,sam9x7-isc compatible, with microchip,sama7g5-isc as the
> fallback. Existing SAMA7G5 device trees remain valid.
> 
> Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
> ---
Reviewed-by: Eugen Hristev <ehristev@kernel.org>
