Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712687;
	b=ql5Pdx5w5R67K09wgA19AsaiNMjYKzlDAxHBtst0J8YVkqlgtQwzpr9Nn9x95APzAKPI
	 Pgz8lwM0mtyLtLBWbiAJ1eFct1Sl+AoDlxpQonC4frDA0+lyuNddjRZfGZu/XNjuqbcdu
	 R+T2c/R3xFAZvcKHUn2QBKtzaDZ3pKhYjeomqhpz8znhACRzkry8zPcEmxGikZJ8jCKmV
	 c+P9VgX+DLz2Jh9fOjADZB9Ph6ZpM+JRgpZKKSDE+G8XSvEJ6jcR3LOfnniK29XP1RUWN
	 nNK1ox0EgaKV9GjczIGxcQlaLpDdS+ocZJyaU5bfZ7gkOq2LBu82jQ+Wjon1eXsLE4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712687;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FN2A+AWqhKNKGpLrurtb33BdQxeF+CVJOknqxxKOeVA=;
	b=RCxGSm+mzw0Jrgdsre3xpZlY1Jsh7zU9Wfd83VENnf5uyPi0QEbJxqF7TtNHvwx07iIr
	 wJRg+Kz6QBmIA5m+fU1MuhycB4OTu4ISDBh/PyCKbrp2AwP22rGRFWEpFMnjt9B2UZPMg
	 qNBKQONaSdkPJkWVRfGObjiCkz1fMhpR8v63AYCrOFGLdFS5A4tfHy5luSv1JBE4jn8RN
	 czxn1pyGTUL0CAC/pGjGTWT3Sd59u2N9uhq5m/VSnEDtfuq2pnvo1kZiSwQlkeRRxb6W3
	 84p3UTyp/kb4F2lGA9bH2zODpuNXCkf5vcXpyYnBEVtXequfMzyxS5F3qgVg4H/SPjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6s9TBJ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD2E606A31F;
	Thu, 31 Dec 2026 10:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6s9TBJ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2C281F000DA;
	Thu, 31 Dec 2026 10:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712687;
	bh=FN2A+AWqhKNKGpLrurtb33BdQxeF+CVJOknqxxKOeVA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G6s9TBJ40vX6F1zs4kpm2+UaHijsgHj2PWxaS+0xzvdjEi1kEgKuoUaR5L/B/iDrG
	 NNY1g0a6exyzreQgfhKu/9Ep1SsNLt5LAiykb+Ule/OUZuM4F1nAheaFxyhleEZU/o
	 LxXeSgIH+m5blYs9a5SYHtKOQC0kIeyZWsxQDUFti7nh0KB9dniz+4TS4SqX7B/Um1
	 l0pPkZ+FL9TFSZjtiRmuiAPuib+FGDoT2/4KgZr8MFgCKfV6hMDDS9+s5bK7117Xwg
	 UWpJg9xTh8blti5svXqdKQ8WdulFd1QG13mmySi37SUbJ0dEqpAy5GHK3goAX9qa0o
	 CwqZcj+iG1Jfg==
Date: Thu, 31 Dec 2026 11:24:42 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Illia Novikov <illania22@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Arec Kao <arec.kao@intel.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] media: dt-bindings: Add OmniVision OV13B10 sensor
Message-ID: <20261231-masked-jaybird-of-renovation-edaeec@quoll>
References: <20261230140407.72041-1-illania22@gmail.com>
 <20261230140407.72041-2-illania22@gmail.com>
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
In-Reply-To: <20261230140407.72041-2-illania22@gmail.com>

On Wed, Dec 30, 2026 at 02:04:05PM +0000, Illia Novikov wrote:
> Add Device Tree bindings for the OmniVision OV13B10 13MP CMOS image sensor.
> 
> Signed-off-by: Illia Novikov <illania22@gmail.com>

Use lore to avoid duplication.

https://lore.kernel.org/linux-devicetree/8or0YwK4oKEWSf5sBtuu8Xo6CYaQTVSu3BhkNBR_xv6se8zLgy4VVO3Q5gvuNk4UyQs_omqdqaqHhZBfLJuoaibc7A8foK9ISRweQCkInb8=@proton.me/

Best regards,
Krzysztof

