Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308779;
	b=NI4TjYzWKf7tXK6p3qwPvfpGh+hFYBJU4k6Simizx7vOm2lWJPS8NOk+q3mwnwynxTuX
	 A3lx6wIcWqy8relvQPRFgWzPortBehKLfQM61YARTdtlCdW01mqxtmrPmcqPCxSEz1ZVC
	 rQi5oPaG9ufdb8H4Any5boAzhmksPAGK6FRo3qUZPmO4lYaay9IXQ6DcwAMHsrBent3HT
	 TRB/MQ46LnKLi5Lyq06F7w4CkU/Is/M25EszA5Likgf3oUWH03OQmKYP/T/xMWxkxlJx/
	 Bl4ecEIOgo6BOsN0ivZYqSgMsneT6M/NIzxt+wBu0JejRLdVifIRyMeOOnThP7HhuHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308779;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/xebGe01DhJz3aQrPkE+upe/0Uttdk8FuvShrd85BHM=;
	b=C/8nF73mIr7qSBJVB+7qu27sSrZn9yUz2w0rd8bElgqSSoxM87USUYz6nqNPiFOg46DW
	 fAgoTq9yb2Iwcw17diKEAe0Nr0WNQvgC0jhXFc7MzvJTuTARf7hUwTeAc1ARpxiwSxu+Q
	 wJKEkTSq+W3bSN125kcTPPsHSW5Q6b0RbIBQxAXKm7gFunmvq6PlBPcgmroyrXpH2i6+L
	 2JusH0yKIIbYIh6nggvSb77CxeU+1sv1zpHC9OrskGrnjZ8PZCnap0Bb6kiacyVLJyUtr
	 rpxFul2f6zfNI2dFiDQtg0eeGH+vHejqtBCqs4VDFMBE1DJ7jcM7o6bFLkeqlVt2Twg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="u/huJbd1";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96E8B606A31D;
	Tue, 15 Dec 2026 04:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=u/huJbd1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=/xebGe01DhJz3aQrPkE+u
	pe/0Uttdk8FuvShrd85BHM=; b=u/huJbd1ee3P0RLFqsgvcnORfjyTnwtryNoiI
	3btSJoTPHDllwLp3sROgqZC8d9c+u7zzhGBOfBVAMBAGNBcGK8CiAEcnh+CxnYi8
	qudJvHhy1MDqbaQXDODhhW3qvNzTtNQUZPX3A2Tb/F2fDCA1dlVGpbFYHpayidRD
	b51TZ0=
Received: from [127.0.1.1] (unknown [114.214.190.185])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXpEhawSBrAcZkAQ--.278S2;
	Tue, 15 Dec 2026 12:26:02 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off
 into a helper
Date: Tue, 15 Dec 2026 12:26:02 +0800
Message-ID: <179730876205.3750818.10757791282486815026@mail.ustc.edu.cn>
In-Reply-To: <2390bf61-4e0a-4316-b147-18beac2b87b3@oss.qualcomm.com>
References: <20261029123107.28705-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>    
 <2390bf61-4e0a-4316-b147-18beac2b87b3@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgAXpEhawSBrAcZkAQ--.278S2
X-Coremail-Antispam: 1UD129KBjvdXoWrZFW3JFW8GF13Aw45Jry7Wrg_yoWktFXEga
	y2yrWkJ3W8ZrZ2yF17KFWDur4xGa9Ik3Z8JrZ2qay3K34UXrWDWws2qr4Iva1fKw45JFnr
	C34Ut343W3ykXjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbxxYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY02Av
	z4vE14v_Gryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1D
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUy4
	EEDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARECB2sgfCUFzQA1s6

> Does this cover multi RDI concurrency on one CSID, where the sensor
> and CSIPHY are shared? Say VFE0 RDI0 is already streaming and enabling
> VFE0 RDI1 then fails. Does the error path walks all the way back up, and
> since the CSIPHY and sensor were marked enabled by RDI0's start,
> will v4l2_subdev_disable_streams() call .s_stream(0) on them and
> stop RDI0 as well?

No, and the stop you describe does happen.  VFE lines are separate subdevs
(camss-vfe.c) and CSID has one source pad per VFE line (camss-csid.h,
camss.c), so the RDI1 pads are skipped as not enabled.  CSIPHY and the
sensor have a single source pad each, already marked enabled by RDI0; the
.s_stream() fallback stops the subdev when no other pad of it stays enabled
(v4l2-subdev.c), so both get .s_stream(0) while RDI0's VFE line and CSID
pad stay enabled.

> Also, Nit: other camss patches use the "media: qcom: camss:" prefix.

Both go into v3: the prefix, and an unwind that only disables the pads the
failing start enabled.  Teardown of one RDI still stops the shared PHY and
sensor, as the old .s_stream(0) loop did; I am not changing that here.
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

