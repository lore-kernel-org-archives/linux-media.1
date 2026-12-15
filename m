Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350410;
	b=E8M8ag6/Wdp/wfba2VKUsXp0pn7bLIel13UTVY7MXkhOCo6kR9SwSvhHcR9U0hTfm4oz
	 qGyX2VuhRfK2q2Pg79hyxCYtc1C45SyImQGeCeh9ud87vfu4kIDElePK3FKyZgNMraHMm
	 axGlqFzku6gpbc5eDqTWaC3j6AMzEb6BzsiLHgekbLPy1y0oQ5ZrxeMfF0OgAxQvbtTHS
	 vOCkg+Ejak5fRg5dkQSV57XaNe4EeXjMVj6TH4y8WRN7vO7XxBO6debtCMWhJ95w27HTn
	 Mg57x9zb7pUzLzMt8rE5IyVGEOOYdaLBFvkSyVPix17bUbudlIv5wvSowAVrGlKwz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350410;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=mZH2Y7MfOON0ACA8YGj3sTf/8FK7A8nkmhkPPB/hlvw=;
	b=y7fw6QzDLfOszhQgFX+uKciaMZoE9RKqwwguRtl/v1xUjEJReU6klvFH3l9p0cWhDv61
	 TUuI5aPjzyCIBveRFeJfCTsiMjiKYosHAfIdA6cPEEgM4L1MkjyNfjfnsSr7kZrGAFDwG
	 d8H3oM6dwUSDx1+vH602k6vVsa59jUsxHPKOIPUyIr24p7HY5Bu8A60JU5c88xoFWjm4X
	 0oKKiHhcsHGWX4P+bNEUH4vn6rnT6Uyc0idxDmg8DXfTfw2ZKiKYQjQMmhyi3Upn2eW3M
	 jJclkq+fZUhfXXftLVl6523Gb62lwEO7qqPYhjYlyrY0/g8gfXQt6fFwyHxO5wWHc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=erUmkxh6;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872C160A2617;
	Tue, 15 Dec 2026 16:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 872C160A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=erUmkxh6
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076e8d9;
	Tue, 15 Dec 2026 23:59:58 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] media: iris: check remaining buffer bounds before reading HFI packet size
Date: Tue, 15 Dec 2026 23:59:58 +0800
Message-ID: <20261215155958.95895-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa27a6e99af03a1kunm0f7556331f28fb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTkJMVhkfGkNMSx5LGk9OSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=erUmkxh6K0qC8y0lvLq4+ZJrx2SnAjBUHJRhXGxCTfR3OWURXJStCMJHogzsyi4SiUNex8VzAjafga0M6snJ3hxLE4vkRMWMPXhMscvxaBlZHOppJyCi3WCLkFvrKaHMugWKKcZR/SKtP8TxY+qpjQXSrHGdikR2EU7W+/s9ZWs=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=mZH2Y7MfOON0ACA8YGj3sTf/8FK7A8nkmhkPPB/hlvw=;
	h=date:mime-version:subject:message-id:from;

In iris_hfi_gen2_validate_packet(), *(u32 *)response_pkt is read before
checking whether response_pkt is within core_resp_pkt +
IFACEQ_CORE_PKT_SIZE. When iris_hfi_gen2_validate_hdr_packet() loops
over hdr->num_packets and a prior packet advances pkt to or near
response_limit, the next iteration reads 4 bytes past the end of
core->response_packet.

In addition, comparing response_pkt + response_pkt_size > response_limit
is susceptible to pointer addition wrap-around when response_pkt_size is
near U32_MAX.

Validate response_pkt against [core_resp_pkt, response_limit) and check
remaining >= sizeof(struct iris_hfi_packet) before dereferencing
response_pkt, then compare response_pkt_size against remaining.

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 .../platform/qcom/iris/iris_hfi_gen2_response.c      | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f0782c4b1..6b112bdf7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -155,15 +155,21 @@ static bool iris_hfi_gen2_validate_packet_payload(struct iris_hfi_packet *pkt)
 static int iris_hfi_gen2_validate_packet(u8 *response_pkt, u8 *core_resp_pkt)
 {
 	u8 *response_limit = core_resp_pkt + IFACEQ_CORE_PKT_SIZE;
-	u32 response_pkt_size = *(u32 *)response_pkt;
+	u32 response_pkt_size;
+	size_t remaining;
 
-	if (!response_pkt_size)
+	if (response_pkt < core_resp_pkt || response_pkt >= response_limit)
 		return -EINVAL;
 
+	remaining = response_limit - response_pkt;
+	if (remaining < sizeof(struct iris_hfi_packet))
+		return -EINVAL;
+
+	response_pkt_size = *(u32 *)response_pkt;
 	if (response_pkt_size < sizeof(struct iris_hfi_packet))
 		return -EINVAL;
 
-	if (response_pkt + response_pkt_size > response_limit)
+	if (response_pkt_size > remaining)
 		return -EINVAL;
 
 	return 0;
-- 
2.34.1

