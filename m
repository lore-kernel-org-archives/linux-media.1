Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123226;
	b=wlV4VIxvZSyYfWecHBMCA1vzd5CCftZedBPRmz4x1tRudxBc7icFIBhdKEG2oMHVhWqF
	 LIm0VMzprQIJW57VIv1CHmoYXME+b1tUck1HM5w3TGvt4ijXBSSGFqkFNat7nOp6Fi5El
	 7E3zGmaA9nr3wYLtThoDcVXEbxb3eNRV7ymF6Q4RRXwpoFBXbonBimD0cniMbIRuvHFmy
	 VHzjCcJt5Uo17vcgmR+wdN3DnUTIqpsIK+xlGrHLyHEumyiAFc4j2xK5PWLlajKUfXCzj
	 yxE8cD0wrEpkO3Sy1Cal/f1pptm2f11hbdLxIZZklrVeTyeVGZcJgITpUD6N7MRRgSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123226;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FQ0eHaiHsATAnJ61wEq5bsRFcV7eS+ge3GbXVQAGMsM=;
	b=1+/+K+XVggQ5mHSUbxZn8J7PEu5BUCLEIyAaIc95ROZ0sPGem9Hgz2n40vpI7mLgbwdu
	 UCdpqMU4jra8G0QmWgK1pqb4Y00KObr9zKS0aNGj5AYsZBzUeBdabP2LZU71uxQ53qEQt
	 J8fHVnZ7Tdbn3dojAw8JTBegQ7mgzO1X7BABLOQzHN0e0eSCbY1YHd3vlAGojJZGIow71
	 fjmhCKYR4M3hVls81Ne9yjiHsBJQSnBkOYPu/Q3lGzUhQMS6T7mUzlJU8XoMj/H5ft6eB
	 bpK2b6fQEJaDUNy17b7tHQ1HVHU3P3AJFSNE1xiNmfevwez0xCbjdgMrHHk7gb8lEiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4CCoXU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8953C606A320;
	Tue,  1 Dec 2026 11:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4CCoXU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04BB91F00898;
	Tue,  1 Dec 2026 11:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123226;
	bh=FQ0eHaiHsATAnJ61wEq5bsRFcV7eS+ge3GbXVQAGMsM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=a4CCoXU9Da++ZR1NSl0Ca7JNJyw8WD4kROkOXiTC0twQN2IjO64X6giM+wljH/xae
	 Y0JzWW7IqDQL6XOsvcGlVidCL51e2FRaElrDeFJoHJAxwoxPvu4nf3JEWWTSXWYMC0
	 aRQrb4ILEb3UtsiZGbhEW3XtdGE2wfz6l1d08vBJgATPUBsd6J8zZYQsX/rQ1kOr3+
	 nEHitogqDdfWOh7w+fLdtsi3YKDcC/9UpkauzeMhdB1Ux9z85utw5johoqOz85GtuP
	 9KFIMrE89aIULPvU491Z+BMWXKU8aqOQsmedNHbGJrhDjFsYwsCk+FrPiDrvXOmOrU
	 uRA5FKjz3lSmQ==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/3] media: iris: reject packets that are smaller
 than the size field
From: bod@kernel.org
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com, 
 abhinav.kumar@linux.dev, bod@kernel.org, konrad.dybcio@oss.qualcomm.com, 
 mchehab@kernel.org, hverkuil@kernel.org, stefan.schmidt@linaro.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261126212904.27207-2-dennylin0707@gmail.com>
References: <20261126212904.27207-1-dennylin0707@gmail.com>
 <20261126212904.27207-2-dennylin0707@gmail.com>
Date: Tue, 01 Dec 2026 11:07:01 +0000
Message-Id: <179612322124.1465785.6773314628618500219.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=1556; i=bod@kernel.org;
 h=from:subject:message-id; bh=xh9hLoQsO5ZXBbsZY6H/IGN2k/yhRwiYHIVSEgw0auQ=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDqpVn7reuVTPDiFBv1bSkWpKhxWudP7CZBQVa
 rkr9yHBHI2JAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw6qVQAKCRAicTuzoY3I
 OiB7D/9bXwT172dfXORVo+8XObtoTq1Y+F1UA8ifw1kinMSVQFcS2nBLV0nBNhBdq7bYODcgilO
 3/hxawA/JO9CebJdGkt/5CcnzOOfMMcCdM4G5tVDX9Yx0kXNgbuIEpPxSW18+LXu+53j0HEVRw3
 X/OYAOgskiND+7Nhsexj68nqi7U4tyBA7a0a3EbCOQIvSxUsT7IpfahqPbt1zcAnPhgQ3/HRxAu
 HUwmPgTcPv3M4Qp/tTuQuIP/Hq2ujcldLpUV+GxglTVy4R9Yy8/tpaoDd4Z4lpT9egIhnQ8ehOb
 HlmILXU6c0heW6IeW/SqDvoFYun8CyqvhJ57zrR2koG1s6Wyll8oh7AaTwOyp3WZTf2XwrQ8pAH
 wxU61wBWqDcYxct48A5PdfT+7/LUmHp/cKStiim2cMkx127oVtGa9sSLp1XJB6Q6XcmTxQ+Fzw1
 GsTE+QH/Rh/c5uxUYKd/rrr0WaDPQGRfIj6EbqgIlhtBw1D1tDGsdVbCmxW2LQdsowCMQdewKCG
 oBVkah30fDwIKC8yOqeti4bj5D6wfO8AjTKDcgI+E57bWSoP5oCoDzF1ovqmaV4SN3v5uSFvWMg
 l/4CIgZ7V5IlWycX2T+PqFmeSjPIZSqV9URI5sgVMQSQBePAuPUgHRo7OCQg3P+Y3SsIKNOM6EU
 kdlUf4n9dL36DpQ==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-26 21:29 +0000, Hungyu Lin wrote:
> iris_hfi_queue_read() only rejects a packet size of zero. For a size of
> 1 to 3 it copies less than the size field, returns success and leaves
> the read index where it was, because the index counts 32-bit words. The
> gen1 response handler drops such a packet as too small and reads the
> queue again, so it gets the same entry again and again and the interrupt
> thread does not return.
> 
> venus_read_queue() converts the size to words before it checks it for
> zero. Reject a size that is smaller than one word here as well.
> 
> Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_queue.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_queue.c b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
> index bf6db23b53e2..12a7fd0982c5 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_queue.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
> @@ -81,7 +81,7 @@ static int iris_hfi_queue_read(struct iris_iface_q_info *qinfo, void *packet)
>  		return -ENODATA;
>  
>  	packet_size = *read_ptr;
> -	if (!packet_size)
> +	if (packet_size < sizeof(u32))
>  		return -EINVAL;
>  
>  	new_read_idx = read_idx + packet_size;
> -- 
> 2.43.0
> 
> 

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
bod

