Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462936;
	b=jTsU/Gia9e15T8f/zVHiVYQPGfYLjkGIs8SGu2/rZ8N1hgCKwycbRulAGysLkO8L3VgL
	 ol1LNMyKxoIifxly06CG1IklWj5Vb8GKi8mm9VS+T7yHluEELHT/lxU6RqlF7X3aWpfFF
	 jA5CoAXwb9pWSG9iNSocUbqSrcIenPHx+DDc9fn2wLtBWTCUQatEY9lG3ZzC+SEfWPajv
	 nZXuajoYeNzwagVM05PnN3SJFFBChlON4ycMW6QICDHFrw/p+ED60QHwson1bG50/HuZZ
	 R2DthHh1qahcQApZKZFT/nudI8/IBHrNqEbQGrab5r3lB6Q8MGvOXJ+tcI1tRYUlQ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OyhkUt6kiRxPPmyplHGHepb1YIc7Wzyq9b0HjMiqL3Y=;
	b=inv4aPKfBYJqQnxCDDTn9HKhV4ES44BlXdpWsuc1r/aryWbHBwVyWlFYGMwEp3HncSUy
	 pqBjfX6QhgjSyqT2tip9IQU9zX+N/V0G4bXwCV2sv6c60JnUHjypULsTxN2y04YT2UL7A
	 KcnH7r293oyceyUXsrkLYrEyiRZtXh6Imk/C2qPN2aK3yiBRBvH23D+hmQEaROzsqaowC
	 WWpjpLIQAdwgzxuNO7R4eWxvHDj7m7+2PMljMbAc6xikvqCSuHmNKGl36OnePPqWWcFWj
	 ugu+mZXixY9nMk0GAyIdI5KHmf6kNpaYs+8Ui8sA9rXJy6IRCvZNv3KNku6xu7NywwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOphGy6G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSNzuAWV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30989606A33D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30989606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOphGy6G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSNzuAWV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6i632540306
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OyhkUt6kiRxPPmyplHGHepb1YIc7Wzyq9b0HjMiqL3Y=; b=LOphGy6G+Z/28bT2
	HSiQ6REeFDFM4i09FOte2YMUuc9zHjMc5nMXQ9io3Tao/whY+9a3boWaGQryj093
	W7XpIEURXTjhFlqzdhA0COQ3H8pOu54bwU3xTLJfjKvzxlJflLQ3JKNnrwv94U5j
	7fNtWhYRLloUfAk1TIZeZqfphblomVNYT5wVwjR6iHTFf0kiiZJeTsk3klbm1ir7
	r5V1CF5YolSqTmwg8UrhbCRTUD8SDHtX2TxE88op1LsiqoRaBgzXWiv7EPVWqwK0
	vMwzQ6YM/iRr+qGEvNTUiKUIzIyw5ByNRQrDtifS6uWb+y7gPuzoPN7u9OzzXcxa
	VLgEXg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25e9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c91069873so38995085a.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462934; x=1798067734; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OyhkUt6kiRxPPmyplHGHepb1YIc7Wzyq9b0HjMiqL3Y=;
        b=CSNzuAWV2LSDmOXHsVS65s5YdU1nT3mob/jVCiA0/+6LQo0cv0uiKpMr3yPaacjrPL
         ij4lDEXZaCe/2xd02nTYSZp0KlhCz62Li4miFrTRWlT464fSflBeFmYpJ2QiYYW95rvM
         40YpJoiezKA/QOv+0q4Q2MrwrEIlnCmSBPZz1kCmWNyBiO6DterG1uKV4dHbbS7LD2nI
         N9SpLidRjDM/hCgCw9p2pTS3Y7+7EnQqox/l509PT7kAvshFwu6A4ssNGB80fvGBMmJN
         SX08VlFDuEkkZdw7n55RcEpGUet1QJ9Q47fFVlfWYscEr/rOe9DyEELj9i38KarRB4UL
         wdTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462934; x=1798067734;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OyhkUt6kiRxPPmyplHGHepb1YIc7Wzyq9b0HjMiqL3Y=;
        b=R1GJlatjMSoRTeAV7SIdEJqdFk1dTCbd4kXIl9UVeg1+6VtgSh/dNRKoCGT7oYBfAY
         2S63VlutOoyL/nnlxTMt7s3ekX7aIwl1sbvxKp7ulj1F5InHoqtLYfngKye/iMVL+YYf
         sJG1ss7JmSo/nIpLqwPF4f40IRmtjixTTbo3FXJP6fxbIU+xGZ0wujEY+dVw/rl2BNwk
         TWyEciTxV8D35hx+fAoQ7zwXelbCAxcQKea7gdg/QlpB53eX/jgnwe+ZXvxAIa6SQf0v
         VGyln4Usic3MdDPcjydSPN4MlPdUMdLJQsu7LO8qzMS0zrqQNv2zSaW1zuP4xIxr1cyg
         2bAg==
X-Gm-Message-State: AB4q+uH+rYq9L5a44MrP1J20kd12cVFP4LcD/MBHy7x2NAzLB2dRBSfw
	A9TmVwJN9Ct7zfJcSc2f2PHBdYhRNyCMvvWBklTV9fiPVS91piIUah281T9KfhDCRswdfaEIQgp
	SJPth4dIonUYLjWJC6e4jPiPTOqqUW1LS4a8R0Q/FD97Ar8Hf4mBzsA6RKCqL4M+g/w==
X-Gm-Gg: AZFdTZcI7NZVKpEkVK1LvAEsgpSUVPXjPVofUFqSpHuNBsmlnH7xiqrfbYriQp15seQ
	dpLo0fVWImZlMao4TYPaWnxz/ZL9PXX/txLrI3VSBFAIKVqYvyvKgeWWUNCYrBl+73fRc/xBKYT
	NFM3XcdzSWyJW9qbpx/eV1mUW8+n9huA3RhvoyLjCkchkRLNqD2waDihJAEBIGSSUbqHfSEyxF6
	n49GgmYpoWipIniWf8M4zzjqFq2iZAOT6IWUvBym47GWRpzTVURErvsyHbDT1ra4Du9zB5Zh+Ev
	ujL/N96e9T9QL5845dt6bZApXmH13wFtqeoDYeHnFjQzowzq0Ow9hs3C/qzDnE8XitMEMg33J1A
	rRFax2hvp7fFCGOjNtGK2qCA8JUSwU9xmhXoRjENOPFZTRjoZeWctmhbE+ayFfLxgpivh7/6bpU
	CJLhNr2aJY3Hyfem5kEDplUaqXFYP8J7zKhsvOxvF+XflXjem2UsENFCebsriqeCqG09/pZBrQ
X-Received: by 2002:a05:620a:a8c4:20b0:949:9cf0:badd with SMTP id af79cd13be357-94d48d70449mr617834485a.73.1797462934476;
        Wed, 16 Dec 2026 15:15:34 -0800 (PST)
X-Received: by 2002:a05:620a:a8c4:20b0:949:9cf0:badd with SMTP id af79cd13be357-94d48d70449mr617828485a.73.1797462933868;
        Wed, 16 Dec 2026 15:15:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:45 +0200
Subject: [PATCH 14/27] media: iris: free the DPBs the Gen1 firmware returns
 after a resolution change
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
Message-Id: <20261217-iris-gen1-fixes-v1-14-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2354;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UaAx16mcnsQC0S1ed33uhcxRPjjrO93oh0tyMDxXEDc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtrF3BCNhBPsLsGmVIifwd8r1E7Z+aMEUD8G
 ZnBqKQREweJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbawAKCRCLPIo+Aiko
 1bpUCACLP6mDQctyZCdTUsZrsTnG98CbPs9kYQ9jpZffA16DhhSBR209z8C2zAI/9UTwgdvVMOX
 lw4Z1RUsXRPxtuNpfGylg8HDXjuy6/xFLaQZLmJGsydWzzmgRne0yn6NrAgZQwaAv6U27qsc7dX
 KA/eEPRHZXhuk0F3T0eTK1QR0eLcA7pXIm8OG11eWQHvFSl5kaaHrLsrINyq5dOFLlzFe6ct61e
 8fn1THucTmeub6E7FUDs5S/1DwwaQvBqi/kpnH1+r9xwSSqtyXEr5QLiSCX6euf/nM/GxNbF5+D
 gsdVC1gMNHg6gWVHC79v85s568MpcsuezhPpX21ri+kjmm21
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX/t4SUBiUWqEl
 4lAbhLAHS7Pau+eu4CXwkFjztGu5SfFb6JjN4BHrkF+r0lxOYZcXlvw69r8i0++8Ybge32ejRP6
 W3g/Ahs3G9WXE149nMFNqpFbez6T9LlWnFEFhgAuiRmS+kFHSXhyNKEJFRUb37y1QbNo3petVkn
 x9kr7qGdy/4qfj3yYRUcKoz41ShmZSKw1eZZ+vEoUu+9WvP3aUVWeb1baSWNShEuI48359ZfPgf
 Eu6XzE4owQGJ2/iQKEvtP2B8+m7AUqhFhzb5TiS+BDDh8Kpz/o9yvcyFl8svDwLizDuhyTreqqr
 xO2auzGR8boycwrd8XNJ4GPNqf4JmEJ4eSS3WkH+AUwOCqAJzSvmNmg2Mixt6JpeGW2X5+uuw/4
 l0mkmobe+mQb2IBofy5ufa9k84OugcOny5/8ORBqyYcj5Pa2wF3ocvMcqXUppdyvnnQgz+kwDtD
 lQ612MIgm9Qz/3FfyzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXzWdZOYunNlfQ
 O9n3hQQRvPvf65vhPRVdJdVtZTTXe4LqD2lN5Ym1s9ZlNA5Skw7jPtrkkE2wNKVd/4F4IscvRMo
 HYcAITXyvKsnb+KoXFo9mozY7mR8JTM=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231b97 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=uWSumr-rqZn6uDwCHqUA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: FslS3b-svVE_ngkshoyzTg72NdScbi_i
X-Proofpoint-GUID: FslS3b-svVE_ngkshoyzTg72NdScbi_i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

vp90-2-22-svc_1280x720_3 crashes the Gen1 firmware on QRB2210 RB1 and
on QCS6490 RB3 Gen2, after a resolution change that needs bigger DPBs.
The firmware keeps some DPBs over the change, as references for the
next frames, and iris doesn't destroy those. The new DPBs, however, get
the same indices as the old ones, and a DPB returned by the firmware is
looked up by its index. A new DPB coming back is then marked as an old
one being returned, while the old DPB is still in use, so the next
resolution change frees memory the firmware is still reading from.
When the old DPB itself comes back, iris treats it as a free DPB that
can be queued again, although it is too small for the new frames.

Look the DPBs up by their address, and free a returned DPB that is
smaller than the current DPB size instead of keeping it for reuse, as
the downstream driver does.

With this the svc_1280x720_3 decode no longer crashes the firmware on
either board: 6 of 6 runs complete on each, though the output still
doesn't match.

Fixes: 7c452ffda30c ("media: iris: Skip destroying internal buffer if not dequeued")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ab52b602a282..7d034d71faed 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -461,8 +461,7 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 			if (!(iter->attr & BUF_ATTR_QUEUED))
 				continue;
 
-			found = (iter->index == output_tag &&
-				iter->data_offset == offset);
+			found = iter->device_addr == uncom_pkt->packet_buffer;
 
 			if (found) {
 				buf = iter;
@@ -485,6 +484,11 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 	if (!found)
 		goto error;
 
+	if (buf->type == BUF_DPB && buf->buffer_size < inst->buffers[BUF_DPB].size) {
+		iris_destroy_internal_buffer(inst, buf);
+		return;
+	}
+
 	buf->data_offset = offset;
 	buf->data_size = filled_len;
 

-- 
2.47.3

