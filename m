Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063472;
	b=kvC2BcmdXXV1/gi97K5KwetD7A7TXYrFxrGDKzNCeHKlgDAzKCTMxtpfAbTTBOcyixyL
	 +zZC/prGLCxanEHPFrWIjtYJCJ+XYEJD5ceirx+0vfKgQ0vuvs8Nz315QWXvk7onKf1Ho
	 rJEYFqKgve5reUduboiLyLFjCtqU8rnJdzlrN41xd35tiQCt+a8vc3UOAA3eEDXkp8c5o
	 P5Si5yXcIK+FdzKHJyq4njs/rmUYW/lyOFQDJrAj/QByMiYzUs7IKlvbwx+QOTfuJR/Co
	 rDfuFVjgKRKJbUODFHgTH2GHUPlLvE+O5ICvVh0vJ7tAeTizqSjx5PXYPtWgLNgVSEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063472;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FGR2o3Z9kpXPCwAv1iC4Ijt4E2JNVrNgHiVoVefsa+A=;
	b=LwzNKpGD6tJG78pHLQ9iQ4Hk80SaBswDAMpD1XyY8aeeV8/WlLFFz60uUSZlm8nvA86i
	 D6HRnmtpJfwtRhFl9mE9hBGLYAu53zp40Dz3Oggs9B/dWSWcOymE8ikk5afCSIo5YFnv6
	 2Yy5BHRp8B1jaPc7rdj3tImWIsBEQEo8o5eQy7pdrpYMX0HY1wkq9tsF60VRVLfiX5eoT
	 sNESFGljZ3Xy4vTx+dZE6E8TgjeYw+/TE0mSZgY8PcgGXbJ5IWrLsVC1sb744Tf8aSko9
	 NI0swBTLIZjMs6QubvaTiGfllKCATo33S/6JS6EWMfvpiRSJd7oLWUPBQq4wkey5iOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LPuJfeG1;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC9560A2639;
	Mon, 30 Nov 2026 18:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC9560A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LPuJfeG1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063470;
	bh=768EDUALUK9aGm7lk8fNKtS4sglYfqzM+ddw3TzfBLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LPuJfeG1xDE3WCqjXjVr+txIxH7xTzDJwkYEhXLwoRWTgqTqqDFkoGZnKVNTDqMi2
	 D/IOv9/n++8IOO8cCKZGsmet+8fvSxsBWXhio08QlmiXKQW/Cby5NLZfVLthWbWSgE
	 fxvD5GThPssxg9xz9xLE2Itd9xEPjHiPv4Pw+w6PCOQlQmLxbQtVZQ0W3pE/wGqkff
	 v3KKS8uatikaGYwAUiZZ/B5XxbUtQdvH7EDHOkUvA6XDPeec2acjl7lpUaFlw2ItS9
	 xXQdoFqUwl0epbZdB58InuqLHkQ4VLObqYVDcsbJMDKCvvQ68VHeGVLo720VLQs4a2
	 t30FHgz5xCVow==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3554B17E0A80;
	Mon, 30 Nov 2026 19:31:08 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Allen-KH Cheng <allen-kh.cheng@mediatek.com>,
	"Rob Herring (Arm)" <robh@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Kyrie Wu <kyrie.wu@mediatek.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] media: dt-bindings: mediatek,vcodec-subdev-decoder: Fix child node if/then schemas
Date: Mon, 30 Nov 2026 13:29:46 -0500
Message-ID: <179606297696.348956.15118561277682083952.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019212431.4109371-1-robh@kernel.org>
References: <20261019212431.4109371-1-robh@kernel.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Mon, 19 Oct 2026 16:24:29 -0500, Rob Herring (Arm) wrote:
> The if/then schemas in mediatek,vcodec-subdev-decoder are all at the
> wrong level as they apply to child nodes. The clock-names schemas
> applies to the parent node, but the clock-names properties are in the
> child nodes. Move the clock-names definitions to the child node
> clock-names property. This exposes that the MT8186 clocks are not
> documented, so add them as well.
> 
> [...]

Applied, thanks!

[1/1] media: dt-bindings: mediatek,vcodec-subdev-decoder: Fix child node if/then schemas
      commit: b6599d5ae021b8a6de3ebc7da338fdcdb3688aa3

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
