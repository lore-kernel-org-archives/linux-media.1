Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267064;
	b=V8BcjtnGv+B6Q3ygHQ0BEmFCciDAMi0qcq/6uZOeZT9vstzxJphp5MN3QP0hYqM3mahs
	 2NIUTUOEZCFIp36biWhm7BTBW0iYNcSVfVI4H/J+1afQvJNUt4S8e+ZAjgxHj/qbIFEJ3
	 XN0QaeLHW3xEKgwydxX5tSHOxrQMk5ZFFUpLa5Tou+UHgcXQHzb4S5sBoM4QqnSsVxy1k
	 Va7VhHmcOBNmdChc+HVX+vrEQ7MLVE48hGMlTnhvJ6vXvpKMEuj/xF65QaCYNyYrXbvd8
	 CA3QKlp0Wqb9hCaE+pcZmRED+2VrfKQ/cNi3GAgLmHPwFY4OFD3EZDXukWU0FoSCDnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267064;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=k4Z48sBoNAJKI39A2otU9NsUqktxxfa2OtTSt/u2P/Q=;
	b=Xd8mJL4lMr2bZ5N3s8Rb+4jmV+vClz2GP0uMTgHCMqhbUB6myOZIsL1YlweYeUGhLbKN
	 9IoU+NYOTg50Muf+KjXq5rM4l1T+zaexGDiBOwkz7vlWCR81hqN4Yv2cbOT2kgw4lEpLh
	 3eB463ER2VbfJr065qRFAzQD5OZJAyjqSrlwmJDvjeMBhrMx9Ziy9MR2ydpvKX/Ogwkaq
	 8a2HKk/3nUWeGt8iII4G0myVgjRkO46KBX/lInXKXxnni2UUx/woHKduoxlJsnXwjRYHu
	 PIL7GNy1w5oE2ajJHFfAdQH3upp7et9GQu0YW31/6EpilhVX0MfTL5efQiOm8wq0/FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KH2S5hEy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01CE606A689;
	Thu,  3 Dec 2026 03:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KH2S5hEy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 538231F00923;
	Thu,  3 Dec 2026 03:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267064;
	bh=k4Z48sBoNAJKI39A2otU9NsUqktxxfa2OtTSt/u2P/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KH2S5hEyAiDsZ7WW/RUMJ6cfdB0oDdiG0+SWBxSsJaat5Gkpzk5R3vA5hf++MbXWU
	 bIAz3wT9H0cltZwpYoGpRVMmDVmCr29RfUPSbAi2DKicsEvHs8f96wi2KmdPaM4Vpr
	 xZWpA0IpWEarF1oqWp840tbm/BdO2hK11uYaMVy3vCIrYuHGFRMPqEx+d3ZsbWNXNE
	 ia4cElmu7NIO92s/Kv9KRmLG+5K8dQc65rBQRNCO0kpSg21+S5El3tK/bKIZ+pw7Lb
	 QO7pkjqJ0eQItQ7VEd35uV29GKmerVEq0wPIMN5u4CVEPJpJ8rQzl505rmDef17mOn
	 deq9Bf9Xzi2yg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
	Jorge Ramirez-Ortiz <jorge.ramirez.ortiz@gmail.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/3] media: qcom: Skip SCM secure memory protection with OP-TEE PAS backend
Date: Wed,  2 Dec 2026 21:03:50 -0600
Message-ID: <179626702981.392760.16421216306613798933.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261027-pas-video-v2-0-5b52bca5add6@oss.qualcomm.com>
References: <20261027-pas-video-v2-0-5b52bca5add6@oss.qualcomm.com>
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


On Tue, 27 Oct 2026 18:09:02 +0530, Sumit Garg wrote:
> The Qualcomm peripheral authentication service (PAS) can be serviced by
> either the SCM (TrustZone) backend or, on OP-TEE based platforms, by the
> OP-TEE backend. qcom_scm_mem_protect_video_var() is only implemented by
> the SCM backend; with OP-TEE the TEE itself owns secure memory
> protection and does not service this call. Issuing it unconditionally on
> an OP-TEE backend fails firmware bring-up for the venus and iris video
> codecs.
> 
> [...]

Applied, thanks!

[1/3] firmware: qcom: pas: Add optional video memory protection op
      commit: 43b29444c3c013c6a7f920e5f59ae793551cf14e
[2/3] media: qcom: Use PAS API for video memory protection
      commit: 887d0e4f8a9d52c734fe8bcee2c72005870254b4
[3/3] firmware: qcom: scm: Drop export of qcom_scm_mem_protect_video_var()
      commit: 61cce2f2a282943a122afc96bf4aca3bb40a9c96

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
