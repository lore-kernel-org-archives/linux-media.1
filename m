Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270908;
	b=Ls0fqWy7r0CBHPNo8bHFmiHxDMS1VlvSoPHRiiB3+DdB9UGbkJ20dsQSQcO10dmkiz5Q
	 c6W5Sl8ZTZMsPqgOPzlr437mVkVPQeHzbRcHhSxZPLsPCNTfwo3kdhwxjHf3iZ0Y/3RZE
	 zGC9Gw0Yk9DWUPVUHr+C+iCaWaju8lsiEMNa1pThC4eRuYkuDcFOPuegUeoI9Dso4qsT2
	 6g4NFzh6EU0wyqKkr/I2M+BHJ9b9RHTX9KFdY9snK11QAgOw+z1R5Nnrg1g1uqcpy6aeM
	 6EZ1qadY1LCqw0VuppO8iRTlMcZw9Nx2/lR8MYKyhaDZNLvS0V+Y8+DZbTe+0Il2vrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270908;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=eZ3FivVBtQlJqdAaVN7HeBf1KJX36GBGJ+AIhdEt+1w=;
	b=N4upjTTMbIJHbZ6jScu25M8M0T4F8HrdkujfVJalUtUqLfeRCDgTu0MjynzUak7Y0w2b
	 vrVtwGfvzZ9v7j/jVIw08qKhsW/Gt8VO8exnL4rkAg/8O8RHP+153QNPOOUNcD3J+UiBk
	 22C43K0H0Fs01136TQH2J9SQoh3op6fBJaXb5tgkeflD9nvPoQ9GfshNHLxzlaP9l0YHk
	 ZwxebtOh2bF/7KiWR4LD9HQ5afSciW22yDcHzkv08rEWfP+jGUYb3zRgSeWBr6HZf/aXS
	 0MjjhyHMPzNjCKLau95WvMfmcpkwlkYW0xu8brzwwV5/Y/5A1pqr7Wumlveh565Qxcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E3D606A322;
	Thu,  3 Dec 2026 04:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowABnOps16xBrTghGAg--.52535S2;
	Thu, 03 Dec 2026 12:08:22 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Krufky <mkrufky@linuxtv.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Kees Cook <kees@kernel.org>,
	Bradford Love <brad@nextdimension.cc>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] media: dib0090: enable L/S-band tuning table rows
Date: Thu,  3 Dec 2026 12:08:19 +0800
Message-ID: <20261203040819.74825-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260625060850.11250-1-pengpeng@iscas.ac.cn>
References: <20260625060850.11250-1-pengpeng@iscas.ac.cn>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:rQCowABnOps16xBrTghGAg--.52535S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYV7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_JF0_Jw1l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr
	1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYx
	BIdaVFxhVjvjDU0xZFpf9x0JUD-B_UUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi,

Please drop my RFC enabling the L/S-band tables. Defining
CONFIG_BAND_SBAND also enables the software gain-control path that
references rf_ramp_sband, for which the driver has no definition.
The existing rf_ramp_pwm_sband table is for PWM control; its presence
doesn't establish that it can be substituted here.

Advertising a band is not enough evidence that this gain path works.
I won't resend the configuration-only change.

Thanks,
Pengpeng

