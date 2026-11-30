Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030490;
	b=WTdyFdLihEuF5zZMwABkKZMqVLRR/ZaVbTcyoz66YEmZRQnnxi+27GWkF8QaNWyQTzQr
	 piP/cqZ7S8flY3VqAYi4XbcmQvtvNj2XYvJCDgjJ12Mwwz17BZqSxBfreGlF1JRtF2H3N
	 uNEeacIlsjHIaFTMR+BSClqtBwJDWJVN+zn7v4sZW6a7Yl29mpdXE6qo9LJYOv2udBuV1
	 sV7vYmbTPXEQQZkin4GjEPbSkxLI5vL95+7mlC7Pzp9N5CG3Iqpmz7Rzcsh7tAghbtHW2
	 UX4DDLG/0OaEtk1UuA3d5nkA4t/Y8DKtlE5OFD5WWawSn1TkXMNmlZBLzDUZsq8ojIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PIL2BT/MQ2zhbdWocdZ8/fa4YasptX4VTZVlOio8juA=;
	b=QhpGznCLOvAnEx+4VkoMizToTWMs4zoVz3KrVi9rT2a31Xct6jAuTthOj/WSS+Ph9oiJ
	 U0Iy51pJCV0dimZyv0CLhHlvZJg2iApjBaYBfRmV+wyGlFC7vp/TruMwXrcdZWJ6x78rg
	 3nxIz2etz0Pxj+9m2KRiCNZ9XPt1tOXfQqXpI8qNv4LB3/aWkjAaYzfCM07EirThFrI+A
	 SmbsrnwZJkvOUeRGjTrPiUq5UTsxHH7LvlwqUmbzkHC/V6jl0N0Q+EuydVOUYgKD65NVS
	 9L1mK9yVK9x0bfvyojJrVH9rI06mk8KkE6jL83EiJ8q3D/42U2rqNO3x5PlJ9JmnIcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKNGQ5S5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGwjcB1r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C888606A327
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 09:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C888606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKNGQ5S5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGwjcB1r
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU8RdNU2138316
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 09:21:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PIL2BT/MQ2zhbdWocdZ8/fa4YasptX4VTZVlOio8juA=; b=NKNGQ5S5egnSb1aa
	EifKBOqOHb1Oegv24ZVIqp3Xuc1WD+RUWIaY3gycZNT+gB2Q1kjddV+hZyoB/5GX
	cXC005LoiF/SyVi8xq4+5siD81RF9l6nyqkQR/nLwxgaXIk48LytlnOUVAa7xJb7
	cl/MOoqc13UEigQ5j61S6iTQfWKbbQPvZYGq+ocFycE4GcybZYUMTWNPFWnqT6LI
	B0r0jnz+6X9QD9AA0q8TAEacnFvJyfhgvd372AraSDz0hYYWIaxWiNdmGTfyYTlZ
	IUFY/sKceW6l1p4GzPOgliCAbVeWkVDHCBG3yc0kgWfueZT7wb3/uqMuvTemRpFl
	dmwG7Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndr835-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 09:21:28 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a05a4396d2so8131547b3a.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 01:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796030488; x=1796635288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PIL2BT/MQ2zhbdWocdZ8/fa4YasptX4VTZVlOio8juA=;
        b=VGwjcB1ru0pDzmXokzmdHybqN0lVteg+JvQAsFNiw7fV4ruiFopSYKHh2EC84ZJKST
         9KZZm+i6JXsh/wayCaLT4UHIomYR6EAR/OjGGH4xU+vhEXMTO8mdPccV/VU3Mz7I5kZj
         Dd8AhLgLk2nXVhld5aae0/Cz7e6GaX8LmP6ahI/Oi6OOpiSzKVXnOwtMmPyyUeKF7gFK
         89m6vyHYgmoox/PqQg04IJfv0f2H+cmZiDZHMvtcbpYavqlTnOE/aN9aE56yVCDTUqjp
         Ci7SJ+z2lXS6x7/j7CDa/QdWSgaVlW61aIC+QN8Y+d6yVbCNZeSMadJF6udxe/HV2tw3
         4JPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030488; x=1796635288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PIL2BT/MQ2zhbdWocdZ8/fa4YasptX4VTZVlOio8juA=;
        b=DnKC5FFp7Dl4SdOBKCWeID4dxOCGnP7cF0qsYym5SCex594AgMLTULXHbLRkILL4ii
         YY39Ff5KZ29ZYilIh+ll1aI1Eo4xanQmZ1BqvTgASAZk8Gu0c5BefO88ki4kv2DgwCxv
         9/XS+FCEe42cVt0v4/2dLLNDMhhLrTEItzHTEpSaExWG+3qRQrYMCbAeCv6GlgqCFCSA
         PyOiQFNpdV+W+te6i22Sn+JpHxPTFzhGxdkXHCGaeGCIdLZr6KkuSNwu+Xw/bmRxBBdb
         HrFyPe8Rp0TLPcJ7VRY53urJ7FwAHbfbhmKLVBy1B1t9fU7smBHILvmeiNxRFnIJ9jaV
         Kf8w==
X-Forwarded-Encrypted: i=1; AL+hErEeSL4hNgBQRV64xbsbvOK1G5oeCRRHda4OMuy252ahSTbL7t9UAqdFX7NZJ3VAK6ndL+xle3WduBTvvQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+67ca6yNaWgr0nMHjNayWdM9XVextLUV+c6+wgAXVOMt+Cqnos
	kJW5uLC2rBf5qxVoQELhYX9+P/PSEKZKOPJiiLZ6d2bhErrva6NoOI8jIm1dr0CnplXOMqUKD0i
	NHhuNyFfYk9zPiOV0qeHdDdB0ZHvAfV4aRJc31R6IXqmVouqiwbJMtA3NMdZSDYLkKw==
X-Gm-Gg: AZFdTZc1mGQUWxMQTW/YoRU6ZKdhT+HnxcYTu3qbkTh/s0lZbujxlC5lufZYs7RZrXh
	Phbzhl5/TRjLBUwoWYTh0ZaxcRYF2X99FheBkT4ODzlhSPbnhWCFYTKgHTLJrnl6MghWEKlnBdE
	US9VHPRAxCEREOS+YsP5dI5/Elh0Tw3nO9jJReYdEidi/ZYXPSAWz50UmzjSvgd2qlS188cbilH
	1ANfl9gAH6J9CzEXa/K6/TjFmwBD5rm9TYVQttaMzqqTs/RNXwFNv1NhfFcHyD2x7H4iNCJHG5J
	+UqC0LepA3WPq4t5/1Ydf6MnQqjqmTer4A42ssiOOgkVDTGcneNJNbK7K0sGAldkXsUS33Q+j+M
	+65SEz+5RfDYLXvaaZC2DTMBbgeSd+yWRIQCDCXvpEiMRoewt21M3RlyV+pVIy6i+IexF1o7nmk
	pJhQ==
X-Received: by 2002:a05:6a00:14d6:b0:89e:71df:d6d5 with SMTP id d2e1a72fcca58-8c87bcbdc8emr30676733b3a.10.1796030487601;
        Mon, 30 Nov 2026 01:21:27 -0800 (PST)
X-Received: by 2002:a05:6a00:14d6:b0:89e:71df:d6d5 with SMTP id d2e1a72fcca58-8c87bcbdc8emr30676705b3a.10.1796030487061;
        Mon, 30 Nov 2026 01:21:27 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c228sm17192195b3a.10.2026.11.30.01.21.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:21:26 -0800 (PST)
Message-ID: <99ca06cc-7f3c-4791-91c7-3ac6105864e4@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:51:16 +0530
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
Subject: Re: [PATCH v4 13/25] accel/qda: Add the invocation ioctl and teardown
 on unplug
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, krzk@kernel.org, rob.clark@oss.qualcomm.com,
        jgg@ziepe.ca
Cc: lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com, Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>,
        Ekansh Gupta <ekangupt@qti.qualcomm.com>
References: <20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com>
 <20261102-v4-v4-13-88f2f24a5f0b@qti.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261102-v4-v4-13-88f2f24a5f0b@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d4018 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ilmPHFpW7W4Gngwq7DcA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: 7dJn1Y-lgoNQtM4twJfj_bjqx_sDm-Q4
X-Proofpoint-ORIG-GUID: 7dJn1Y-lgoNQtM4twJfj_bjqx_sDm-Q4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX1p2Z7mEOqlDA
 Ids3hpIL7DqtsK5Zt0mCsHejA59e0oXXuIjmBkWsaAiSWodLZXEDm55Ac7N8qaDTWCNNNRqTk1o
 k24rDo6RKAatPLKjq4dFGtIiImkxL0Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX2JTSC9zkWSKl
 oWzvPF4SlFksMEGjX327dnnw4E2e+4TjojBMAGaOlZYIVmZnML2noX0SKxLO8c7SErZNLoos0gq
 hI1Pg8bhQxdIFsmnw9IH2UdL/fAxFJFyR5/LER2/iQ/cfJKnk3KA0pzcJcTpsEggsJ/1NOPDxqx
 pbGhyNdS2zz51SvPyGNPEvXjHKrJ3XbrSdmtJE70ssGMz/qNFECoF4hMisdWu28cNVnT5UXLtSb
 6kcnFpjpWn5X1+iJkMAfFPwGRRfvuM6FxdgS3UvYw8mpxz/CalPqwRQTtM46OXfE6sCVXPA7eBV
 qisXKdIXVYorjoNm2asjHKRlkEXp1WetiTOP3ieXOSpqPeSvhxYFvYDCBNNkC3L3jkORhX6o4tZ
 m9OPihgAuy7JrukQqB88TbtZxtH+m/OtsM4PvMZItdu/KhbTXF0jKZ2C0R9SFyE4fK1+1+WUse8
 p/GXhj0OjAOYRiXIlWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300037

On 02-11-2026 03:51, Ekansh Gupta wrote:
> Tie the invocation pieces together behind an ioctl: allocate an
> invocation, take its arguments from user space, build the payload, send
> it to the DSP, wait, and act on the answer.
> 
> The wait is interruptible, so a DSP that never answers does not leave
> the caller unkillable. An interrupted caller drops its own reference and
> returns, but the invocation lives on, because the DSP still owns the
> payload buffer and may write into it. It is freed once the DSP answers
> or the transport goes away.
> 
> When the remote processor goes away, invocations may be waiting for
> answers that will never come. Those waiters are failed with -EPIPE
> and woken so they can release the buffers they hold. The flush runs
> after the device is unplugged, so the response handler is drained and
> the flush is the only thing completing invocations.
> 
> The flush drops the reference the send path took for the response. An
> invocation that has not been sent yet, or whose response has already
> been handled, does not hold that reference, so the flush can drop one
> that is not its own. Both windows are narrow but open exactly when the
> DSP crashes.
> 
> Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
> ---
>  drivers/accel/qda/qda_drv.c     |  1 +
>  drivers/accel/qda/qda_fastrpc.c | 67 +++++++++++++++++++++++++++++++++++++++++
>  drivers/accel/qda/qda_fastrpc.h |  2 ++
>  drivers/accel/qda/qda_ioctl.c   | 36 ++++++++++++++++++++++
>  drivers/accel/qda/qda_ioctl.h   |  1 +
>  drivers/accel/qda/qda_rpmsg.c   |  1 +
>  include/uapi/drm/qda_accel.h    |  3 ++
>  7 files changed, 111 insertions(+)
> 
> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index 99bd37fca438..7d44342d3f67 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c
> @@ -110,6 +110,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
>  	DRM_IOCTL_DEF_DRV(QDA_QUERY, qda_ioctl_query, 0),
>  	DRM_IOCTL_DEF_DRV(QDA_GEM_CREATE, qda_ioctl_gem_create, 0),
>  	DRM_IOCTL_DEF_DRV(QDA_GEM_MMAP_OFFSET, qda_ioctl_gem_mmap_offset, 0),
> +	DRM_IOCTL_DEF_DRV(QDA_REMOTE_INVOKE, qda_ioctl_invoke, 0),
>  };
>  
>  static const struct drm_driver qda_drm_driver = {
> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
> index 2971f2f9461f..3a1959e2c53e 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c
> @@ -10,6 +10,7 @@
>  #include "qda_drv.h"
>  #include "qda_fastrpc.h"
>  #include "qda_gem.h"
> +#include "qda_rpmsg.h"
>  
>  /*
>   * The caller owns the returned reference and must drop it with
> @@ -484,6 +485,72 @@ int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *
>  	return 0;
>  }
>  
> +/**
> + * qda_fastrpc_flush_pending() - Fail every invocation still in flight
> + * @qdev: Device whose invocations should be failed
> + *
> + * The DSP has gone away and will never answer, so stand in for the response
> + * handler: wake each waiter with an error and drop the reference the send
> + * path took for that handler. Each waiter then tears its invocation down,
> + * releasing the buffers it holds.
> + *
> + * Must run after drm_dev_unplug() has drained the response handler, so this
> + * is the only path completing an invocation.
> + */
> +void qda_fastrpc_flush_pending(struct qda_dev *qdev)
> +{
> +	struct qda_fastrpc_invoke_ctx *ctx;
> +	unsigned long idx;
> +
> +	xa_for_each(&qdev->ctx_xa, idx, ctx) {
> +		ctx->retval = -EPIPE;
> +		complete(&ctx->work);
> +		kref_put(&ctx->refcount, qda_fastrpc_context_free);
> +	}
> +}
Our internal security review flagged a lifetime problem with
qda_fastrpc_flush_pending().

qda_fastrpc_context_alloc() inserts the ctx into ctx_xa with refcount 1,
owned by the caller, before any message is sent. The extra reference for
the response handler is only taken later in qda_rpmsg_send_msg().
qda_fastrpc_flush_pending() walks ctx_xa and does an unconditional
kref_put() on every entry. If it runs while an invocation is still being
prepared, after a failed send, or after qda_rpmsg_cb() has queued
put_work, it drops a reference nobody took for it. That frees a ctx
still in use by the ioctl (UAF) and underflows or double-puts later.

xa_for_each() here, and xa_load() in qda_rpmsg_cb(), also use the ctx
without a reference or lock, so a concurrent free is not excluded.

The trigger is any rpmsg removal (DSP crash, SSR, remoteproc stop or
unbind) racing an in-flight ioctl.

I plan to fix this in v5.

> +
> +/**
> + * qda_fastrpc_invoke_common() - Shared tail of a FastRPC invocation
> + * @qdev: Device to invoke on
> + * @ctx: Invocation whose arguments are already prepared
> + *
> + * Packs the invocation into a message, sends it, waits for the DSP, and acts
> + * on the answer. Common to the accel UAPI and the legacy shim, once each has
> + * prepared ctx->args and ctx->gem_objs by its own means.
> + *
> + * Return: 0 on success, negative error code on failure
> + */
> +int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx)
> +{
> +	struct qda_msg msg = {};
> +	int err;
> +
> +	err = qda_fastrpc_invoke_pack(ctx, &msg);
> +	if (err)
> +		return err;
> +
> +	err = qda_rpmsg_send_msg(qdev, &msg);
> +	if (err)
> +		return err;
> +
> +	err = qda_rpmsg_wait_for_rsp(ctx);
> +	if (err)
> +		return err;
> +
> +	/* Ensure the results written by the DSP are visible before reading */
> +	dma_rmb();
> +
> +	err = ctx->retval;
> +	if (err) {
> +		drm_dbg_driver(&qdev->drm_dev, "DSP returned status %d\n", ctx->retval);
> +		return err;
> +	}
> +
> +	qda_fastrpc_cleanup_handlelist(ctx);
> +
> +	return 0;
> +}
> +
>  /*
>   * INVOKE_DYNAMIC: the argument descriptors are supplied by user space, which
>   * is also responsible for having imported every buffer to a GEM handle.
> diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
> index 8440efc21b77..61f80c64e6d2 100644
> --- a/drivers/accel/qda/qda_fastrpc.h
> +++ b/drivers/accel/qda/qda_fastrpc.h
> @@ -205,5 +205,7 @@ void qda_session_msg_buf_pool_destroy(struct qda_session *session);
>  int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
>  			     struct qda_session *session, void *argp);
>  int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *msg);
> +int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx);
> +void qda_fastrpc_flush_pending(struct qda_dev *qdev);
>  
>  #endif /* __QDA_FASTRPC_H__ */
> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index b11743ab791e..e9f4151e344a 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c
> @@ -6,6 +6,7 @@
>  #include <drm/drm_gem.h>
>  #include <drm/qda_accel.h>
>  #include "qda_drv.h"
> +#include "qda_fastrpc.h"
>  #include "qda_gem.h"
>  #include "qda_ioctl.h"
>  
> @@ -73,3 +74,38 @@ int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_fil
>  
>  	return drm_gem_dumb_map_offset(file_priv, dev, args->handle, &args->offset);
>  }
> +
> +static int qda_fastrpc_invoke(void *data, struct qda_session *session)
> +{
> +	struct qda_dev *qdev = session->qda_dev;
> +	struct qda_fastrpc_invoke_ctx *ctx;
> +	int err;
> +
> +	ctx = qda_fastrpc_context_alloc(qdev);
> +	if (IS_ERR(ctx))
> +		return PTR_ERR(ctx);
> +
> +	err = qda_fastrpc_prepare_args(ctx, session, data);
> +	if (err)
> +		goto out_put;
> +
> +	err = qda_fastrpc_invoke_common(qdev, ctx);
> +
> +out_put:
> +	kref_put(&ctx->refcount, qda_fastrpc_context_free);
> +
> +	return err;
> +}
> +
> +/**
> + * qda_ioctl_invoke() - Run a method on the DSP
> + * @dev: DRM device structure
> + * @data: User-space data (struct drm_qda_invoke_args)
> + * @file_priv: DRM file private data
> + *
> + * Return: 0 on success, negative error code on failure
> + */
> +int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv)
> +{
> +	return qda_fastrpc_invoke(data, file_priv->driver_priv);
> +}
> diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
> index d1cbbfb6d965..3bb9cfd98370 100644
> --- a/drivers/accel/qda/qda_ioctl.h
> +++ b/drivers/accel/qda/qda_ioctl.h
> @@ -11,5 +11,6 @@
>  int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_priv);
>  int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
>  int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv);
> +int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv);
>  
>  #endif /* __QDA_IOCTL_H__ */
> diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
> index 43b56ab3f012..7e58df3eb2e1 100644
> --- a/drivers/accel/qda/qda_rpmsg.c
> +++ b/drivers/accel/qda/qda_rpmsg.c
> @@ -160,6 +160,7 @@ static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
>  	 */
>  	drm_dev_unplug(&qdev->drm_dev);
>  	qdev->rpdev = NULL;
> +	qda_fastrpc_flush_pending(qdev);
>  	qda_cb_unpopulate(qdev);
>  	qda_deinit_device(qdev);
>  }
> diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
> index 6d81f0ef47b6..c21bc5b2446c 100644
> --- a/include/uapi/drm/qda_accel.h
> +++ b/include/uapi/drm/qda_accel.h
> @@ -15,6 +15,7 @@ extern "C" {
>  #define DRM_QDA_QUERY			0x00
>  #define DRM_QDA_GEM_CREATE		0x01
>  #define DRM_QDA_GEM_MMAP_OFFSET		0x02
> +#define DRM_QDA_REMOTE_INVOKE		0x03
>  
>  #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
>  					 struct drm_qda_query)
> @@ -22,6 +23,8 @@ extern "C" {
>  					 struct drm_qda_gem_create)
>  #define DRM_IOCTL_QDA_GEM_MMAP_OFFSET	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_GEM_MMAP_OFFSET, \
>  					 struct drm_qda_gem_mmap_offset)
> +#define DRM_IOCTL_QDA_REMOTE_INVOKE	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_INVOKE, \
> +					 struct drm_qda_invoke_args)
>  
>  /* Query type definitions for drm_qda_query */
>  #define QDA_QUERY_DSP_NAME		1
> 

