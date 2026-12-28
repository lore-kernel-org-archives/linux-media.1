Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442665;
	b=kEW9MksBA4AYVbR/Ixx2A9pgZ1wIClz4LXp+APb99URJp/aZ0+FZnqnHFrp2Rdwtos8D
	 iCcCEeIhsO7vmmssTVRnkEvOgjKwLAaKa1z0MSwRaQmx9Q+KqI60IG62JMQDXQ9aDswDf
	 bN3VBPuhJYAN8/tc0OdAeY98ax4MMuCUKmX5UblhyW6l2vhJ9LqOFZf+xw7iRThhjpwXV
	 qMySVXEZ26w+VlgK0uWfpCsBHzzK/vetOFPGC3vozQ+UmejqOlyDEVwYfHygKE6wjpLdt
	 +F07B8Ualp6tXU+3To7y85XcWatjaVS/mwNdQQbwiQp9H+dtg+hMWTKHGNtoqmgqFjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qKkpsI8Bd49icg5J0nCAYe9T0QFnN7fnVh35s8h+lYo=;
	b=XOP7jScjz94nfbDWRV5NvsPnvQYYXuRneXrBI8BgThStNloSEuVjoTCAoTMLD5bBXHJQ
	 hsG3UtLAH+p+qQnIADdxVAr5j2DBdw6PUHTtnvIvJwx0j/EIWHV53GMWp6yUJ0lFcHz21
	 KoSTqvHalpZw5CAoAI8S6cRkTvFdCE4tp+NpVOhrefcMc3wQmeBwh5zijFbtRGcINdzYV
	 8Li4kh1MMu7fPjkNFcVF6pKsSizBdt32k3auXAvGq+0eRCihU1AiG5FmmgtiEnxncWD7n
	 bUUdwyM4g/dEpX/0ea9R75XeIRTAjsQ+MSrRzpq2a8psORoxW4N2VdLvX50edCHYMYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExRXNNRC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206E9606A686;
	Mon, 28 Dec 2026 07:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExRXNNRC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60AE11F000D9;
	Mon, 28 Dec 2026 07:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442664;
	bh=qKkpsI8Bd49icg5J0nCAYe9T0QFnN7fnVh35s8h+lYo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ExRXNNRCTVEhNujyK4m9xKq8c0oBot1Hqi8w1O0iJiWbHh+40BCkItMZNk37KWOlx
	 SwprZnFoD/tozbdBobkI3+Sime22rn4J8sgWJ5dpxDdztRHlfXJnAy4ppCi9LASPZW
	 74E5BBUdvnLXcrRkiOlSIvuWXY3O43PQNNZp/qNChJjjZ8h7WKYhfx2lhmMJJ+OzFt
	 HBY6WGfmxrD91U5rPEmtVqVv9j9JYGz13Ivo5HN5CbUaygg+O2JKNPnLGWbgv6ZVAV
	 cDjQNYvIOpJT2ToeMGZ65DMuR2A5pYbr6j7yxjJxuZgFEYROb6Etr8huuMBcsgtYDz
	 HEhkQg8ymzxvQ==
Date: Mon, 28 Dec 2026 08:24:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Peterson <emcp@enser.io>
Cc: Bryan O'Donoghue <bod@kernel.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-media@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, Robert Foss <rfoss@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/3] dt-bindings: media: qcom,sdm845-camss: Add
 interconnects
Message-ID: <20261228-diligent-analytic-ibex-5da50c@quoll>
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-1-eecdfc9d4822@enser.io>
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
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-1-eecdfc9d4822@enser.io>


On Thu, 24 Dec 2026 03:22:05 +0000, Erik Peterson wrote:
> CAMSS on SDM845 reaches DDR through two camnoc HF ports and one SF
> port, and its registers through the config NoC. Describe the four
> paths, named as in the sm6150 binding, which has the same two HF ports.
> 
> The properties are optional, so existing device trees stay valid.
> 
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
>  .../bindings/media/qcom,sdm845-camss.yaml          | 25 ++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




