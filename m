Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534531;
	b=LCNnQHkopI+eKeEqFY6KAwhRRVW1tDChIqtsDqs1GNQ+CGsFhldENvBZWD4bL+TS3/73
	 sAT3cFF8UT6hgfkormovpEXXIKlN0G10BgUbwhJLYRhgmcIzsr/H79TbbPdDKtQGR9bbP
	 9+RAwasfwlEiyoGS7NrjOvZiK0hITikFY4bEN5jSwn6UC16a9igfm5WhRF/Lcg846cAEc
	 J/PDAS/9lHUfU8Wv8nQjNbH252l0jtrHjjoTWDXqThBrO4y0WVUUNb6ZbUS6IaCQaWosX
	 JgK1JZwOspZFpR7MYBaF442D+irmOsY0rcvmhWOJ1Oq3MkjPj+7y8CiFTu39V3xcZ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pAAe4KdvW+aJOtfrEncqK7nPjfpAy/bAj3mywPZhX10=;
	b=lndNEQ/YqtQvcztj/ilhpILrf+yUyzRO+ecFyAfzh3Mhwpx3Zzb1qoDGmYcmFFTLlOK0
	 //4JliiG09ty5OutSaOtvrB9eKWtXApLzcRcF7Ewnmw1IzexxPkwHpc3szPMfqCLBwKl0
	 P0PS1awOzDSE5qT9tHdpvRBW5jhdpnRjBXNpIeE0QQtESDJQnWIiE7j+gsM+WOfC5WxHO
	 3//AMyq3Usgu3oz1VbAeFHMokxwOAnOfIYocL3Iuv+0rSznbxiY8L1S7q8fpNSIuJVwHg
	 OTB0MME7oqZ5D7g2MJv701M3pCPKn4pfSHTP5RJwnxqUVAUv32Fwc6HNmSONWKG/Yww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GkLYyDZw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eR6jqXEu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDBB606A32D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FDBB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GkLYyDZw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eR6jqXEu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8OLG3696384
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:08:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=pAAe4KdvW+a
	JOtfrEncqK7nPjfpAy/bAj3mywPZhX10=; b=GkLYyDZwql+obCGziVzibAsgzaN
	0lJhQaV37X/EgRvvN7ht+wQWYdtgEMbH/cJiGsv8Tqv28oXK4ZP+nW4ZMOEABFn6
	9aXNhyG0m9tDYs2EqUc66tKdw1XGEo02imPPe/i/BWOrJv4vp0rZytXPWjM8Zic6
	qEmrElILABErXBLQwlKC7wCxh0LiW6NJzRVf0AzoSDUUV3KiHJ7yM8XPScWwdkaE
	it6q/YE3pggsw2xfP4vQA1PCdHDBv4vlvadCbjAr9GbaLamu4qIK2f5Xi4lem271
	K0ZsEoBQCqSrKrlw8zZCUHHI3CZ41uikiz2giw1ScuLLEGQFvGQSu4qijiQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjws8rf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:08:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f08491d837so7591735ad.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 11:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797534529; x=1798139329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pAAe4KdvW+aJOtfrEncqK7nPjfpAy/bAj3mywPZhX10=;
        b=eR6jqXEuxgtmZf4x6RlTVENATjPCXI411IhjOYVOwnWAaakFGtVTOFvMhsDtgAqYsp
         wN3p8gKTkUleBFxTErtTttncKQIcObVYzX9yCfMOSVXaOvFyGfqXtQ8pCgmUD73Qf91N
         KIvQXetSy4BDZ0dhddt5IuwC0DRlqlnfZ3UrjXjYvunvsH7/oTQrYvZEtPr3pmPxFRSv
         wqtniktVeFmDr4E/kmzHcrclYvQM3qTAR6lwXkxi9ipcHBmqwUSFn+otmUNJM/St2Z7V
         0ooyXAjymPMi4YPrnwhH5m0WvOGIgObb7HG8AONvsCblgZGz6KH8oLnXqbhkjJ2Coy6s
         US0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534529; x=1798139329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pAAe4KdvW+aJOtfrEncqK7nPjfpAy/bAj3mywPZhX10=;
        b=FKxyCwRzzF1LPIwqrYsk+i+SvJX8gwXgI03lMRyxtHkgG+tCq7YRvK1C89FpWcU8/7
         JqzGsP/CvSh9ZbpwbSJsCVtGP3oUdlHr2lyDtLgdVVfoGk+0NEqUgYzEcXLCRYp7Q93O
         xUsNMuHZIh3vX1I9iIGrXN+rWn2zVxHsbX42Tq7c2Oq8fEWMmgGnWj4jFi8oTph88NNa
         hbJh+Y6sKM/5DaJDlHURv8/otOd6xGBAE7p7WnEeh93YXHK+lO8BKIgeN8oAyrbkVOX2
         jzxjBYydTZ39mUd67TqKq8k9dmC82LCUlaDQvzH91IYrqjaaNMuUEZvhTltD0SBbKTB1
         uTKg==
X-Forwarded-Encrypted: i=1; AL+hErFGT961VRgkyDJEIXCBLbZDnQWHj+14sibCxnGisfYnjSHZNOX9XmBkN4hgdiPsy4M/041FFfjh3DjT+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjdUMaHQXxEWLbS6hkTA1Vc+lcCHJCcNDk+7B08kk1lIMGEftO
	aeKbt24NSV7CI7pJKOineYZuUieBiQbpIf57fT9rmhU9u+T3fv+gXtJ18mr/mZrSJCud/iWDW80
	pITIFZ2lh3dzwpiGON70HE5rFGy7jTegu3PkpcClqK24qYo7QMByyGHRpWgtLc7tAAw==
X-Gm-Gg: AZFdTZc5blx3zr++zDxsFonDpXkLlIfCTkZ21byYcCCoYU/eyQY65n6Iy0E395pwDH1
	xF5STxz65vPnH8VnxDeXanZaApakq0ut2BHkl2XZ49XJPHL40w6VJkQ/hQeMGvw6rWbTCLu+mqu
	xTg+PMcWN+s36VtoYBZyXIFqInr8+uOmzPLYO534ENUdUz8+0Xa//RD8ZkdnFyqRzYmYhkVWBAV
	0Q6yvr/gmIaBjIiw76FdP43yCpE//3bGpDNUNBb/IFuJrC8y2eIvjyqWR+WUT+R6iP0rwvP7Sij
	zIa+cg+4sYqBVTMTaqr6VjoSHbC+R0g3cAcRV7qAsqnu1+MQg32uve20pJBGr8vZ0UPzfczVd1+
	NwuCIuCakKJm2H6w6GQRz+52WvbEmsCJXbE+a/YMf4u/4ez8Daw0/RdFiyVJMaOQ4+ZPZKoEX34
	PbOi5hTMOxpUFwlA==
X-Received: by 2002:a17:902:f684:b0:2f5:63ca:fd84 with SMTP id d9443c01a7336-2f563cafe22mr7413125ad.18.1797534527126;
        Thu, 17 Dec 2026 11:08:47 -0800 (PST)
X-Received: by 2002:a17:902:f684:b0:2f5:63ca:fd84 with SMTP id d9443c01a7336-2f563cafe22mr7412695ad.18.1797534526060;
        Thu, 17 Dec 2026 11:08:46 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2de20sm81970805ad.24.2026.12.17.11.08.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:08:45 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/36] media: qcom: Add Qualcomm Glymur AV1 encoder (AV1E) driver
Date: Fri, 18 Dec 2026 00:38:19 +0530
Message-ID: <20261217190819.2495914-1-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NiBTYWx0ZWRfX/z0TvhpEJn7D
 xRNnxD6SGIJm1aZASSzYIt38hotOT6hhsfnwvzlUmD/dlyrKbqjX9aBZfQacqN9BUmgtP6qrsrT
 tMirD+YkQ3IyUQpqJI8wjxmUtDobgh0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NiBTYWx0ZWRfX9tW2i+oZjKQX
 bid6QyE6aEIs4cN9VVfsFtYNAGr2KNSTRu7Q/jYFkqbRl+h5ppv6NnLKD8dYdGHcX36o1ZbxCpI
 iQyuQpjbUSvqQsVTsx5NqFtvDKPfVMJ5DjjZd9ohlJUjb5s59UDVRfKvi+lyyleR8arYy0LH1+c
 7xOJ0n2kOGBTy64QDQvCv9+KOKr53PqiGozOjVtpRZBtudp02bdjXaPDLI1GQ+wi9i4ZHwVw73q
 7cW7MvbGT48NqdfGkDX8UJqJebHg6wPblqwVR433Xf/OwAzdIvEHuwco7udrFpWjz5vCZoI+H5M
 pqMBFslUOTBo3Sy7ES7/X/96xdsbMqaiOnG9VEC3aPBXJZxOG3y/ti5fiOUEaYLYzlU4L1AVJV+
 YIkLvPEr1ComgLnkyoYFHyWTmXlXiIXue6HHN+6BsV2BJQb/P9AXr/SqKYi9oCC6Vm2tAaGzXhF
 YHdAGCAwgihGH9OsBTg==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b243341 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=vmFEsikqjUpz-pNyP1YA:9
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: qmzZ9fWfm4If50ca1Qwbtmtp2R6X4K2a
X-Proofpoint-ORIG-GUID: qmzZ9fWfm4If50ca1Qwbtmtp2R6X4K2a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170076

The full device log for the cover letter, from the Glymur CRD. The
progress characters that v4l2-ctl prints for each buffer are removed,
as are a few steps that only prepare the test files or repeat an
earlier check. Everything else is as printed.

$ chmod +x /root/test/bin/* /root/test/tools/*.sh; export PATH=/root/test/bin:$PATH; for b in v4l2-ctl v4l2-compliance dav1d av1e_psnr gst-launch-1.0; do echo "$b: $(command -v $b)"; done; v4l2-ctl --version; dav1d --version
v4l2-ctl: /root/test/bin/v4l2-ctl
v4l2-compliance: /root/test/bin/v4l2-compliance
dav1d: /root/test/bin/dav1d
av1e_psnr: /root/test/bin/av1e_psnr
gst-launch-1.0: /bin/gst-launch-1.0
v4l2-ctl 1.33.0
1.5.4-0-g54706fc

$ uname -r; modinfo -n qcom_av1e
7.3.0-rc6-gc7896917e523-p38
/lib/modules/7.3.0-rc6-gc7896917e523-p38/kernel/drivers/media/platform/qcom/av1e/qcom-av1e.ko

$ dmesg | grep -i av1e
[    8.367049] qcom-av1e 15200000.video-codec: fw version 0x59578 product 0x5/0x0 conf feature 0x2000 date 0x1348941 rev 0x3fb31 type 0x0
[    8.367513] qcom-av1e 15200000.video-codec: AV1E core initialised, HFI host 0x30000 engine 0x30000
[ 1662.303495] qcom-av1e 15200000.video-codec: ending 1 streaming session(s) for system sleep
[ 1668.359875] qcom-av1e 15200000.video-codec: fw version 0x59578 product 0x5/0x0 conf feature 0x2000 date 0x1348941 rev 0x3fb31 type 0x0
[ 1668.360116] qcom-av1e 15200000.video-codec: AV1E core initialised, HFI host 0x30000 engine 0x30000
[ 1668.720006] qcom-av1e 15200000.video-codec: fw version 0x59578 product 0x5/0x0 conf feature 0x2000 date 0x1348941 rev 0x3fb31 type 0x0
[ 1668.720237] qcom-av1e 15200000.video-codec: AV1E core initialised, HFI host 0x30000 engine 0x30000
[ 1668.828548] qcom-av1e 15200000.video-codec: FW_MSG:<0x39:0x4>: [s_vcpu_init] QTABLE  address 0xfff80000
[ 1668.828558] qcom-av1e 15200000.video-codec: FW_MSG:<0x61:0x4>: [s_vcpu_init] CMD_QUE address 0xfff80140 rd_idx    0 wr_idx    0 que_size 131072
[ 1668.828564] qcom-av1e 15200000.video-codec: FW_MSG:<0x61:0x4>: [s_vcpu_init] MSG_QUE address 0xfffa0140 rd_idx    0 wr_idx    0 que_size 131072
[ 1668.828568] qcom-av1e 15200000.video-codec: FW_MSG:<0x61:0x4>: [s_vcpu_init] DBG_QUE address 0xfffc0140 rd_idx    0 wr_idx  251 que_size 131072
[ 1668.828573] qcom-av1e 15200000.video-codec: FW_MSG:<0x48:0x1>: [FW::IN::s_excute_cmd_queue()] packet_type : 0x01000005
[ 1668.963217] qcom-av1e 15200000.video-codec: FW_MSG:<0x48:0x1>: [FW::IN::s_excute_cmd_queue()] packet_type : 0x01000006
[ 1669.124030] qcom-av1e 15200000.video-codec: fw version 0x59578 product 0x5/0x0 conf feature 0x2000 date 0x1348941 rev 0x3fb31 type 0x0
[ 1669.124263] qcom-av1e 15200000.video-codec: AV1E core initialised, HFI host 0x30000 engine 0x30000
[ 1669.231199] qcom-av1e 15200000.video-codec: FW_MSG:<0x39:0x4>: [s_vcpu_init] QTABLE  address 0xfff80000
[ 1669.231204] qcom-av1e 15200000.video-codec: FW_MSG:<0x61:0x4>: [s_vcpu_init] CMD_QUE address 0xfff80140 rd_idx    0 wr_idx    0 que_size 131072
[ 1669.231209] qcom-av1e 15200000.video-codec: FW_MSG:<0x61:0x4>: [s_vcpu_init] MSG_QUE address 0xfffa0140 rd_idx    0 wr_idx    0 que_size 131072
[ 1669.231213] qcom-av1e 15200000.video-codec: FW_MSG:<0x61:0x4>: [s_vcpu_init] DBG_QUE address 0xfffc0140 rd_idx    0 wr_idx  251 que_size 131072
[ 1669.231216] qcom-av1e 15200000.video-codec: FW_MSG:<0x48:0x1>: [FW::IN::s_excute_cmd_queue()] packet_type : 0x01000005
[ 1669.399468] qcom-av1e 15200000.video-codec: FW_MSG:<0x48:0x1>: [FW::IN::s_excute_cmd_queue()] packet_type : 0x01000006
[ 1669.510805] qcom-av1e 15200000.video-codec: fw version 0x59578 product 0x5/0x0 conf feature 0x2000 date 0x1348941 rev 0x3fb31 type 0x0
[ 1669.511030] qcom-av1e 15200000.video-codec: AV1E core initialised, HFI host 0x30000 engine 0x30000
[ 1669.636848] qcom-av1e 15200000.video-codec: fw version 0x59578 product 0x5/0x0 conf feature 0x2000 date 0x1348941 rev 0x3fb31 type 0x0
[ 1669.637095] qcom-av1e 15200000.video-codec: AV1E core initialised, HFI host 0x30000 engine 0x30000
[ 1675.898889] qcom-av1e 15200000.video-codec: fw version 0x59578 product 0x5/0x0 conf feature 0x2000 date 0x1348941 rev 0x3fb31 type 0x0
[ 1675.899118] qcom-av1e 15200000.video-codec: AV1E core initialised, HFI host 0x30000 engine 0x30000

$ v4l2-ctl --list-devices
Iris Decoder (plat:aa00000.video-codec:dec):
        /dev/video1

Iris Encoder (plat:aa00000.video-codec:enc):
        /dev/video2

Qualcomm AV1 encoder (platform:15200000.video-codec):
        /dev/video0

vivid (platform:vivid-000):
        /dev/video3
        /dev/video4
        /dev/video5
        /dev/video6
        /dev/radio0
        /dev/radio1
        /dev/vbi0
        /dev/vbi1
        /dev/swradio0
        /dev/v4l-touch0
        /dev/media0

$ v4l2-ctl -d /dev/video0 --all
Driver Info:
        Driver name      : qcom-av1e
        Card type        : Qualcomm AV1 encoder
        Bus info         : platform:15200000.video-codec
        Driver version   : 7.3.0
        Capabilities     : 0x84204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
                Device Capabilities
        Device Caps      : 0x04204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
Priority: 2
Format Video Capture Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'AV01' (AV1 OBU Stream)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 0
           Size Image     : 741376
Format Video Output Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'NV12' (Y/UV 4:2:0)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 1280
           Size Image     : 1474560
Selection Video Output: crop, Left 0, Top 0, Width 1280, Height 768, Flags:
Selection Video Output: crop_default, Left 0, Top 0, Width 1280, Height 768, Flags:
Selection Video Output: crop_bounds, Left 0, Top 0, Width 1280, Height 768, Flags:

User Controls

   min_number_of_output_buffers 0x00980928 (int)    : min=1 max=1 step=1 default=1 value=1 flags=read-only, has-min-max

Codec Controls

                 video_b_frames 0x009909ca (int)    : min=0 max=0 step=1 default=0 value=0 flags=update, has-min-max
                 video_gop_size 0x009909cb (int)    : min=1 max=2147483647 step=1 default=60 value=60 flags=has-min-max
             video_bitrate_mode 0x009909ce (menu)   : min=0 max=1 default=0 value=0 (Variable Bitrate) flags=update, has-min-max
                                0: Variable Bitrate
                                1: Constant Bitrate
                  video_bitrate 0x009909cf (int)    : min=1 max=160000000 step=1 default=10000000 value=10000000 flags=has-min-max
             video_peak_bitrate 0x009909d0 (int)    : min=1 max=160000000 step=1 default=20000000 value=20000000 flags=has-min-max
                force_key_frame 0x009909e5 (button) : value=0 flags=write-only, execute-on-write
                    av1_profile 0x00990b8f (menu)   : min=0 max=0 default=0 value=0 (Main) flags=has-min-max
                                0: Main
                      av1_level 0x00990b90 (menu)   : min=0 max=13 default=13 value=13 (5.1) flags=has-min-max
                                0: 2.0
                                1: 2.1
                                2: 2.2
                                3: 2.3
                                4: 3.0
                                5: 3.1
                                6: 3.2
                                7: 3.3
                                8: 4.0
                                9: 4.1
                                10: 4.2
                                11: 4.3
                                12: 5.0
                                13: 5.1

$ v4l2-ctl -d /dev/video0 --list-ctrls-menus

User Controls

   min_number_of_output_buffers 0x00980928 (int)    : min=1 max=1 step=1 default=1 value=1 flags=read-only, has-min-max

Codec Controls

                 video_b_frames 0x009909ca (int)    : min=0 max=0 step=1 default=0 value=0 flags=update, has-min-max
                 video_gop_size 0x009909cb (int)    : min=1 max=2147483647 step=1 default=60 value=60 flags=has-min-max
             video_bitrate_mode 0x009909ce (menu)   : min=0 max=1 default=0 value=0 (Variable Bitrate) flags=update, has-min-max
                                0: Variable Bitrate
                                1: Constant Bitrate
                  video_bitrate 0x009909cf (int)    : min=1 max=160000000 step=1 default=10000000 value=10000000 flags=has-min-max
             video_peak_bitrate 0x009909d0 (int)    : min=1 max=160000000 step=1 default=20000000 value=20000000 flags=has-min-max
                force_key_frame 0x009909e5 (button) : value=0 flags=write-only, execute-on-write
                    av1_profile 0x00990b8f (menu)   : min=0 max=0 default=0 value=0 (Main) flags=has-min-max
                                0: Main
                      av1_level 0x00990b90 (menu)   : min=0 max=13 default=13 value=13 (5.1) flags=has-min-max
                                0: 2.0
                                1: 2.1
                                2: 2.2
                                3: 2.3
                                4: 3.0
                                5: 3.1
                                6: 3.2
                                7: 3.3
                                8: 4.0
                                9: 4.1
                                10: 4.2
                                11: 4.3
                                12: 5.0
                                13: 5.1

$ v4l2-ctl -d /dev/video0 --list-framesizes=NV12
ioctl: VIDIOC_ENUM_FRAMESIZES
        Size: Stepwise 256x128 - 8192x4608 with step 2/2

$ v4l2-compliance --version
v4l2-compliance 1.33.0, 64 bits, 64-bit time_t

$ v4l2-compliance -d /dev/video0
v4l2-compliance 1.33.0, 64 bits, 64-bit time_t

Compliance test for qcom-av1e device /dev/video0:

Driver Info:
        Driver name      : qcom-av1e
        Card type        : Qualcomm AV1 encoder
        Bus info         : platform:15200000.video-codec
        Driver version   : 7.3.0
        Capabilities     : 0x84204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
                Device Capabilities
        Device Caps      : 0x04204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
        Detected Stateful Encoder

Required ioctls:
        test VIDIOC_QUERYCAP: OK
        test invalid ioctls: OK

Allow for multiple opens:
        test second /dev/video0 open: OK
        test VIDIOC_QUERYCAP: OK
        test VIDIOC_G/S_PRIORITY: OK
        test for unlimited opens: OK

Debug ioctls:
        test VIDIOC_DBG_G/S_REGISTER: OK (Not Supported)
        test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
        test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
        test VIDIOC_ENUMAUDIO: OK (Not Supported)
        test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDIO: OK (Not Supported)
        Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
        test VIDIOC_G/S_MODULATOR: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_ENUMAUDOUT: OK (Not Supported)
        test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDOUT: OK (Not Supported)
        Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
        test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
        test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
        test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
        test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
        test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
        test VIDIOC_QUERYCTRL: OK
        test VIDIOC_G/S_CTRL: OK
        test VIDIOC_G/S/TRY_EXT_CTRLS: OK
        test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
        test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
        Standard Controls: 11 Private Controls: 0

Format ioctls:
        test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
        test VIDIOC_G/S_PARM: OK
        test VIDIOC_G_FBUF: OK (Not Supported)
        test VIDIOC_G_FMT: OK
        test VIDIOC_TRY_FMT: OK
        test VIDIOC_S_FMT: OK
        test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
        test Cropping: OK
        test Composing: OK (Not Supported)
        test Scaling: OK (Not Supported)

Codec ioctls:
        test VIDIOC_(TRY_)ENCODER_CMD: OK
        test VIDIOC_G_ENC_INDEX: OK (Not Supported)
        test VIDIOC_(TRY_)DECODER_CMD: OK (Not Supported)

Buffer ioctls:
        test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
        test CREATE_BUFS maximum buffers: OK
        test VIDIOC_REMOVE_BUFS: OK
        test VIDIOC_EXPBUF: OK
        test Requests: OK (Not Supported)
        test blocking wait: OK

Total for qcom-av1e device /dev/video0: 48, Succeeded: 48, Failed: 0, Warnings: 0

$ v4l2-compliance -d /dev/video0 -s
v4l2-compliance 1.33.0, 64 bits, 64-bit time_t

Compliance test for qcom-av1e device /dev/video0:

Driver Info:
        Driver name      : qcom-av1e
        Card type        : Qualcomm AV1 encoder
        Bus info         : platform:15200000.video-codec
        Driver version   : 7.3.0
        Capabilities     : 0x84204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
                Device Capabilities
        Device Caps      : 0x04204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
        Detected Stateful Encoder

Required ioctls:
        test VIDIOC_QUERYCAP: OK
        test invalid ioctls: OK

Allow for multiple opens:
        test second /dev/video0 open: OK
        test VIDIOC_QUERYCAP: OK
        test VIDIOC_G/S_PRIORITY: OK
        test for unlimited opens: OK

Debug ioctls:
        test VIDIOC_DBG_G/S_REGISTER: OK (Not Supported)
        test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
        test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
        test VIDIOC_ENUMAUDIO: OK (Not Supported)
        test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDIO: OK (Not Supported)
        Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
        test VIDIOC_G/S_MODULATOR: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_ENUMAUDOUT: OK (Not Supported)
        test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDOUT: OK (Not Supported)
        Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
        test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
        test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
        test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
        test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
        test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
        test VIDIOC_QUERYCTRL: OK
        test VIDIOC_G/S_CTRL: OK
        test VIDIOC_G/S/TRY_EXT_CTRLS: OK
        test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
        test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
        Standard Controls: 11 Private Controls: 0

Format ioctls:
        test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
        test VIDIOC_G/S_PARM: OK
        test VIDIOC_G_FBUF: OK (Not Supported)
        test VIDIOC_G_FMT: OK
        test VIDIOC_TRY_FMT: OK
        test VIDIOC_S_FMT: OK
        test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
        test Cropping: OK
        test Composing: OK (Not Supported)
        test Scaling: OK (Not Supported)

Codec ioctls:
        test VIDIOC_(TRY_)ENCODER_CMD: OK
        test VIDIOC_G_ENC_INDEX: OK (Not Supported)
        test VIDIOC_(TRY_)DECODER_CMD: OK (Not Supported)

Buffer ioctls:
        test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
        test CREATE_BUFS maximum buffers: OK
        test VIDIOC_REMOVE_BUFS: OK
        test VIDIOC_EXPBUF: OK
        test Requests: OK (Not Supported)
        test blocking wait: OK

Test input 0:

Streaming ioctls:
        test read/write: OK (Not Supported)
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (select, REQBUFS): OK
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (epoll, REQBUFS): OK
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (select, CREATE_BUFS): OK
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (epoll, CREATE_BUFS): OK
        test USERPTR (select): OK (Not Supported)
        test DMABUF: Cannot test, specify --expbuf-device

Total for qcom-av1e device /dev/video0: 54, Succeeded: 54, Failed: 0, Warnings: 0

$ v4l2-compliance -d /dev/video0 -s --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv
v4l2-compliance 1.33.0, 64 bits, 64-bit time_t

Compliance test for qcom-av1e device /dev/video0:

Driver Info:
        Driver name      : qcom-av1e
        Card type        : Qualcomm AV1 encoder
        Bus info         : platform:15200000.video-codec
        Driver version   : 7.3.0
        Capabilities     : 0x84204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
                Device Capabilities
        Device Caps      : 0x04204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
        Detected Stateful Encoder

Required ioctls:
        test VIDIOC_QUERYCAP: OK
        test invalid ioctls: OK

Allow for multiple opens:
        test second /dev/video0 open: OK
        test VIDIOC_QUERYCAP: OK
        test VIDIOC_G/S_PRIORITY: OK
        test for unlimited opens: OK

Debug ioctls:
        test VIDIOC_DBG_G/S_REGISTER: OK (Not Supported)
        test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
        test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
        test VIDIOC_ENUMAUDIO: OK (Not Supported)
        test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDIO: OK (Not Supported)
        Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
        test VIDIOC_G/S_MODULATOR: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_ENUMAUDOUT: OK (Not Supported)
        test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDOUT: OK (Not Supported)
        Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
        test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
        test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
        test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
        test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
        test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
        test VIDIOC_QUERYCTRL: OK
        test VIDIOC_G/S_CTRL: OK
        test VIDIOC_G/S/TRY_EXT_CTRLS: OK
        test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
        test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
        Standard Controls: 11 Private Controls: 0

Format ioctls:
        test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
        test VIDIOC_G/S_PARM: OK
        test VIDIOC_G_FBUF: OK (Not Supported)
        test VIDIOC_G_FMT: OK
        test VIDIOC_TRY_FMT: OK
        test VIDIOC_S_FMT: OK
        test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
        test Cropping: OK
        test Composing: OK (Not Supported)
        test Scaling: OK (Not Supported)

Codec ioctls:
        test VIDIOC_(TRY_)ENCODER_CMD: OK
        test VIDIOC_G_ENC_INDEX: OK (Not Supported)
        test VIDIOC_(TRY_)DECODER_CMD: OK (Not Supported)

Buffer ioctls:
        test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
        test CREATE_BUFS maximum buffers: OK
        test VIDIOC_REMOVE_BUFS: OK
        test VIDIOC_EXPBUF: OK
        test Requests: OK (Not Supported)
        test blocking wait: OK

Test input 0:

Streaming ioctls:
        test read/write: OK (Not Supported)
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (select, REQBUFS): OK
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (epoll, REQBUFS): OK
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (select, CREATE_BUFS): OK
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (epoll, CREATE_BUFS): OK
        test USERPTR (select): OK (Not Supported)
        test DMABUF: Cannot test, specify --expbuf-device

Total for qcom-av1e device /dev/video0: 54, Succeeded: 54, Failed: 0, Warnings: 0

$ [ -d /sys/module/vivid ] || modprobe vivid multiplanar=2; sleep 1; cut -d, -f1 /sys/module/vivid/parameters/multiplanar; cat /sys/class/video4linux/video0/name /sys/class/video4linux/video3/name
2
qcom-av1e-encoder
vivid-000-vid-cap

$ v4l2-ctl -d /dev/video3 -v width=1920,height=1080,pixelformat=YUYV

$ v4l2-compliance -d /dev/video0 -s --expbuf-device=/dev/video3
v4l2-compliance 1.33.0, 64 bits, 64-bit time_t

Compliance test for qcom-av1e device /dev/video0:

Driver Info:
        Driver name      : qcom-av1e
        Card type        : Qualcomm AV1 encoder
        Bus info         : platform:15200000.video-codec
        Driver version   : 7.3.0
        Capabilities     : 0x84204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
                Device Capabilities
        Device Caps      : 0x04204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
        Detected Stateful Encoder

Required ioctls:
        test VIDIOC_QUERYCAP: OK
        test invalid ioctls: OK

Allow for multiple opens:
        test second /dev/video0 open: OK
        test VIDIOC_QUERYCAP: OK
        test VIDIOC_G/S_PRIORITY: OK
        test for unlimited opens: OK

Debug ioctls:
        test VIDIOC_DBG_G/S_REGISTER: OK (Not Supported)
        test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
        test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
        test VIDIOC_ENUMAUDIO: OK (Not Supported)
        test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDIO: OK (Not Supported)
        Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
        test VIDIOC_G/S_MODULATOR: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_ENUMAUDOUT: OK (Not Supported)
        test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDOUT: OK (Not Supported)
        Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
        test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
        test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
        test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
        test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
        test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
        test VIDIOC_QUERYCTRL: OK
        test VIDIOC_G/S_CTRL: OK
        test VIDIOC_G/S/TRY_EXT_CTRLS: OK
        test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
        test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
        Standard Controls: 11 Private Controls: 0

Format ioctls:
        test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
        test VIDIOC_G/S_PARM: OK
        test VIDIOC_G_FBUF: OK (Not Supported)
        test VIDIOC_G_FMT: OK
        test VIDIOC_TRY_FMT: OK
        test VIDIOC_S_FMT: OK
        test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
        test Cropping: OK
        test Composing: OK (Not Supported)
        test Scaling: OK (Not Supported)

Codec ioctls:
        test VIDIOC_(TRY_)ENCODER_CMD: OK
        test VIDIOC_G_ENC_INDEX: OK (Not Supported)
        test VIDIOC_(TRY_)DECODER_CMD: OK (Not Supported)

Buffer ioctls:
        test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
        test CREATE_BUFS maximum buffers: OK
        test VIDIOC_REMOVE_BUFS: OK
        test VIDIOC_EXPBUF: OK
        test Requests: OK (Not Supported)
        test blocking wait: OK

Test input 0:

Streaming ioctls:
        test read/write: OK (Not Supported)
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (select, REQBUFS): OK
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (epoll, REQBUFS): OK
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (select, CREATE_BUFS): OK
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (epoll, CREATE_BUFS): OK
        test USERPTR (select): OK (Not Supported)
        Video Capture Multiplanar: Captured 61 buffers
        test DMABUF (select): OK

Total for qcom-av1e device /dev/video0: 55, Succeeded: 55, Failed: 0, Warnings: 0

$ grep -E 'av1e' /proc/interrupts; cat /sys/bus/platform/devices/15200000.video-codec/power/runtime_status /sys/bus/platform/devices/15200000.video-codec/power/runtime_active_time
 239:      22053          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0  GICv3                      771 Level     av1e
suspended
478578

$ time v4l2-ctl -d /dev/video0 --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 --set-selection-output target=crop,width=1280,height=720 --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv --stream-loop --stream-count=300 --stream-to=/root/cl_out/hw_proof.av1
 133.31 fps
 128.20 fps
STOP ENCODER

EOS EVENT

real    0m2.310s
user    0m0.085s
sys     0m0.431s

$ grep -E 'av1e' /proc/interrupts; cat /sys/bus/platform/devices/15200000.video-codec/power/runtime_status /sys/bus/platform/devices/15200000.video-codec/power/runtime_active_time
 239:      22355          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0  GICv3                      771 Level     av1e
suspended
483751

$ sleep 5; cat /sys/bus/platform/devices/15200000.video-codec/power/runtime_status
suspended

$ v4l2-ctl --verbose -d /dev/video0 --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 --set-selection-output target=crop,width=1280,height=720 --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv --stream-to=/root/cl_out/default.av1
VIDIOC_QUERYCAP: ok
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Capture Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'AV01' (AV1 OBU Stream)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 0
           Size Image     : 741376
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Output Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'NV12' (Y/UV 4:2:0)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 1280
           Size Image     : 1474560
VIDIOC_G_SELECTION: ok
VIDIOC_S_SELECTION: ok
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_REQBUFS returned 0 (Success)
                VIDIOC_CREATE_BUFS returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QBUF returned 0 (Success)
                VIDIOC_STREAMON returned 0 (Success)
VIDIOC_G_FMT: ok
cap dqbuf: 0 seq:      0 bytesused: 48651 field: None (keyframe, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      0 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      1 bytesused: 18801 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      1 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      2 bytesused: 25088 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      2 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      3 bytesused: 31098 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      3 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      4 bytesused: 33675 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      4 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      5 bytesused: 36445 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      5 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      6 bytesused: 37487 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      6 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      7 bytesused: 36140 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      7 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      8 bytesused: 38222 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      8 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      9 bytesused: 37195 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      9 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     10 bytesused: 36946 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     10 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     11 bytesused: 36492 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     11 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     12 bytesused: 40724 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     12 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     13 bytesused: 40098 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     13 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     14 bytesused: 40243 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     14 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     15 bytesused: 43462 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     15 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     16 bytesused: 44017 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     16 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     17 bytesused: 42715 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     17 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     18 bytesused: 42131 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     18 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     19 bytesused: 42669 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     19 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     20 bytesused: 42667 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     20 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     21 bytesused: 42427 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     21 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     22 bytesused: 43135 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     22 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     23 bytesused: 42590 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     23 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     24 bytesused: 44729 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     24 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     25 bytesused: 44338 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     25 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     26 bytesused: 45532 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     26 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     27 bytesused: 41961 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     27 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     28 bytesused: 44115 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     28 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     29 bytesused: 41904 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     29 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     30 bytesused: 42642 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     30 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     31 bytesused: 43191 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     31 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
STOP ENCODER
EOS EVENT
cap dqbuf: 0 seq:     32 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/default.av1 -o /root/cl_out/dec.yuv && av1e_psnr /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv 1280 720
dav1d 1.5.4-0-g54706fc - by VideoLAN
Decoded 32/32 frames (100.0%) - 74.14/25.00 fps (2.97x)
RESULT frames=32 ref_frames=32 y_avg=45.50 y_min=44.21 min_frame=1 u_avg=45.14 v_avg=46.43

$ v4l2-ctl --verbose -d /dev/video0 --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 --set-selection-output target=crop,width=1280,height=720 --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv --stream-loop --stream-count=90 --stream-to=/root/cl_out/gop30.av1 --set-ctrl video_gop_size=30
VIDIOC_QUERYCAP: ok
VIDIOC_S_EXT_CTRLS: ok
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Capture Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'AV01' (AV1 OBU Stream)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 0
           Size Image     : 741376
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Output Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'NV12' (Y/UV 4:2:0)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 1280
           Size Image     : 1474560
VIDIOC_G_SELECTION: ok
VIDIOC_S_SELECTION: ok
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_REQBUFS returned 0 (Success)
                VIDIOC_CREATE_BUFS returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QBUF returned 0 (Success)
                VIDIOC_STREAMON returned 0 (Success)
VIDIOC_G_FMT: ok
cap dqbuf: 0 seq:      0 bytesused: 48264 field: None (keyframe, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      0 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      1 bytesused: 18758 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      1 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      2 bytesused: 21577 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      2 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      3 bytesused: 31313 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      3 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      4 bytesused: 33629 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      4 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      5 bytesused: 32484 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      5 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      6 bytesused: 33718 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      6 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      7 bytesused: 32192 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      7 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      8 bytesused: 38532 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      8 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      9 bytesused: 36891 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      9 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     10 bytesused: 37019 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     10 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     11 bytesused: 36504 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     11 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     12 bytesused: 36737 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     12 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     13 bytesused: 36195 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     13 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     14 bytesused: 36238 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     14 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     15 bytesused: 39132 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     15 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     16 bytesused: 39941 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     16 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     17 bytesused: 38311 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     17 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     18 bytesused: 38104 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     18 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     19 bytesused: 38648 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     19 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     20 bytesused: 38400 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     20 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     21 bytesused: 42746 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     21 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     22 bytesused: 43375 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     22 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     23 bytesused: 42657 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     23 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     24 bytesused: 44533 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     24 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     25 bytesused: 44341 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     25 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     26 bytesused: 45531 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     26 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     27 bytesused: 41848 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     27 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     28 bytesused: 44194 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     28 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     29 bytesused: 41889 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     29 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     30 bytesused: 67043 field: None (keyframe, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     30 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     31 bytesused: 47600 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     31 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     32 bytesused: 60791 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     32 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     33 bytesused: 32904 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     33 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     34 bytesused: 36243 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     34 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     35 bytesused: 42922 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     35 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     36 bytesused: 46209 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     36 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     37 bytesused: 44634 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     37 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     38 bytesused: 46477 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     38 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     39 bytesused: 44713 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     39 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     40 bytesused: 47227 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     40 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     41 bytesused: 45873 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     41 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     42 bytesused: 45662 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     42 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     43 bytesused: 45027 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     43 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     44 bytesused: 45337 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     44 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     45 bytesused: 44906 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     45 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     46 bytesused: 44813 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     46 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     47 bytesused: 48401 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     47 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     48 bytesused: 48946 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     48 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     49 bytesused: 47434 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     49 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     50 bytesused: 46688 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     50 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     51 bytesused: 47731 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     51 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     52 bytesused: 47781 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     52 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     53 bytesused: 47308 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     53 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     54 bytesused: 48433 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     54 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     55 bytesused: 47661 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     55 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     56 bytesused: 49749 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     56 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     57 bytesused: 49530 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     57 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     58 bytesused: 45406 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     58 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     59 bytesused: 42130 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     59 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     60 bytesused: 67623 field: None (keyframe, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     60 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     61 bytesused: 46305 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     61 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     62 bytesused: 47313 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     62 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     63 bytesused: 47937 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     63 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     64 bytesused: 60719 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     64 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     65 bytesused: 32893 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     65 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     66 bytesused: 36156 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     66 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     67 bytesused: 43094 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     67 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     68 bytesused: 46238 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     68 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     69 bytesused: 44900 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     69 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     70 bytesused: 46482 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     70 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     71 bytesused: 44835 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     71 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     72 bytesused: 47368 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     72 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     73 bytesused: 45708 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     73 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     74 bytesused: 45993 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     74 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     75 bytesused: 44941 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     75 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     76 bytesused: 45458 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     76 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     77 bytesused: 44911 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     77 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     78 bytesused: 44699 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     78 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     79 bytesused: 48307 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     79 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     80 bytesused: 49164 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     80 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
 62.11 fps
cap dqbuf: 1 seq:     81 bytesused: 47587 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     81 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     82 bytesused: 42002 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     82 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     83 bytesused: 42513 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     83 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     84 bytesused: 42830 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     84 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     85 bytesused: 42529 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     85 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     86 bytesused: 43443 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     86 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     87 bytesused: 43034 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     87 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     88 bytesused: 44472 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     88 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
STOP ENCODER
EOS EVENT
cap dqbuf: 1 seq:     89 bytesused: 44398 field: None (P-frame, ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     90 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/gop30.av1 -o /root/cl_out/dec.yuv && av1e_psnr /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv 1280 720
dav1d 1.5.4-0-g54706fc - by VideoLAN
Decoded 90/90 frames (100.0%) - 60.03/25.00 fps (2.40x)
RESULT frames=90 ref_frames=32 y_avg=46.02 y_min=43.73 min_frame=2 u_avg=45.64 v_avg=46.88

$ v4l2-ctl --verbose -d /dev/video0 --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 --set-selection-output target=crop,width=1280,height=720 --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv --stream-to=/root/cl_out/cbr_8M.av1 --set-ctrl video_bitrate_mode=1,video_bitrate=8000000,video_peak_bitrate=8000000
VIDIOC_QUERYCAP: ok
VIDIOC_S_EXT_CTRLS: ok
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Capture Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'AV01' (AV1 OBU Stream)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 0
           Size Image     : 741376
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Output Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'NV12' (Y/UV 4:2:0)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 1280
           Size Image     : 1474560
VIDIOC_G_SELECTION: ok
VIDIOC_S_SELECTION: ok
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_REQBUFS returned 0 (Success)
                VIDIOC_CREATE_BUFS returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QBUF returned 0 (Success)
                VIDIOC_STREAMON returned 0 (Success)
VIDIOC_G_FMT: ok
cap dqbuf: 0 seq:      0 bytesused: 61398 field: None (keyframe, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      0 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      1 bytesused: 13770 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      1 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      2 bytesused: 18953 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      2 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      3 bytesused: 24704 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      3 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      4 bytesused: 30155 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      4 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      5 bytesused: 28917 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      5 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      6 bytesused: 30246 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      6 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      7 bytesused: 28743 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      7 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      8 bytesused: 30777 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      8 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      9 bytesused: 29996 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      9 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     10 bytesused: 29645 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     10 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     11 bytesused: 29163 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     11 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     12 bytesused: 29447 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     12 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     13 bytesused: 28830 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     13 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     14 bytesused: 33105 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     14 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     15 bytesused: 34976 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     15 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     16 bytesused: 35697 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     16 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     17 bytesused: 34460 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     17 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     18 bytesused: 34169 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     18 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     19 bytesused: 34372 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     19 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     20 bytesused: 34705 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     20 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     21 bytesused: 34171 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     21 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     22 bytesused: 35213 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     22 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     23 bytesused: 34615 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     23 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     24 bytesused: 36274 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     24 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     25 bytesused: 36027 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     25 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     26 bytesused: 36937 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     26 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     27 bytesused: 33987 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     27 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     28 bytesused: 35648 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     28 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     29 bytesused: 33757 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     29 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     30 bytesused: 34476 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     30 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     31 bytesused: 35070 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     31 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
STOP ENCODER
EOS EVENT
cap dqbuf: 0 seq:     32 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/cbr_8M.av1 -o /root/cl_out/dec.yuv && av1e_psnr /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv 1280 720
dav1d 1.5.4-0-g54706fc - by VideoLAN
Decoded 32/32 frames (100.0%) - 101.99/25.00 fps (4.08x)
RESULT frames=32 ref_frames=32 y_avg=44.40 y_min=43.32 min_frame=2 u_avg=44.08 v_avg=45.50

$ v4l2-ctl --verbose -d /dev/video0 --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 --set-selection-output target=crop,width=1280,height=720 --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv --stream-to=/root/cl_out/vbr_4M.av1 --set-ctrl video_bitrate_mode=0,video_bitrate=4000000,video_peak_bitrate=8000000
VIDIOC_QUERYCAP: ok
VIDIOC_S_EXT_CTRLS: ok
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Capture Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'AV01' (AV1 OBU Stream)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 0
           Size Image     : 741376
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Output Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'NV12' (Y/UV 4:2:0)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 1280
           Size Image     : 1474560
VIDIOC_G_SELECTION: ok
VIDIOC_S_SELECTION: ok
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_REQBUFS returned 0 (Success)
                VIDIOC_CREATE_BUFS returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QBUF returned 0 (Success)
                VIDIOC_STREAMON returned 0 (Success)
VIDIOC_G_FMT: ok
cap dqbuf: 0 seq:      0 bytesused: 48003 field: None (keyframe, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      0 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      1 bytesused: 18722 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      1 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      2 bytesused: 21649 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      2 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      3 bytesused: 27848 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      3 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      4 bytesused: 26739 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      4 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      5 bytesused: 25783 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      5 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      6 bytesused: 26894 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      6 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      7 bytesused: 22919 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      7 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      8 bytesused: 24313 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      8 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      9 bytesused: 23763 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      9 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     10 bytesused: 21230 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     10 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     11 bytesused: 20990 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     11 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     12 bytesused: 21285 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     12 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     13 bytesused: 20657 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     13 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     14 bytesused: 21506 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     14 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     15 bytesused: 20295 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     15 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     16 bytesused: 20529 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     16 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     17 bytesused: 19661 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     17 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     18 bytesused: 19242 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     18 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     19 bytesused: 19555 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     19 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     20 bytesused: 19454 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     20 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     21 bytesused: 17333 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     21 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     22 bytesused: 17958 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     22 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     23 bytesused: 17812 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     23 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     24 bytesused: 18632 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     24 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     25 bytesused: 18412 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     25 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     26 bytesused: 18921 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     26 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     27 bytesused: 17211 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     27 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     28 bytesused: 17992 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     28 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     29 bytesused: 15423 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     29 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     30 bytesused: 15996 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     30 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     31 bytesused: 15993 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     31 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
STOP ENCODER
EOS EVENT
cap dqbuf: 0 seq:     32 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/vbr_4M.av1 -o /root/cl_out/dec.yuv && av1e_psnr /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv 1280 720
dav1d 1.5.4-0-g54706fc - by VideoLAN
Decoded 32/32 frames (100.0%) - 103.61/25.00 fps (4.14x)
RESULT frames=32 ref_frames=32 y_avg=42.03 y_min=40.01 min_frame=31 u_avg=41.83 v_avg=43.45

$ v4l2-ctl --verbose -d /dev/video0 --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 --set-selection-output target=crop,width=1280,height=720 --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv --stream-to=/root/cl_out/level41.av1 --set-ctrl av1_level=9
VIDIOC_QUERYCAP: ok
VIDIOC_S_EXT_CTRLS: ok
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Capture Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'AV01' (AV1 OBU Stream)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 0
           Size Image     : 741376
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Output Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'NV12' (Y/UV 4:2:0)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 1280
           Size Image     : 1474560
VIDIOC_G_SELECTION: ok
VIDIOC_S_SELECTION: ok
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_REQBUFS returned 0 (Success)
                VIDIOC_CREATE_BUFS returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QBUF returned 0 (Success)
                VIDIOC_STREAMON returned 0 (Success)
VIDIOC_G_FMT: ok
cap dqbuf: 0 seq:      0 bytesused: 48651 field: None (keyframe, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      0 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      1 bytesused: 18801 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      1 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      2 bytesused: 25088 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      2 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      3 bytesused: 31098 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      3 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      4 bytesused: 33675 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      4 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      5 bytesused: 36445 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      5 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      6 bytesused: 37487 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      6 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      7 bytesused: 36140 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      7 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      8 bytesused: 38222 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      8 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      9 bytesused: 37195 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      9 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     10 bytesused: 36946 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     10 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     11 bytesused: 36492 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     11 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     12 bytesused: 40724 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     12 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     13 bytesused: 40098 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     13 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     14 bytesused: 40243 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     14 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     15 bytesused: 43462 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     15 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     16 bytesused: 44017 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     16 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     17 bytesused: 42715 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     17 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     18 bytesused: 42131 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     18 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     19 bytesused: 42669 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     19 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     20 bytesused: 42667 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     20 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     21 bytesused: 42427 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     21 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     22 bytesused: 43135 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     22 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     23 bytesused: 42590 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     23 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     24 bytesused: 44729 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     24 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     25 bytesused: 44338 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     25 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     26 bytesused: 45532 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     26 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     27 bytesused: 41961 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     27 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     28 bytesused: 44115 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     28 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     29 bytesused: 41904 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     29 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     30 bytesused: 42642 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     30 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     31 bytesused: 43191 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     31 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
STOP ENCODER
EOS EVENT
cap dqbuf: 0 seq:     32 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/level41.av1 -o /root/cl_out/dec.yuv && av1e_psnr /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv 1280 720
dav1d 1.5.4-0-g54706fc - by VideoLAN
Decoded 32/32 frames (100.0%) - 65.49/25.00 fps (2.62x)
RESULT frames=32 ref_frames=32 y_avg=45.50 y_min=44.21 min_frame=1 u_avg=45.14 v_avg=46.43

$ v4l2-ctl --verbose -d /dev/video0 --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 --set-selection-output target=crop,width=1280,height=720 --set-fmt-video=pixelformat=AV01 --stream-out-mmap --stream-dmabuf --export-device=/dev/video0 --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv --stream-to=/root/cl_out/dmabuf.av1
VIDIOC_QUERYCAP: ok
VIDIOC_QUERYCAP: ok
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Capture Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'AV01' (AV1 OBU Stream)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 0
           Size Image     : 741376
VIDIOC_G_FMT: ok
VIDIOC_S_FMT: ok
Format Video Output Multiplanar:
        Width/Height      : 1280/768
        Pixel Format      : 'NV12' (Y/UV 4:2:0)
        Field             : None
        Number of planes  : 1
        Flags             :
        Colorspace        : Rec. 709
        Transfer Function : Default
        YCbCr/HSV Encoding: Default
        Quantization      : Default
        Plane 0           :
           Bytes per Line : 1280
           Size Image     : 1474560
VIDIOC_G_SELECTION: ok
VIDIOC_S_SELECTION: ok
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_REQBUFS returned 0 (Success)
                VIDIOC_CREATE_BUFS returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_REQBUFS returned 0 (Success)
                VIDIOC_CREATE_BUFS returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QUERYBUF returned 0 (Success)
                VIDIOC_G_FMT returned 0 (Success)
                VIDIOC_QBUF returned 0 (Success)
                VIDIOC_STREAMON returned 0 (Success)
VIDIOC_G_FMT: ok
cap dqbuf: 0 seq:      0 bytesused: 48651 field: None (keyframe, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      0 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      1 bytesused: 18801 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      1 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      2 bytesused: 25088 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      2 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      3 bytesused: 31098 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      3 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      4 bytesused: 33675 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      4 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      5 bytesused: 36445 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      5 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:      6 bytesused: 37487 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      6 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:      7 bytesused: 36140 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      7 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:      8 bytesused: 38222 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      8 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:      9 bytesused: 37195 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:      9 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     10 bytesused: 36946 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     10 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     11 bytesused: 36492 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     11 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     12 bytesused: 40724 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     12 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     13 bytesused: 40098 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     13 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     14 bytesused: 40243 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     14 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     15 bytesused: 43462 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     15 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     16 bytesused: 44017 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     16 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     17 bytesused: 42715 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     17 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     18 bytesused: 42131 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     18 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     19 bytesused: 42669 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     19 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     20 bytesused: 42667 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     20 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     21 bytesused: 42427 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     21 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     22 bytesused: 43135 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     22 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     23 bytesused: 42590 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     23 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     24 bytesused: 44729 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     24 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     25 bytesused: 44338 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     25 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     26 bytesused: 45532 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     26 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     27 bytesused: 41961 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     27 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 0 seq:     28 bytesused: 44115 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     28 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 1 seq:     29 bytesused: 41904 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     29 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 2 seq:     30 bytesused: 42642 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     30 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
cap dqbuf: 3 seq:     31 bytesused: 43191 field: None (P-frame, ts-copy, ts-src-eof)
out dqbuf: 0 seq:     31 bytesused: 1382400 field: None (ts-copy, ts-src-eof)
STOP ENCODER
EOS EVENT
cap dqbuf: 0 seq:     32 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/dmabuf.av1 -o /root/cl_out/dec.yuv && av1e_psnr /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv 1280 720
dav1d 1.5.4-0-g54706fc - by VideoLAN
Decoded 32/32 frames (100.0%) - 72.05/25.00 fps (2.88x)
RESULT frames=32 ref_frames=32 y_avg=45.50 y_min=44.21 min_frame=1 u_avg=45.14 v_avg=46.43

$ gst-inspect-1.0 | grep av1
typefindfunctions: video/x-av1: av1
video4linux2:  v4l2av1dec: V4L2 AV1 Decoder
video4linux2:  v4l2av1enc: V4L2 AV1 Encoder
videoparsersbad:  av1parse: AV1 parser

$ gst-launch-1.0 videotestsrc num-buffers=300 ! video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! v4l2av1enc output-io-mode=4 capture-io-mode=4 ! filesink location=/root/cl_out/gst_av1enc.av1
Setting pipeline to PAUSED ...
Pipeline is PREROLLING ...
Redistribute latency...
Pipeline is PREROLLED ...
Setting pipeline to PLAYING ...
Redistribute latency...
New clock: GstSystemClock
Got EOS from element "pipeline0".
Execution ended after 0:00:01.387561490
Setting pipeline to NULL ...
Freeing pipeline ...

$ gst-launch-1.0 videotestsrc num-buffers=300 ! video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! v4l2av1enc output-io-mode=4 capture-io-mode=4 ! av1parse ! filesink location=/root/cl_out/gst_av1enc_parse.av1
Setting pipeline to PAUSED ...
Pipeline is PREROLLING ...
Redistribute latency...
Pipeline is PREROLLED ...
Setting pipeline to PLAYING ...
Redistribute latency...
New clock: GstSystemClock
Got EOS from element "pipeline0".
Execution ended after 0:00:01.386469483
Setting pipeline to NULL ...
Freeing pipeline ...

$ gst-launch-1.0 -v videotestsrc num-buffers=3000 ! video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! v4l2av1enc output-io-mode=4 capture-io-mode=4 ! fpsdisplaysink text-overlay=false sync=false video-sink="fakesink sync=false" 2>&1 | grep -E 'average|Execution ended'
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 110, dropped: 0, current: 218.93, average: 218.93
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 217, dropped: 0, current: 210.38, average: 214.63
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 324, dropped: 0, current: 213.04, average: 214.10
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 431, dropped: 0, current: 213.19, average: 213.88
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 540, dropped: 0, current: 217.42, average: 214.58
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 648, dropped: 0, current: 212.53, average: 214.24
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 754, dropped: 0, current: 210.89, average: 213.76
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 863, dropped: 0, current: 217.48, average: 214.22
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 971, dropped: 0, current: 215.10, average: 214.32
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 1081, dropped: 0, current: 216.77, average: 214.57
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 1192, dropped: 0, current: 220.41, average: 215.10
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 1300, dropped: 0, current: 214.14, average: 215.02
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 1409, dropped: 0, current: 216.92, average: 215.16
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 1515, dropped: 0, current: 211.46, average: 214.90
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 1622, dropped: 0, current: 213.32, average: 214.79
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 1727, dropped: 0, current: 209.07, average: 214.44
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 1834, dropped: 0, current: 213.35, average: 214.37
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 1943, dropped: 0, current: 215.23, average: 214.42
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 2051, dropped: 0, current: 215.83, average: 214.49
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 2160, dropped: 0, current: 215.21, average: 214.53
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 2267, dropped: 0, current: 213.98, average: 214.50
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 2375, dropped: 0, current: 213.59, average: 214.46
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 2482, dropped: 0, current: 213.46, average: 214.42
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 2592, dropped: 0, current: 218.51, average: 214.59
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 2700, dropped: 0, current: 214.66, average: 214.59
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 2806, dropped: 0, current: 211.73, average: 214.48
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 2915, dropped: 0, current: 216.57, average: 214.56
Execution ended after 0:00:13.979516231

$ dav1d -i /root/cl_out/gst_av1enc.av1 -o /dev/null
dav1d 1.5.4-0-g54706fc - by VideoLAN
Decoded 300/300 frames (100.0%) - 77.34/25.00 fps (3.09x)

$ dav1d -i /root/cl_out/gst_av1enc_parse.av1 -o /dev/null
dav1d 1.5.4-0-g54706fc - by VideoLAN
Decoded 300/300 frames (100.0%) - 80.75/25.00 fps (3.23x)

$ gst-launch-1.0 -e videotestsrc num-buffers=300 ! video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! v4l2av1enc ! av1parse ! matroskamux ! filesink location=/root/cl_out/gst_av1enc.mkv
Setting pipeline to PAUSED ...
Pipeline is PREROLLING ...
Redistribute latency...
Pipeline is PREROLLED ...
Setting pipeline to PLAYING ...
Redistribute latency...
New clock: GstSystemClock
Got EOS from element "pipeline0".
EOS received - stopping pipeline...
Execution ended after 0:00:01.390493436
Setting pipeline to NULL ...
Freeing pipeline ...

$ gst-launch-1.0 -e videotestsrc num-buffers=300 ! video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! v4l2av1enc ! 'video/x-av1,level=(string)3.1' ! av1parse ! mp4mux ! filesink location=/root/cl_out/gst_av1enc.mp4
Setting pipeline to PAUSED ...
Pipeline is PREROLLING ...
Redistribute latency...
Pipeline is PREROLLED ...
Setting pipeline to PLAYING ...
Redistribute latency...
New clock: GstSystemClock
Got EOS from element "pipeline0".
EOS received - stopping pipeline...
Execution ended after 0:00:01.374618840
Setting pipeline to NULL ...
Freeing pipeline ...

$ ls -l /root/cl_out/gst_av1enc.mkv /root/cl_out/gst_av1enc.mp4
-rw-r--r-- 1 root root 12927038 Dec 17 12:58 /root/cl_out/gst_av1enc.mkv
-rw-r--r-- 1 root root 12926092 Dec 17 12:58 /root/cl_out/gst_av1enc.mp4

$ gst-typefind-1.0 /root/cl_out/gst_av1enc.mkv
/root/cl_out/gst_av1enc.mkv - video/x-matroska

$ gst-launch-1.0 -v filesrc location=/root/cl_out/gst_av1enc.mkv ! matroskademux ! fakesink silent=false 2>&1 | sed 's/codec_data=[^,]*, //' | awk '/fakesink0.GstPad:sink: caps/ && !c { sub(/.*caps = /, "caps: "); print; c = 1 } /last-message = chain/ { n++; l = $0 } END { sub(/.*pts: /, "last pts: ", l); sub(/, offset.*/, "", l); print "frames:", n; print l }'
caps: video/x-av1, stream-format=(string)obu-stream, alignment=(string)tu, width=(int)1280, height=(int)720, framerate=(fraction)30/1, interlace-mode=(string)progressive, colorimetry=(string)bt601, chroma-site=(string)mpeg2
frames: 300
last pts: 0:00:09.967000000, duration: 0:00:00.033333333

$ gst-typefind-1.0 /root/cl_out/gst_av1enc.mp4
/root/cl_out/gst_av1enc.mp4 - video/quicktime, variant=(string)iso

$ gst-launch-1.0 -v filesrc location=/root/cl_out/gst_av1enc.mp4 ! qtdemux ! fakesink silent=false 2>&1 | sed 's/codec_data=[^,]*, //' | awk '/fakesink0.GstPad:sink: caps/ && !c { sub(/.*caps = /, "caps: "); print; c = 1 } /last-message = chain/ { n++; l = $0 } END { sub(/.*pts: /, "last pts: ", l); sub(/, offset.*/, "", l); print "frames:", n; print l }'
caps: video/x-av1, stream-format=(string)obu-stream, alignment=(string)tu, width=(int)1280, height=(int)720, framerate=(fraction)30/1, pixel-aspect-ratio=(fraction)1/1, colorimetry=(string)bt601
frames: 300
last pts: 0:00:09.966666666, duration: 0:00:00.033333334

$ gst-launch-1.0 -q filesrc location=/root/cl_out/gst_av1enc.mkv ! matroskademux ! av1parse ! video/x-av1,stream-format=obu-stream,alignment=tu ! filesink location=/root/cl_out/demux_mkv.av1 && dav1d -i /root/cl_out/demux_mkv.av1 -o /dev/null
dav1d 1.5.4-0-g54706fc - by VideoLAN
Decoded 300/300 frames (100.0%) - 79.29/25.00 fps (3.17x)

$ gst-launch-1.0 -q filesrc location=/root/cl_out/gst_av1enc.mp4 ! qtdemux ! av1parse ! video/x-av1,stream-format=obu-stream,alignment=tu ! filesink location=/root/cl_out/demux_mp4.av1 && dav1d -i /root/cl_out/demux_mp4.av1 -o /dev/null
dav1d 1.5.4-0-g54706fc - by VideoLAN
Decoded 300/300 frames (100.0%) - 77.13/25.00 fps (3.09x)

$ v4l2-ctl -d /dev/video0 --list-ctrls | grep -iE 'intra_refresh|ltr|hierarch'

$ v4l2-ctl -d /dev/video0 --list-formats
ioctl: VIDIOC_ENUM_FMT
        Type: Video Capture Multiplanar

        [0]: 'AV01' (AV1 OBU Stream, compressed)

$ [ -d /sys/module/vivid ] || modprobe vivid multiplanar=2

$ grep -H . /sys/class/video4linux/video*/name
/sys/class/video4linux/video0/name:qcom-av1e-encoder
/sys/class/video4linux/video1/name:qcom-iris-decoder
/sys/class/video4linux/video2/name:qcom-iris-encoder
/sys/class/video4linux/video3/name:vivid-000-vid-cap
/sys/class/video4linux/video4/name:vivid-000-vid-out
/sys/class/video4linux/video5/name:vivid-000-meta-cap
/sys/class/video4linux/video6/name:vivid-000-meta-out

$ grep av1e /proc/interrupts
 239:      26870          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0  GICv3                      771 Level     av1e

$ gst-launch-1.0 -v v4l2src device=/dev/video3 num-buffers=900 ! video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! v4l2av1enc capture-io-mode=4 ! fpsdisplaysink text-overlay=false sync=true video-sink="fakesink sync=true" 2>&1 | grep -E 'average|Execution ended|ERROR|WARN'
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 17, dropped: 0, current: 32.04, average: 32.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 33, dropped: 0, current: 29.76, average: 30.89
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 48, dropped: 0, current: 30.00, average: 30.61
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 64, dropped: 0, current: 30.26, average: 30.52
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 79, dropped: 0, current: 29.89, average: 30.40
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 95, dropped: 0, current: 30.08, average: 30.35
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 111, dropped: 0, current: 29.75, average: 30.26
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 126, dropped: 0, current: 29.99, average: 30.23
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 142, dropped: 0, current: 30.18, average: 30.22
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 157, dropped: 0, current: 30.00, average: 30.20
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 173, dropped: 0, current: 30.09, average: 30.19
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 189, dropped: 0, current: 29.84, average: 30.16
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 204, dropped: 0, current: 29.90, average: 30.14
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 220, dropped: 0, current: 30.26, average: 30.15
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 235, dropped: 0, current: 29.90, average: 30.13
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 250, dropped: 0, current: 30.00, average: 30.13
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 266, dropped: 0, current: 30.08, average: 30.12
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 281, dropped: 0, current: 29.95, average: 30.11
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 297, dropped: 0, current: 29.80, average: 30.10
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 313, dropped: 0, current: 30.18, average: 30.10
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 328, dropped: 0, current: 29.99, average: 30.10
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 344, dropped: 0, current: 30.17, average: 30.10
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 359, dropped: 0, current: 29.99, average: 30.09
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 375, dropped: 0, current: 29.77, average: 30.08
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 390, dropped: 0, current: 29.89, average: 30.07
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 406, dropped: 0, current: 30.17, average: 30.08
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 422, dropped: 0, current: 30.17, average: 30.08
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 438, dropped: 0, current: 29.76, average: 30.07
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 453, dropped: 0, current: 29.90, average: 30.06
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 469, dropped: 0, current: 30.17, average: 30.07
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 485, dropped: 0, current: 30.08, average: 30.07
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 501, dropped: 0, current: 29.85, average: 30.06
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 517, dropped: 0, current: 30.07, average: 30.06
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 532, dropped: 0, current: 30.00, average: 30.06
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 548, dropped: 0, current: 30.17, average: 30.06
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 563, dropped: 0, current: 29.90, average: 30.06
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 579, dropped: 0, current: 29.95, average: 30.05
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 594, dropped: 0, current: 29.90, average: 30.05
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 610, dropped: 0, current: 30.08, average: 30.05
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 625, dropped: 0, current: 30.00, average: 30.05
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 640, dropped: 0, current: 30.00, average: 30.05
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 655, dropped: 0, current: 30.00, average: 30.05
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 671, dropped: 0, current: 30.17, average: 30.05
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 686, dropped: 0, current: 29.89, average: 30.05
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 702, dropped: 0, current: 29.94, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 717, dropped: 0, current: 29.91, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 732, dropped: 0, current: 30.00, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 748, dropped: 0, current: 30.09, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 763, dropped: 0, current: 29.98, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 779, dropped: 0, current: 30.08, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 794, dropped: 0, current: 30.00, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 809, dropped: 0, current: 30.00, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 825, dropped: 0, current: 29.86, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 840, dropped: 0, current: 30.00, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 856, dropped: 0, current: 30.07, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 871, dropped: 0, current: 29.98, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 887, dropped: 0, current: 30.18, average: 30.04
Execution ended after 0:00:30.050097353

$ grep av1e /proc/interrupts
 239:      27773          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0          0  GICv3                      771 Level     av1e

$ gst-launch-1.0 -e v4l2src device=/dev/video3 num-buffers=900 ! video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! v4l2av1enc capture-io-mode=4 ! av1parse ! matroskamux ! filesink location=/root/cl_out/vivid_30fps.mkv
Setting pipeline to PAUSED ...
Pipeline is live and does not need PREROLL ...
Pipeline is PREROLLED ...
Setting pipeline to PLAYING ...
New clock: GstSystemClock
Redistribute latency...
Redistribute latency...
Got EOS from element "pipeline0".
EOS received - stopping pipeline...
Execution ended after 0:00:30.015521475
Setting pipeline to NULL ...
Freeing pipeline ...

$ gst-launch-1.0 -q filesrc location=/root/cl_out/vivid_30fps.mkv ! matroskademux ! av1parse ! video/x-av1,stream-format=obu-stream,alignment=tu ! filesink location=/root/cl_out/vivid_30fps.av1 && dav1d -i /root/cl_out/vivid_30fps.av1 -o /dev/null
dav1d 1.5.4-0-g54706fc - by VideoLAN
Decoded 900/900 frames (100.0%) - 203.31/25.00 fps (8.13x)

$ dmesg | grep -iE 'av1e.*(error|fail|fatal)|oops|warning|call trace|smmu.*fault|context fault'

Thanks,
Dipayaan Roy
