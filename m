Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512359;
	b=P4FpwZgwUNzIXxclG38Iod+iGgPjpB6yHccEXxBi4LrnY1Gic5lgcHGaVzqo26o48VM/
	 ksprbDifwPWCxXgczBTYLTV7QS21t7MwvCpPAN0h6815lJMNYwsmefBr/lXuVsE9FFVyG
	 TryitARqW6AjbGYExfSX/9GMcrklBnyL0v0WE/0WnL161xFHJFT00+kPM1QetCp2WovG4
	 0HBqVCqAN01p1FFj8SDU1BS0MiayvrdOfdBJI9cGs27ctW8wNAD8mvYhLgriEco3oeXyS
	 IkxcV2DMhR8CvJT1QnYUU41+oMiJz/M/GcRnsZzUI09FIRqLig9/HFSIqoPXWByY3jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H000/jwmlhtocmhowFUjZs6Bs47mBCnGXAx4yGIy2V0=;
	b=FNwKQyWwf9ehpy5qGqHEtpxfqMjJ0QAB2DsCK1sIVQ3roW0oHIrDATn7SP3C5mWLEmGz
	 lpEZ0agQ8ywPD8lkRwr4yujS99tVhCbPBLeUXAbPqRCBNJ0GhZZ8lPy8TGxDjNtFiyHSm
	 vSbtNVITNJwBOAZc6ePHQuZ1EgHawwlGnPcW17abFBoD+anJJ9pzb/OHI744Xg6J97B7C
	 If4m+7FbZyxDB9jmS0tIJnaFwfCuZUbq9Y53lov6tBHS2APqZEPF8WGusXmj23rs0/gWh
	 eolohFKOTEXp/mt07ywAQBbKOdVSnF7pkFJbH300jwR7qXAb8doe18Gr89HM5TVI1xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Mjh/qAQ3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pg8GK08Q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F291606A681
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 23:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F291606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mjh/qAQ3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pg8GK08Q
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K64RB919038
	for <linux-media@vger.kernel.org>; Sat, 5 Dec 2026 23:12:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H000/jwmlhtocmhowFUjZs6Bs47mBCnGXAx4yGIy2V0=; b=Mjh/qAQ3Am5lusx1
	wIlW3eUJIj81jkZ8+GvCzMvbZvlgkoJoiVCJsYW8ROWXDMrtwt0F+p8qrERSgGsy
	Q4WUjP1CzbDhl0h0Me45t77/DEH1u8f1tbYt680of1sBYy9eQc0L968mHj+T7g00
	srvbCioevRX7nr45Sh0rl0zJOkaKWHswn9OtQZDNtodhJ8o7nJWcgPscXadf+taz
	GzzsAuyZFM6q/3muYoMDcWdXKW33wXOddXb48cBRHXZI3ChB2f6hGGiMgGPG9rwo
	YQKfa7FfZ/VAcgGKnjAwFbAH1Nt2dyy9P2wBu37YqrGImInNa6jGTx6LvQTutGoR
	No31RA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshj92c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 23:12:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844cb60so393722185a.0
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 15:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796512356; x=1797117156; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H000/jwmlhtocmhowFUjZs6Bs47mBCnGXAx4yGIy2V0=;
        b=Pg8GK08QfPpZNo3vRBKUXMNXF1q0/Da9XVr3x1NV/nYAyXZ90nROOXpJs8caMTYf7R
         gw/6XYwznToPKXPivRzhafo+dhuens5IRe9wIv7oExOWX/fNVLi4EXRWRUg3UVda2G5y
         mU8BGJWu2xyIhaGF9T1XLneuuLx+gv7pljrv7cJB1q1p213c8lDuM8JqaYOFL6zJ7tiG
         +OK8rh1iN/Fz0MlN6EFenKtH49OqIhvAoySyApbAPQJlJ/2FtNWZV++slhbxcu/20dvs
         GtbTRUGhkEH0BVuE3+pW8AJ39gmoZf+7kqd4h81jrnAWjE9wIWYUU7SMmT744FPX3x1H
         ejeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512356; x=1797117156;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H000/jwmlhtocmhowFUjZs6Bs47mBCnGXAx4yGIy2V0=;
        b=TJygcO2LFENwLRTZy5a8TiKJemdkioN4/bvYU3K+sI5C7iEnqNyE6N6yeEbrD/YloY
         LziBF9tNJsktZDbPZXnmYIxqp9/9PGEM0jyauxYQaDVMwa8VdiTEXOqawK8HsmTxrPa/
         S2GCXMrnTZlHST/fd4txvkn0Nmd99Am9iWlNytlO1+By3xc/JgmJVnsS1ZD4OzMIUae0
         HhTgiXwQfbghy6T1jRtxMa1MD2lQgOWkXQAuLQGs3pd311ZI8BvLNf8I1b9bKkcBh1Rw
         P4a4vVbIz4v1ZmZipnHaNjxS0NVPUpcwZVHi1OLGneQK05PDT/YN7NtJankEbezSEJNr
         0XiA==
X-Gm-Message-State: APuU4Z/BQOH7ZJUzzZYEn8Ekanwk/TXtm4ZiuChR1KHUpBhsERrqsKYb
	o77jSfVVJGg7UyzllPCBxxxLN0w3W+ltRzTaQ8YKbAim4wwHCFAtW/HvE8Z71Rr1XZKjae4t1MQ
	bet/MyI1DjHG/0hf7NOePWDxMxW9DYAizbRoEedRADExL25Ce8MmZgg0mpl/k0clo/w==
X-Gm-Gg: AZFdTZeLoolNGkX1YqkCV6rMfPc+vAQ+c+LvCuU62bKwG0W8QAr/wyLdaG1sBbF+XPn
	H89+oQow98YAH8eyXhN/O47QraDmtBraRsTRvrvOwGOfQhqnsG1tei3JAtKmBZ/RxNU5gBJyl4K
	WjFsJ1MqaOsbnUoibOlueQ4XV6IoIHo4bGTTw4Cg88w3e20dkypuJGPu/qK6gbSektAtRC2BTkK
	97pKQkkR7UXI27iAgwhMu46fW+4MC4X5DkMenIZzqRXkBK+Y3vQbg7MOlVaIM84eY6AZ3YTI63C
	rDi2thGpOCVZI3+e995Fy7yjSSSUUNoRUq0Dmy6ks3KHfNSWFsfIkMbfBhbqCc/UWhGTFAVuDNE
	wE1QpuKIgSKdvLZJApt0jzRqvgHYoT11coWO8wNc7alPVlAIUeIl+kJwobTKMQQXksuzGUhqlul
	Fc0LhwHbv2dzCfiChY32mw0UWMbeM/pBMYLwCIp4jJ//UjaLFHHi/KOvVCu+odow==
X-Received: by 2002:a05:620a:49e:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94a722d2240mr1144828485a.24.1796512356573;
        Sat, 05 Dec 2026 15:12:36 -0800 (PST)
X-Received: by 2002:a05:620a:49e:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94a722d2240mr1144824985a.24.1796512356077;
        Sat, 05 Dec 2026 15:12:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm528447e87.77.2026.12.05.15.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 01:09:50 +0200
Subject: [PATCH 4/5] media: iris: size the encoder buffers for 10-bit input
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
Message-Id: <20261206-b4-iris-gen1-10bit-v1-4-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4619;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IUhlUMuumeqzQO8yNfik1My1yQP3soFxdKaQEUHljxk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrFJpRSQrMacxGNtzdpo7I9Z8r/llfyeZ+0t8dr
 relPGlrJueJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxSaUQAKCRCLPIo+Aiko
 1cBLB/4v+IMbi9ColcD7MqITFdyHkx+tjA+O9hlWkvgBeBbr8KqRwDzSOcSVxPAkS0Vos3/EULw
 ynSz94BavQ7vZ1PQvrxfAoP6nQpAdBGTzDZKolm+N6G0zYU8AhxJ2SEpiCY6+kZXDuFdaTm+r5E
 BPc8hLrXSj8SYGpuv0udVcJ7i6vgQ62vGl0DZ3gok2etVU8vFgPvzDzokA5rLs65ysFf9ZhOw5C
 WpGb38zZ9FIwg2ng8IBKbV+U+DckjkmqC3xR3MDXDvwRHJaI+SodcqOdU6wk9hbxhVLrgPLsDQ3
 UxUCacs0pRI6q5WVjUWv44m+WnMcedRN7RF6eZoAc0tAcqt+
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfXwrbK4YsRtREU
 E9OxWEkJSD0Lnn0yytz1x/aLNZrOPhd5rMWQJ3gosNNlx16ZVAHlOYQWmd9BhwRIiz9NgL4TxKh
 8mbxM+sA+w80h6BwcllulDq4d0gjkRM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX8fdKDRGKYTFt
 2mzAmD7YB268vBMCvjaYBqYuDUXT/IwGLSkgzJA5+P35KW5z5kbDqbXOB3x6Ts9h9bTGttaX+cI
 swcGp8Im4JWkiiTOS3sY9vubhsm2M9al7sYF1Tx3qkZQzP9FLV9qyQon/JNHGh4bNCiiM8o4K9Z
 5/ST4D6jmNyC067nOONgCvL7E8ClYKyWIDaWN1h/bEaECZjgt1vYu6HoMaEXA3UaqN6e5IQ1dAU
 6Hus7LPc1f3AiEG3lI9x48Wy5D6FBMv1gXvnzT8DxvmmNRbMq99r9bDxPf4YpAq/wpgPVpOdFUG
 SpoFOJNj7Hpz3612ZK0eIsLjdUcqpqTfry7P/40GbQ5YwyKcIsPUgtSdc2UoMv0Z12+TYa/ZbqT
 cuENMH9jqVthyIEwTxNYovjN7L0xAepNTlsz2oPa7BPAPyRjpyZF8SU9FBQ80seLQXeScjisBgL
 zveF5ydQMTVgx4gqXbg==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b149a65 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Bw1ukwOnCJIiFQ7bcqcA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 44v_S64N1Z7erCMCtfSuqOt4USJS1RYV
X-Proofpoint-GUID: 44v_S64N1Z7erCMCtfSuqOt4USJS1RYV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050092

The encoder line, scratch and VPSS buffer calculations take the bit
depth into account, but every caller passes 8-bit, so a 10-bit encode
would get buffers sized for 8-bit content.

Pass the bit depth of the input format instead.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 36 +++++++++++++---------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index 47388036d1b6..95567f403721 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -1769,6 +1769,11 @@ u32 hfi_buffer_line_enc_vpu33(u32 frame_width, u32 frame_height, bool is_ten_bit
 					 frame_width_coded);
 }
 
+static bool iris_vpu_enc_is_ten_bit(struct iris_inst *inst)
+{
+	return iris_fmt_is_10bit(inst->fmt_src->fmt.pix_mp.pixelformat);
+}
+
 static u32 iris_vpu_enc_line_size(struct iris_inst *inst)
 {
 	u32 num_vpp_pipes = inst->core->iris_platform_data->num_vpp_pipe;
@@ -1778,12 +1783,12 @@ static u32 iris_vpu_enc_line_size(struct iris_inst *inst)
 
 	if (inst->codec == V4L2_PIX_FMT_HEVC) {
 		lcu_size = 32;
-		return hfi_buffer_line_enc(width, height, 0, num_vpp_pipes,
-					   lcu_size, HFI_CODEC_ENCODE_HEVC);
+		return hfi_buffer_line_enc(width, height, iris_vpu_enc_is_ten_bit(inst),
+					   num_vpp_pipes, lcu_size, HFI_CODEC_ENCODE_HEVC);
 	}
 
-	return hfi_buffer_line_enc(width, height, 0, num_vpp_pipes,
-				   lcu_size, HFI_CODEC_ENCODE_AVC);
+	return hfi_buffer_line_enc(width, height, iris_vpu_enc_is_ten_bit(inst),
+				   num_vpp_pipes, lcu_size, HFI_CODEC_ENCODE_AVC);
 }
 
 static u32 iris_vpu33_enc_line_size(struct iris_inst *inst)
@@ -1795,12 +1800,12 @@ static u32 iris_vpu33_enc_line_size(struct iris_inst *inst)
 
 	if (inst->codec == V4L2_PIX_FMT_HEVC) {
 		lcu_size = 32;
-		return hfi_buffer_line_enc_vpu33(width, height, 0, num_vpp_pipes,
-						 lcu_size, HFI_CODEC_ENCODE_HEVC);
+		return hfi_buffer_line_enc_vpu33(width, height, iris_vpu_enc_is_ten_bit(inst),
+						 num_vpp_pipes, lcu_size, HFI_CODEC_ENCODE_HEVC);
 	}
 
-	return hfi_buffer_line_enc_vpu33(width, height, 0, num_vpp_pipes,
-					 lcu_size, HFI_CODEC_ENCODE_AVC);
+	return hfi_buffer_line_enc_vpu33(width, height, iris_vpu_enc_is_ten_bit(inst),
+					 num_vpp_pipes, lcu_size, HFI_CODEC_ENCODE_AVC);
 }
 
 static inline
@@ -2051,7 +2056,8 @@ static u32 iris_vpu_enc_scratch1_size(struct iris_inst *inst)
 	}
 
 	return hfi_buffer_scratch1_enc(frame_width, frame_height, lcu_size,
-				       num_ref, false, num_vpp_pipes, is_h265);
+				       num_ref, iris_vpu_enc_is_ten_bit(inst), num_vpp_pipes,
+				       is_h265);
 }
 
 static inline u32 ubwc_metadata_plane_stride(u32 width,
@@ -2135,7 +2141,8 @@ static u32 iris_vpu_enc_scratch2_size(struct iris_inst *inst)
 	u32 frame_width = iris_vpu_enc_get_bitstream_width(inst);
 	u32 num_ref = hfi_buffer_get_recon_count(inst);
 
-	return hfi_buffer_scratch2_enc(frame_width, frame_height, num_ref, false);
+	return hfi_buffer_scratch2_enc(frame_width, frame_height, num_ref,
+				       iris_vpu_enc_is_ten_bit(inst));
 }
 
 static u32 iris_vpu_enc_vpss_size(struct iris_inst *inst)
@@ -2145,7 +2152,7 @@ static u32 iris_vpu_enc_vpss_size(struct iris_inst *inst)
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
-	return hfi_buffer_vpss_enc(width, height, ds_enable, 0, 0);
+	return hfi_buffer_vpss_enc(width, height, ds_enable, 0, iris_vpu_enc_is_ten_bit(inst));
 }
 
 static u32 iris_vpu_ar50lt_enc_vpss_size(struct iris_inst *inst)
@@ -2155,7 +2162,8 @@ static u32 iris_vpu_ar50lt_enc_vpss_size(struct iris_inst *inst)
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
-	return hfi_buffer_vpss_enc_ar50lt(width, height, ds_enable, 0, 0);
+	return hfi_buffer_vpss_enc_ar50lt(width, height, ds_enable, 0,
+					  iris_vpu_enc_is_ten_bit(inst));
 }
 
 static inline u32 size_dpb_opb(u32 height, u32 lcu_size)
@@ -2452,8 +2460,8 @@ static u32 iris_vpu4x_enc_line_size(struct iris_inst *inst)
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
-	return hfi_vpu4x_buffer_line_enc(width, height, 0, num_vpp_pipes,
-					 lcu_size, inst->codec);
+	return hfi_vpu4x_buffer_line_enc(width, height, iris_vpu_enc_is_ten_bit(inst),
+					 num_vpp_pipes, lcu_size, inst->codec);
 }
 
 static int output_min_count(struct iris_inst *inst)

-- 
2.47.3

