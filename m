Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049240;
	b=NO2y8HSpPuTCzJUlBa8zp6feZC1q2k3N1eA+1hoLDl0JXgybyXchCrzmUSN8R46i5eI1
	 npYlI76j+J7w7Sp8mfOloFnbIDtPiZNeBw5xjj4pOhTuj6ejizbREkGHeItlTbV5z3Z2H
	 oim377jEp88pjVd0GRDsMqTm/G7HxFhPN4kEFKBvi4d2P2BruXz7c/U551CuanF1CkEZ1
	 r40U6xBHfjqjZu4TfVHZMynJ9yf+ygPc42FU43N7oA3v+O55h7nZxpnY9aHFZZNEShNY9
	 snEF2ztXHRRgvIEQbTWk1TOMktQNidxIaQ5ZAicjFBIj7SeWaDVfhcTAIbRq6XpFoyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049240;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CQwh4Q/LuyvUbq8DbhTkmOw73N9SFSj90wIb13gLsKY=;
	b=H8yenM4mCwY+QAgC3e9yIlmPVhLfeuUyNuN80dcpWUDwf4bA72yQvImfX+mU0G+ET6Fa
	 vtLUrjh0ichhMEPhJotLC9S4Fu1YTZsnJgTVbDrqpz/AgUAbS6jiVD01250MODPFfFllG
	 xOOoUSuSopmAIR6108q6zMp49fdUPQ/xcLXEXbp/mskdexf647p5IBVNmvvGyOnS6ZfMX
	 n/aUvJY8y/7sDn1qpuCS2on+ks6E6M1ZDE8yu6hK1PyGq+iKTlHbsCO+zkyhwPfEJcqr3
	 VhBb28JXvL7RvZlnWkIG+xt51tKLvkSYr2guHfMXNr3ueMBCiH5xa7kt5KLsEASrCyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B643JXSD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F55606A31C;
	Mon, 30 Nov 2026 14:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B643JXSD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703E91F00898;
	Mon, 30 Nov 2026 14:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796049239;
	bh=CQwh4Q/LuyvUbq8DbhTkmOw73N9SFSj90wIb13gLsKY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B643JXSDwfNtsSDAibcgcsC12xpkYYq9HN+CV0I0nMESEIF6apaCuyL2yScbX9FCn
	 oj08kOktmS8LSGWbNJBJKqKoZ0bi1NWdlgwJe8hbLA02Lz0auKQ/88apmSOlSLw41O
	 9RInda/kLRP7ie2W8SKMcQu74zk4UeVXEFxQHJ5pBJgDxzhI/NYVGkGdI75OvAgQ7u
	 L4I5Ntjntx9YqZPsr7OwJCCRz9Juh611H6EUlbb0nif31GYMJzd03GStdn6pXSupsA
	 +6sGyygfc/C7s/UARXF0TxHrRxK+k6cd6Qop7QUNuO/U+BTTmNa6fYr9tO20KvdLPd
	 RmBShR4s2VNMg==
Date: Mon, 30 Nov 2026 08:33:57 -0600
From: Rob Herring <robh@kernel.org>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Sean Paul <sean@poorly.run>, Abel Vesa <abelvesa@kernel.org>,
	linaro-mm-sig@lists.linaro.org,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org, Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>, devicetree@vger.kernel.org,
	Thomas Zimmermann <tzimmermann@suse.de>,
	linux-media@vger.kernel.org, Philipp Stanner <phasta@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	freedreno@lists.freedesktop.org,
	Bjorn Andersson <andersson@kernel.org>,
	Mahadevan P <mahap@oss.qualcomm.com>,
	dri-devel@lists.freedesktop.org,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Flemin Jose <flemin.jose@oss.qualcomm.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>
Subject: Re: [PATCH v3 01/21] dt-bindings: display: msm: Add Qualcomm DCP
Message-ID: <20261130143357.GA3984011-robh@kernel.org>
References: <20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com>
 <20261126-jshekhar-v3-dcp-v3-1-f1e9d7505039@oss.qualcomm.com>
 <179604700082.3822983.825697126174928116.robh@kernel.org>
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
In-Reply-To: <179604700082.3822983.825697126174928116.robh@kernel.org>

On Mon, Nov 30, 2026 at 07:59:07AM -0600, Rob Herring (Arm) wrote:
> 
> On Thu, 26 Nov 2026 11:59:09 +0530, Jayant Shekhar wrote:
> > Add a binding for the Qualcomm DCP VirtIO display function.
> > Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
> > indices, and connections to the external display chain. Firmware-owned
> > display resources and internal paths are discovered at runtime.
> > 
> > Assisted-by: LLM
> > Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 159 +++++++++++++++++++++
> >  1 file changed, 159 insertions(+)
> > 
> 
> My bot found errors running 'make dt_binding_check' on your patch:
> 
> yamllint warnings/errors:
> 
> dtschema/dtc warnings/errors:
> Documentation/devicetree/bindings/virtio/qcom,dcp-virtio.example.dtb: virtio@9be8000 (qcom,dcp-virtio): iommu-ranges: [[0,2214592512,0,67108864]] has less than 4 items
> 	from schema $id: http://devicetree.org/schemas/virtio/qcom,dcp-virtio.yaml

Looks like you are duplicating an existing binding?

Rob
