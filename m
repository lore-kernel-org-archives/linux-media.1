Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908854;
	b=z3pXDmB63JigqCRc86IY9f1q1ws58YaqnE2pIerEMXvLphEypJOLBPDg1t67OuhBYZE+
	 jyU3AYRXDLh0DzWu1CtCYsyMxDiZCuBqmfVj4iSXQ7k4LdBH58sTDZq80hKwROdivxdIA
	 IUyUvqINkZD2IAlww8v+6Povnijx+238pRXbqZjaWYe4gs+2/wZlCHabspziqui69Oh5K
	 nu4bhiRwaxBfP6DkEKTy5EVyxEilauUPl6+tOU0lVpf65BeU/Na+YZ5VCAredC7O3fDYi
	 I0yJ3ya8ait/5iaMCk53cgaWhk3dzOlPMSyItEZpOphWBr/mrqG5pAP7KLuFWnr/8jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
	b=KvnMly/u+LSWGbyUa75m7uz2xt0J2QqozbqhOcX+DntYi6ncPP81UByGMeh4QJY5F/lt
	 1q/Zeo6ge70FdGY4NPNQaE0e9MAsmFes1xyRf58Ccs2/Auo1V4YhAubQnqIwwdMsFs3OG
	 9bhvHOhIXVT98YOTgq0sud/HCS1k8Bti4YvuzyO0JZm19tO7Rlv2L2hhdNgLoThbwPG/i
	 qbSEpAM2RGGRQCWRXoEsY3fnaql9T7fEe9wDGkZN50tVyR+/Gs9+e/azPzraSKE60tBTV
	 1CWuGA9GDf5MF1NprOPFWHrdaUPqFyeY2l/5Dt/2EiRqdbS3G+vmyKHJO5Tp1xD9gVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KtBS2zOj;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6FA606A31D
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 13:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KtBS2zOj
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86430b4ab3aso351002a34.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 05:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796908852; x=1797513652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=KtBS2zOjaIzFj0zIAy04TZZmZzu/3/R0bTgEqu8LydQwOkV/zHtNDYoE7pgmX5MvqB
         TqBb3t5eivqAfPrLEDKLYCxJcGhnpzxp7wIKu4zo1D1QUpJWzfNhfaTBbdSJi0f3U6Zn
         7PSZcWLKIVaEuGWJ1DRs4+oo+sTLNYUglZYH1pP/WECXkVJ3r0y+kjBruQHCbJihNszS
         GSLDBDhsqgCVS6Et3xY4NpHSn3mcSh5xVJawrslYUmaRhjvSbWwuI7t9unzSvwnE/b8k
         4VUfVQIA81QkafjOaHDM2A/DS8O6psUYoDoCU6C294vi8XH0YZyOQQWhHLeluOMEa3GX
         nUIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908852; x=1797513652;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=B37KnHMQ+/uTa41XQHs/r1ISEMegBk3MPIeOC0kE0scD1JpUQgdOPS7ZMAzVReP11y
         gXniKMKqnYJZfm/mUxfNZSlabwhJ+Lxkx8OhLq4Z4sLlol7PnkgIxOkSdWIKvhzEO42a
         NiYMz1lI1IRWZDXTtBeUQ6vemKhRoULBfZp4ceThfkGcBUuKboS7KE5461w5hQVTNLlm
         nsSt10forkQB9eTXRmGNtRdwagHtio27pF4cDmVq2WBM8bvli51q7Dula7QSswawZ6WO
         kRRTF/kPBZR04WzBcLQrac4DPRJcw5Fb+2fs3qiCEk4ZQ7MU+nKv7oZvV0JKdQZU5mC6
         LfkQ==
X-Forwarded-Encrypted: i=1; AL+hErFz/8USHf6id6TVpwUmsEGDDX+qEKvJ22VRT3FSD+rK8fZRDNO4SHiP6iYI3v2H4fVep7vfqMhUVGhq6Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z87Hkw7UnH6bYVDcNaJuYUB95DhvZu6CxzkC8OHp6A83his15TM
	b4gmvYfLQdsQilNMd6OcuFTzG3q2hXlpcFYWS4v0gKntntpBZeO/UxPRNB0IQ9ZrV8E=
X-Gm-Gg: AZFdTZdbYWY+dzf6lkhEizh1Crk5g/ocFquFWpQA8v2LdvJWTfqAJls6uhQ1bB2NXOs
	be/3vw6uUnv9ZAf3MXdX//6Kjnkm0L23PFQZvm2C6IjClkRaUwuJZoCcVffgd6WtXI7ifOIAp/b
	OROCOEAVAQTakk+oB8S/Jy6eZPIb4Bb7YikCB95MM58ANijLnWEZM1qlhbUORHDmVE/111C6Lhq
	CmUsEItjzDfD4GoEmKuAnZ0mWW3txroINlzxQ7JyMwBc6uocSYLUtnPwzIO8nw5w2CM2iubu1ny
	+rZ68wul+bdHKmF7DN7fWbdCMd0/6JWfSp5HZ6d6roVCkFIQCFUvLvHauK7naAEuQwKeQvOAoJw
	lwZbbGMbNbOSUp2UR/TKSu6P08R8EnEktB1N1ZA6jJeCSRxme9sII2VJKHAP6a1zxrPds5CMsSK
	4U4jfQw8/9Ag6jeK3Hl7IiUh88gZ4hzLsuCpcs1Aw8nS2Bk7petxELZq1+26Fjt7oftn26AtDZ/
	cqfHMf5olY4vQPkp/qvUoGBasDVh9tP+MTthKJ2I0w0GoNtubCPUrMIPcBxjhjS15umXc8WfITB
	ZM/JcCmflaWY23/JDxF1u9b8DLWB0TQ5
X-Received: by 2002:a05:6808:50ac:b0:577:28d8:2882 with SMTP id 5614622812f47-57f93ebeb7amr4976363b6e.48.1796908852392;
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm4302799fac.9.2026.12.10.05.20.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Message-ID: <9025bd05-1f54-4f6d-a1a4-561c947e8201@riscstar.com>
Date: Thu, 10 Dec 2026 07:20:49 -0600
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
Subject: Re: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init()
 for pre-allocated context
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Alex Elder <elder@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:24 PM, Mukesh Ojha wrote:
> Signed-off-by: Alex Elder<elder@riscstar.com>

https://lore.kernel.org/all/bbadc472-655f-442f-86fd-9d56ff84abfc@ieee.org/

I wrote the wrong thing here.  Please change this to:

Reviewed-by: Alex Elder <elder@riscstar.com>
