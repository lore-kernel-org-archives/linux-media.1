Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379031;
	b=eJE6jQrptI0hlvh21ytQjK6qvEk2wG61iyzAgb55nEBqBcbE7CmbfWCEokHZ5XLZHZ1u
	 MhWL4VsI9Pqv0bQnL6J3OXjUlRyljiiTIpEoHasRFih/HJccErV3Kogq3rWtPGNcr3Ku9
	 vn/kyPdWpcErOr9nxd4pQk0d6CDG9G8ShO/fhcqhPlqLK5XwNourcGvG71z4bw+RIg86d
	 3ESz85veotp/1kXMgYYd+0Scyhr1Apb6brJeoFUbv9M7Ai3ItOhfMFEL+bpkz5yekLign
	 7AP2uMGK/A+yx5Q/DUA8t4b5OeuR5kWHAFnznprVE7qwpprdzrTvquO8AcsvlABTBnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379031;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qRlhbyu5xlFArGj2PyhjqwCUQn2g7QnH2tJlO7fYOyI=;
	b=V7MtVarbKgr02EArcQPnXWsdxZeexk2hJBSBRXCFsw1uEvdU5pUiNpq7txD1x1Ggpu2d
	 UoYUa+9SGYdrpgSYEv1bWSRDEKNuQRQ5ZvtktALSjDIpTvir8/Ggx3O1z3VS+CkZ0dgkM
	 F9Ri9iGrOOFh/3UpxNrrrnPJnio6Ob3nj5HyEXiRZm4T7BiO4HvJlqrAtsetJv3SDZb9C
	 HUWVIQObdoAD0gaO0qxWpcPaKFRcGqwRhKMg7SBIB+HexgQuNLlprujzrzCFy9JY/fAAY
	 zWEjAdH0MgkUGawAVcHAbggv8QWi1rx0rgd8vGv3mcEoxPPb1uqSK22YqcpKQDTHCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVj37iQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1353606A31A;
	Sun, 27 Dec 2026 13:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVj37iQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AE9C1F000DA;
	Sun, 27 Dec 2026 13:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798379030;
	bh=qRlhbyu5xlFArGj2PyhjqwCUQn2g7QnH2tJlO7fYOyI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lVj37iQ4WnfQUCCyhsuYtG8y1a/AOYlCUXBJv/O+pD6ULroosi/c981PJWj7Zx7Mt
	 tttCrSkVnXRci93tWEplCV0p9LxoOGDmj4DMTE5b+Nzz4X1SHRL30HmVGGncFreXxp
	 rtEY6VYLStXPU2PSpEFmUZXXBXVgDMLngV9V3bjGAggN3rUznL8xmBEPX6Fir3AAcZ
	 Euf0sdeAB3l8nwjFdfpyLzI8hg3P+egSanIBKvIRZtpyIJmKgtEY7v8wT+dxnbzgov
	 Zvf4RclYyW2V8ijGyeOKExryc1jtaDT96h3xIWstx7iSK6ROnKPNQz9Z/bhIRm30vm
	 L6sZK9q/jmwvg==
Message-ID: <6033dfa4-c645-47ee-bcac-ebb2281bbdc1@kernel.org>
Date: Sun, 27 Dec 2026 15:43:40 +0200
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
Subject: Re: [PATCH v2 05/14] media: microchip-isc: add gamma 1.8 and 2.4
 curves for SAMA7G5
To: Balakrishnan Sambath <balakrishnan.s@microchip.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 mchehab@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org, robh@kernel.org
References: <20261223130545.696994-1-balakrishnan.s@microchip.com>
 <20261223130555.697160-1-balakrishnan.s@microchip.com>
 <20261223130555.697160-4-balakrishnan.s@microchip.com>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261223130555.697160-4-balakrishnan.s@microchip.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 15:05, Balakrishnan Sambath wrote:
> Add 1/2.4 and 1/1.8 tables after 1/2.2 in isc_sama7g5_gamma_table and set
> gamma_max to 2. V4L2_CID_GAMMA selects 0 (1/2.2), 1 (1/2.4) or 2 (1/1.8).
> 1/2.2 stays at index 0, so an explicit gamma of 0 keeps its curve.
> 
> The control default was gamma_max, which would now pick 1/1.8. Add
> gamma_def to struct isc_device, 0 on SAMA7G5 and 2 on SAMA5D2, so the
> default stays 1/2.2.
> 
> Co-developed-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microchip.com>
> Signed-off-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microchip.com>
> Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
> ---
Reviewed-by: Eugen Hristev <ehristev@kernel.org>
