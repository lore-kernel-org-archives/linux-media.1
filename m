Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975358;
	b=VlW+U+VUQb+DsTFfGAkwNrZPGP6f+41W4bWPzYLSyVItwWnk556hlotW9ohj6kBfiDuq
	 lrt9aM4Tcf9vclPehu4XfHQ5nhpT0OhQjNg6DQNd8nds4MeHt96gB9vTEM0GP/GQ/qE9B
	 M6FkIEwNQ4MWnGhX91zCKNgL+5fZMWEiwz1nmAt04yVYJin6Ed5OMXCvjX9/9G10DvPj7
	 HlRevqGapPd+Tdc3/hXOK48CkIpisDGV4E2OgGZt50h2+fOU/Mjaj5bZjmfb5b52LObtS
	 NZq0Rnwrpbo2fCYdzU4oV/u7uYOL4XKCEynTFsngrA+4ryg2Jyg/pj6XHD4lLwDML3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975358;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=fSYnLSVW2+DM+ahE8OvpKxoBdO88hHAcYVFKH94sWtA=;
	b=dooZp/ny/pnPfOuRfFHbSjToRHYbdV+gg6KTG2dWDKMTie92vbkr7Kil3yQyktN1u2/s
	 NVB/tsfxuZ94Nsi7gNfkAaYsN0AfiFAUBtpLOxuVACcpl2r+p3WtSuROYV8EWCLobBcos
	 G3Y3lxhBurQG4sfPnoXbe76XhS2La3nPri0cteQO7tcgap3sMgFPG9ZHWShhTTKs+mRIR
	 9nHBrQN/86/ZftckkpNPjbSiV8hddSO0ao74+pwSd74Ed42BY9w2spTBWKF1k3sp0U0/Z
	 o34JPCOvH8mMKdBepkrsnPqMFnbmBOcMZo/n93gwNUvggsCmCrhk4Dt2FHG8Wff+nQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E65606A31D;
	Fri, 11 Dec 2026 07:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1796975329tfa06a060
X-QQ-Originating-IP: TWLNijE8Ayld4qqk502LM6kILrMb1AeXb3oTzO9889U=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 15:48:46 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2244820364198984395
EX-QQ-RecipientCnt: 19
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 15:48:26 +0800
Subject: [PATCH v3 4/5] media: iris: Preserve timestamps on error buffers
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
Message-Id: <20261211-iris-va-fixes-v3-4-41b1b1b554d4@radxa.com>
References: <20261211-iris-va-fixes-v3-0-41b1b1b554d4@radxa.com>
In-Reply-To: <20261211-iris-va-fixes-v3-0-41b1b1b554d4@radxa.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 dragon@radxa.com, Chris Obbard <chris.obbard@oss.qualcomm.com>, 
 Deepak Sikri <sikrid@qti.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Loic Minier <loic.minier@oss.qualcomm.com>, 
 Jason Pettit <jason.pettit@oss.qualcomm.com>, Xilin Wu <sophon@radxa.com>, 
 sakimidare <ssmzhn@163.com>, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1358; i=sophon@radxa.com;
 h=from:subject:message-id; bh=vdf/xCe7T0LZ/Pkuqe01b9OLBykn0hkJptSR34kuB6E=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnSqy72bkz+8Xap+mHGvWq8Jn85Jt053uS6ri0ncWp1i
 OfLJwKaHaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACbyoojhfwmHi9qRixKX2gTU
 4+9e95vTwfLF59s97dnfBayubGc5rcPI8NSY1ywjvet+pELy9OIHWw/rB8VySVucunv+oOyy6Vz
 pHAA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NWLpwLZrMWrIBzGvxVtMu8MO8t4cHCRISIg+LwV/FIMnGoOp9Kl24JJ+
	p0GQuL7/cZp/50mO3W+EKX6INLiNwDEWtDNS0ptVOHVj6RpsgEvDVhoUH+rSukfuN/BXY0V
	Is/zAhAZNaWUSYQEtUPC0eOft9Wcmblnf+odEmlWe4DIcv+EdqQAsy4Shh3bwaZo543BtXG
	XSzOAm0XQrCvpTrOH3AciXQ0jRaKG/BSg4e959NY5HMQEGus7kNofAXGQYYvO/b4wJKpc4J
	t9stsOLBtGHVKREWGxfrhwvDEHjPC1keHEn581zmzSSr7Q0xIvga6cBbE5awH/3EK1L8g4R
	jQ1mEttOYnla3VecPDMeP3h4mg3Fy1x7H+3qTi7P38+jkJoAHlRnsikPuPH7s2xcxhhBOkc
	Mab8UdwZSId7MaTrX82aX3ie2+qzOouzgm56mZtSbTYaK+ebdgKgbxHUgimacMvf1KHfmDz
	gisAiFfX3LMJJb87RFlvI1GpQZGQ4EYsDFQT6GiL4v7nruwDu6ye9QsmfyAhBLTex2rp64P
	MSaTL/5FHNufJFxpqguGDgvbmZpjhbQ7IWjS6jpTpAGMbv/mXV7hmTUEC0Vb+Mot5ABXOeo
	S1NVCGxPHriG4SJgfm9IuvKL+4kQYyRn/e2TmsTW04yjRBXQYQLUlQutuAaA/t1NGjrvGK+
	S3XYymzaaqfckpRJhUNwU387ZVGy8OraGjNXCigga5QnNhlCd7Ew/kjSThn14OsSrga8fBF
	Qgrv/UaiohWPCxYyugq7bRjtwb3mdVBS7CbYh2aprqIi5e3KcfQTjzlvkYNwcwcLhHxvaIa
	IPbnblHRJkpxUuX7vVCzvP2+W3+wdVe5YVDJVbei0/eA1s6myAeCSwDCzjdF8bFUf8GDPE9
	7Sj+MWUozXi1keADfb/pViSdWw53Qsr425vZgxaTSBeiy828I2Skq/4Jw5iui6V5Pg5gm6F
	26k0VYH3HFz7YLH+XqfXo5AJJvJS8Lfi7+yvKKkaHjkBTVJTaJZNQzZ6OvYXFQ9ZrEo5V25
	4K/VU0ZEroxk+gKHlOoQwF/E8UJk4=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

Clearing timestamps on error buffers prevents clients such as libva-v4l2
from identifying the failed picture and can cause synchronization timeouts.

Preserve the firmware-provided timestamp when returning an error buffer.

Fixes: b791dcfcba3a ("media: iris: Add handling for corrupt and drop frames")
Tested-by: sakimidare <ssmzhn@163.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..f790483d13d4 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -899,7 +899,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	if (buf->flags & V4L2_BUF_FLAG_ERROR) {
 		state = VB2_BUF_STATE_ERROR;
 		vb2_set_plane_payload(vb2, 0, 0);
-		vb2->timestamp = 0;
+		/* Allow userspace to associate the error with the input frame. */
+		vb2->timestamp = buf->timestamp;
 		v4l2_m2m_buf_done(vbuf, state);
 		return 0;
 	}

-- 
2.56.1

