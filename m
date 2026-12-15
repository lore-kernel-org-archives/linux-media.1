Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330314;
	b=smuEoewu7V7gEwdpPcNbGR0mFajmnB/uDPNH2AYhNHrhfsLJg8dg374vwfVm+hfoE02Y
	 ukVF7mzZtd9rICtFnA0MxQYo14XLZBt7QbR/wLCEKocWPa71OZCadugf1t3L2kg2kJTNI
	 pN9Py7DMxBA5uB9zLl0eL9meygZwHrwJd6EbmQZfH4dOSmbbLQMrVCf4N9ty26eYfNWkY
	 Dgzo6UmEAPKIvV2re1j6Pid26v0eK1Cp0xX9OyiVlZH/irKe5LUvPBWfYQC5w+kx0wKf3
	 eKJeinCt56kIGelw1PwpM6BxpZXavX+NxS7Gy6wnwNM00TwjGUyeCUMwlqbwqzzh73Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=;
	b=yZ34dQ7tDPwSn4iBLDfy59p7FwWOVmufr/U4xHbiQ4s5rDEoBjxITA9METe7hXq04fkx
	 gJyuAAiWSNyfLC+cx/5L49t4iivFdhzNE8/h7f4z1x2otb6AOKBDOUSCPZUsXQaEPk7E1
	 1PbrZf9yT8PZIZK4iGA2gvcJYFbFMxZAGHkD2bnvc5yPHyx/Yg3YBo81pnGJrHnLSIpXX
	 KEGSjOfkEOgnTXui463g8PgCJYOGAG0ImS0y+fr59enZpA6QgDwdqpqedplUR/IQ/nBeo
	 yluZP5sXPJZQbY58Zb5nJtydTb/svyChuQ4XLGZ+TqXTIVKVsmemQUZubxb7YgWHJ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kRnLZFvm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEi+SStP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC71D606A6AD
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC71D606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kRnLZFvm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEi+SStP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA8iBO1465466
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=; b=kRnLZFvmmgACZRQm
	eLnIvJrKlMc/EDV1JGAoowkdlNV5lYuBMxw3E9PPUygEZ939AxzvHxEZ4qY4OXSa
	jRMyPTyjCc68ztce4XH+VAX4ddomlEhQ3SI7xB4GZYGnFgKNP6LC0ngSKVeuHtdB
	663dQLAmPkgWxlx57OHIjdEAVbdblqftfoTWL/Pb8l0cETqlktYkMkUKsmgwJps+
	z6L4mGCSIj7+5jAesej/pX2W6Mz5dP06D1pjL0i1/CMI+3ZOf9/YnO8kLVdpD0tB
	Bfg7PzngfCFmNOiT21puVXSF1Qi8pfoqf2ZaBmZgxOlRcxmTFNIp3wCUN/n30bg4
	sV+E8A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41bbq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:12 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5383d650f2dso9021001cf.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330312; x=1797935112; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=;
        b=DEi+SStPxu5ix7m/38P+k0iRPGSoQVXfvGhUrwuLd67/5PhBkbmksBagvyruitZDeE
         QtJViMsFWJ7zsjbLFSRDoecpcrzVktsvDGjUcr02+eNXOinZkVV8JG7P7d1WmTNYIgLD
         6RSVjkq7ADFnywXgvM2oB9GskioxpoykaA0Rwpflby5V57VC3LjriWkQV348HCKel7vh
         p5OeXAmH5EJPVgA09afCqVAdrHJy7husEPbaqytgGDrWRytdSkW8lOJD5f9pzakrTKei
         zZQmbQvkpe3WMODdqsyTWQGegE6zcOLbTZwMR3Yk5OL8BP2nPevJ9e06YFMHUZ1ArtsF
         daKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330312; x=1797935112;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=;
        b=dnSOtxyvUI1rJ6rZEK3UqHJuatV53wzLPgEd3K13XUwr6D2DIxtTB/b4AgvW+hZbtS
         44U0m0YFgzDFql239edHHf3seMc1ZzAokM8x3p+PrOIsfOqa0sT4L5M/3Y3LAcY5BJp2
         F014f8KrYKsOmB+DohNjIJvH7OcX9lTYnwmgfUq/GDgx86RlYlOEFdZL5TrbODIXM/eJ
         AFYJDdsQOA/vNJZJSQsXJNa6z2PHoZ5Mj/9sRmqUOhghavp1SBSHQTb8Wd/pBwAojHy8
         +rXI6/F8FklKS/yj3O1MCcN499dVMc67bXyomXTPUZFqS3qNLOusBdgPamLRI1kX7CYF
         HaKw==
X-Gm-Message-State: APuU4Z+PFi+DCIuA1EgPKYGFN5kR6sr+Tp6AjJaxg2cXIBPNLXyPbuaU
	x82FaJs/ohv9FAYf593NvHq7XzTep591+Z6MhHh38otsDW4pA5jPiTrRurNrTFxsgxhi/XTwAre
	OaX+thrzUkWUu00VCPpyd6dNeZFI/IBVT0b6NkDkxs/NqX0T8J1Lgd9ajloH8hQQiwQ==
X-Gm-Gg: AZFdTZdXGXvOKKX76oOrnUfNy7oVRibCT3TONAZjaVIuhpJDCIc3QzwJovImJD6Ewwm
	JadYuoqn1HU2tbBpGkefSqGvFRdzeWgnrSDlUric9D4Jog3bZN0X9oaCEl6fS8Cf6va9REDDKeg
	mxe3WqGYAxoY5SAt5GKaei65+xklNC3wp2TbSQ+nnJiAUgKkr/lz//tLQVvSM7dmcNtCP8aTKvp
	syouvIZy3PedHZTdcnCZcgsPvX9j7G3gTUyt8t9Jq2LEPUL3hH4aqvKBhAhpI5d86a6LgEPU8pV
	wqL1p0gTQadqeSHGi+ep4F5FFWY+ywKhhIRITCQOMx05+aEBDmG8xXSe070iM/3pgOausi1unOv
	k1dNUsBarqvY/D7XW6Mp2A44gu6FJkEa/dWtRqAXplW6XgMG/P+bjjOm6M8j0kPviEgLEjXLUZ4
	tfd+urRkvMioczLtKCZnCTpSmz3jRkFZntmKghx77wPz48Dfej2h8NRQRrkEFugNybwH7h8H+Df
	ZQuMtOx8ARjB/DxrtUIxiDJOj4q2L6U0jA5uEk=
X-Received: by 2002:ac8:6109:0:b0:560:247e:af7b with SMTP id d75a77b69052e-560247eb3b6mr86308661cf.77.1797330311774;
        Tue, 15 Dec 2026 02:25:11 -0800 (PST)
X-Received: by 2002:ac8:6109:0:b0:560:247e:af7b with SMTP id d75a77b69052e-560247eb3b6mr86308461cf.77.1797330311190;
        Tue, 15 Dec 2026 02:25:11 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:09 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:59 +0100
Subject: [PATCH v5 08/15] media: qcom: camss: Timestamp buffers at start of
 frame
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
Message-Id: <20261215-camss-hw-ts-v5-8-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211589 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: QRfgjrUwB4S7ld1FwhAKTNeNKK2q7zAu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX/XeDdNo1ShD5
 rYl1VqFVwRNcUGN+l6ZLGB9YKng9XNGV2guw65nWNRYY63r3U/OF2NRTri2N78El9FiXQq1Zwp/
 kgJusALNpR+IIV6CYTbE3cbwTApLka//++opb7jyIINrtuR26WQPJgGiLyfViAj74lz7HSHjLnK
 /SE+5cNvJK/UjxcRn+c8tfh+AKBdDexC8x/+oQ/+NmSG+VMgXhHdbO5D63PGPFP0L9a5JOk+1Oy
 L0dcznziRsmPvhm60EKSOJQr/x9ljhMBicymTVLHXdyK/iKrkBxniyNayCJB89GCiElmyDWdqft
 ZBjQO7YJrMWrlWhB2kg2QonGEoMGvU4F7MNjJNgqx7v8H+5Ftnc7FFc/8Q//G7f4E9Z5lxAN1ME
 H+NBSX2om4U6hddYVxHMoiOOxZPI+/6srotMeCwpP6VREzmTON4hhSqWEzj/HRhM1+4zgre2bW2
 Ui300fvJVH73m1IMgVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX5yluAH+Ny/TO
 Udyg9qsWcUqE21h/K0gAKKdrHzKCiLDVyXEKgoXouD37llWDgK/s1CmZ8csBNMkUV14bFOryrBa
 SBLRRKFZNt1qtjjk/hf9XsHWKMAnlOE=
X-Proofpoint-GUID: QRfgjrUwB4S7ld1FwhAKTNeNKK2q7zAu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

Buffers are stamped from the write master done interrupt, once the frame
has been written out to memory, while V4L2 defines vb2_buf.timestamp as
the time the first data byte was captured. Use the SOF time the CSID
already computes instead, handed to the VFE the same way as the SOF
sequence number. Hardware without SOF tracking keeps using the buf done
time.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 9 +++++----
 drivers/media/platform/qcom/camss/camss-vfe.c     | 9 +++++----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
index d5777b93cca97ab6643ab15a9d4627e09cc50208..ac110f399efb7d503f25b674fc35057e0322a65d 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
@@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -490,11 +489,13 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 9b95a64e1b578797162db5b7f1a33c23d6f5e968..4e0a75f5652e6a487ac1feb0747b3a5dea29efea 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -438,7 +438,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -456,11 +455,13 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];

-- 
2.34.1

