Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231741;
	b=5TzDZnRpOF8nZNaEai+qeopxuRuudhikhxhwhWItnGfBnYx6KzRHQ8a0riyLTKiRYa3H
	 tB6eE5G6E1zxABBifTwXdV/6YxTT3ImjLVjCOaP4YqtzZXn0hrmJh6H/rr8HcyQjzaxOK
	 1lhg9g2uCeqLmu3AfXf4Lc1NSEhebzM9j5+sUh/9Mwo5koS9tiB4sQpp2426FAjN24hzL
	 oYHqo0Y+3g+kzrDX+js8WPOv66nszprceRZwtOkqUazcQUYHYBNIFy44P5/wcN4pQcnq7
	 cjgRowyA35qdjaobc3YPKlNueZKeqN6zDtpKk+zot4sGtrY6QV9Oj1uyB+IcKbBvTjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231741;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=34qK8+SXI4Tt3umTkbDze0lgcB+S5H/AO3khs4Z6cyQ=;
	b=jQoddpGK6PFnpQnhHpy2qEJSNParJWq1/XcJPNzu90s0/nuQ5CtPARtoyQtqhSDkRYN6
	 lgp56MuaxnAhAnDeNw8szP4ihfYL0enqd5Tet7TSf0Bp2ee+1rlZKQuU6fWgWNzkHVsJi
	 J5Ffp+RfX0n8CMsAbSBmuLL7I4Sw0bfZTzdRPs+e3yiv2xljk4U3MI6pHBzDIHNYuSLvd
	 GeTK2okS8xsN1/qvvBndMEtTSog9vkdD4F+8ty4lOW/wJzM0ChGUW6e+W5qBE8dz+ZgcZ
	 vajH33X2YV0lv1wzemHW+d79IfjMaXCgi9q4eGulZfGOlXa/zCrV+B1ZkLksl0ELb5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c410dR44;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LL0eNq57;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC48606A32E
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 17:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC48606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c410dR44;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LL0eNq57
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GwnAs2231094
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 17:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=34qK8+SXI4Tt3umTkbDze0
	lgcB+S5H/AO3khs4Z6cyQ=; b=c410dR44rRl+BbMJljLvtnfD3Ur+ieUiDP9A/F
	5uW5V9Dl0ZBwYA2DxPB0ADkokrJqmXtwW44F5LGg4Ma3vuy1IpCA60KI3QMDBtKD
	3elSXR60lx9sBiWBV31xqOHrtuQRMJ2KAZvNmE7buDqWjItzeTXHYrMFlpGxLNjP
	pGUZ4hk4Lz+vieEwTdsMtCDJxSpZZfqbC5tCbFjhHz0fzpu2Qs8qanuZsKwgBumN
	2dDiFJiqSxcguBLt1zAfQAznKnD7BaiOuBs2se/gDWfK04h5iaDUy4VCBPTXN4A0
	lNhYi16G6qbkKnbRxLggbKB18KgNDQbubkZyysRDxMfzHPiQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq1bgk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 17:15:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so2583295385a.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 09:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796231739; x=1796836539; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=34qK8+SXI4Tt3umTkbDze0lgcB+S5H/AO3khs4Z6cyQ=;
        b=LL0eNq57RL1G4XqjJEzpsRwrC2vFLd40x9T2i7Jr+2gCWL/SDdA3ZiJANNuUzcMdCP
         9sWQX9iJnSvULJRRsnMhwRJEOszZazLoVjoyqp7CJf3UV1K0t1UX89g0k9/a2Bpsipr9
         ZlN1O/FYVnmM/uanVYKJsGA0zdE+fLOOj3QH634Pm9anQLgnhHAbnsbJUb6vjdcCCDmf
         iXANGdUo0A0k/BjmqnJwFyV+2ZAcTq+T61pL24Pp6olchYEUC0JzqFJRDoSA1QsM9Xay
         ocHM1mqpsczEfDEAZu+WNsOKNLX0Jgpdy29QA59lwXv/hNy4H0/92Com2vOxI++b2dGr
         WwSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231739; x=1796836539;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=34qK8+SXI4Tt3umTkbDze0lgcB+S5H/AO3khs4Z6cyQ=;
        b=Yy1TNq8Ho+qn4irhGZMz/yJzRXubZw2BayPak3XLrfvIg7KpB5MKM7txWFE75zuBJ3
         VfEr1FRVnNajBsTItKrJSdJ/tkNxsCpn2pxzzPNNWBrlNB2e1p8IobISuDurKxdDrTCr
         dRjTpLLKY78TwxJ9kJiSasfTI9H5xUVEoc4mMZPucHXdR72kZOzm8+8Tk7VEhsRQLJNn
         JiCbpMq8JVRKBdCosPwcxou0T7At4hy98OhysZR5QKXfkINn+9yswWxMYPasRHM6RpJ1
         1ThCm39MBORAS6sTQQiOJTp7/ohEdEJPDEyTyIn4KoUdreipnkidhsG2UWJjOTemzRrZ
         zZ5A==
X-Gm-Message-State: APuU4Z8i6istIdaJ8DDTz0x+VrbRaORKG5+hWVo76F6odx0gZToPo8Bh
	HkGNCstOdZHYICIle24YEzx4tM6gUEe+TIN6yd+uJxMWf0iu21G4Ugl6GleFnsKNCWYjESmupiV
	kxRDjE2WZ/lJkkQjV07f+JP5jP3tRcCjWgozILGQx5ha7KTGCc9HkU0Pqwzbf/Eei2oYq6Qu1b4
	AH
X-Gm-Gg: AZFdTZdHx+LKeIaBLDcAD2sRlk843Rm0IbnDsPiFEHLoXtnqURxUWQ2OGOnxLV6VTXA
	GGlZnZK4nwDd5MnYjaoEai8tArqrdCIddxSQmMJmM+59yNeyz2aU3MJ3k4aF31zleDt06HxoCMO
	yfrzGeq5XH8Ivj990vcQIfYPQctAXx8hgdMQ2eZLyND1wSLQ/gn5rcOjc2zZ8EVbyW/fZSryUz1
	gkMv5kv5rP13jw4u0h3G6i1n5GzR1lxqi9vnf36RGtm5XWk1Haak9xKiFD5ic9+Y6B+qyxtIXdb
	t8uMBJSoCB/tR99AXo/vAy/qKXN0Qa+Qk+nHNR07boPc+uS+ho7z74qOAeoW2BwZXegg/FxuXRQ
	7vV/w3nBF4auRmxetc26jKWB6Vuf4CkDcqSa1TsV3k8d6MTAonBRzXxIK7Xs/dcKbgYbXzHH9JS
	6bRLw2XDpbadJOiawODXPEqUG1E0F/Nh6VhKny4CLChM/9dwpknGzn77dKOZW7Gs/rKsDpaHRpk
	ePAB9gBqwVrCThqYBUFMWnKzzgg
X-Received: by 2002:a05:620a:1301:b0:93e:c12c:fbbe with SMTP id af79cd13be357-949bab4ffd2mr7571906485a.75.1796231737756;
        Wed, 02 Dec 2026 09:15:37 -0800 (PST)
X-Received: by 2002:a05:620a:1301:b0:93e:c12c:fbbe with SMTP id af79cd13be357-949bab4ffd2mr7571896185a.75.1796231737006;
        Wed, 02 Dec 2026 09:15:37 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm54703353f8f.54.2026.12.02.09.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:15:36 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 18:15:35 +0100
Subject: [PATCH] media: v4l2-event: Allow drivers to provide the event
 timestamp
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
Message-Id: <20261202-sof-ts-v1-1-5437ce4b3933@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADZSEGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFbnJ+mW1Ksa5hqYWZhZJySlGRqoARUXFCUmpZZATYoOra2FgB6cgT
 PWAAAAA==
X-Change-ID: 20261202-sof-ts-1e86823dbb50
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, gjorgji.rosikopulos@oss.qualcomm.com,
        bryan.odonoghue@linaro.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10523b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=TtxWlH5-b3U2hsFWeNEA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfXzBXI8aqDqOa9
 6jaCJ4szzokj4IwGp9baCasezcxK6yM7UgxZ64TqnNXoOyJ9PhHBIaHFEWViCk6Dhk81/G2AmiW
 RGC2/9aGSRRuAx+q9udUgBWvqPNOaIw=
X-Proofpoint-ORIG-GUID: sV58zz1Vr3AB6Gj4VucTrdUQN0AVM0kN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX53oAwjVuZSU9
 pOaqZPA4ROzkCe7BjqVNNZtKIM1xbk46y4xm+dXtV+RZVEwEtGxuN09USFYncodn8tnt2SIxp2H
 tHiHP8aJwlAJbcPzgwtJcziZE2ahv+hqa3M4ISdkolJAGmHJgRP51Zc1no0xP9z/QhRbcmsnkVR
 XhhJr7HuqUqUWtQLXjvHoKa+3ZrPaC80EXDG6ka+YPgRIPi/KYXb9Tl7mArCsKgot5XtAcUmKHu
 QH/6nKo/NMZT/9BFx3uY98R0+oInERGGJbtbUsjtYvZm95lE9HG82o4zU1CiTaaZY1CxYBLivpA
 P5irJOm+u+UFewftoKNhBcqWrQSlms25gf3s/rOyJGtA5Qd/moES/FXKwECqq78KSAGOrZUB8xJ
 APcfb2oLNcPO6tHQ9gZ8YEQMcTGFEHG5dYZnGIRGO9xKiRhosAHd9/R9lGMOJyZi9X6zzIidNeG
 eEttLeveSKPOFhmFKeg==
X-Proofpoint-GUID: sV58zz1Vr3AB6Gj4VucTrdUQN0AVM0kN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020068

The timestamp reported to userspace for a V4L2 event is taken when the
event is queued, which for an event signalling a hardware occurrence is
only as good as the latency between the two. A CSI decoder able to latch
the start-of-frame against the system counter knows that time to within a
few microseconds, whereas the interrupt handler that gets to queue the
event can be hundreds of microseconds late and is not consistent about
it.

Take the timestamp from the event when the driver filled it in, falling
back to the current time when the field is unset. Drivers have had no
reason to set it so far, and every in-tree caller either uses a
designated initialiser or memsets the event, so the field reads as zero
everywhere today.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/v4l2-core/v4l2-event.c | 15 +++++++++++++--
 include/media/v4l2-event.h           |  8 ++++----
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-event.c b/drivers/media/v4l2-core/v4l2-event.c
index 17d3c53c0d93b3f5fe28db6e2243935d3c17ed38..c63891d7d80bca2ab2b278ee447bd6021dbf3db5 100644
--- a/drivers/media/v4l2-core/v4l2-event.c
+++ b/drivers/media/v4l2-core/v4l2-event.c
@@ -153,6 +153,17 @@ static void __v4l2_event_queue_fh(struct v4l2_fh *fh,
 	wake_up_all(&fh->wait);
 }
 
+static u64 v4l2_event_ts(const struct v4l2_event *ev)
+{
+	struct timespec64 ts = {
+		.tv_sec = ev->timestamp.tv_sec,
+		.tv_nsec = ev->timestamp.tv_nsec,
+	};
+	u64 ns = timespec64_to_ns(&ts);
+
+	return ns ? ns : ktime_get_ns();
+}
+
 void v4l2_event_queue(struct video_device *vdev, const struct v4l2_event *ev)
 {
 	struct v4l2_fh *fh;
@@ -162,7 +173,7 @@ void v4l2_event_queue(struct video_device *vdev, const struct v4l2_event *ev)
 	if (vdev == NULL)
 		return;
 
-	ts = ktime_get_ns();
+	ts = v4l2_event_ts(ev);
 
 	spin_lock_irqsave(&vdev->fh_lock, flags);
 
@@ -176,7 +187,7 @@ EXPORT_SYMBOL_GPL(v4l2_event_queue);
 void v4l2_event_queue_fh(struct v4l2_fh *fh, const struct v4l2_event *ev)
 {
 	unsigned long flags;
-	u64 ts = ktime_get_ns();
+	u64 ts = v4l2_event_ts(ev);
 
 	spin_lock_irqsave(&fh->vdev->fh_lock, flags);
 	__v4l2_event_queue_fh(fh, ev, ts);
diff --git a/include/media/v4l2-event.h b/include/media/v4l2-event.h
index 3a0e2588361cf451b3dbfc63dfab99550d13cf6a..9cf05cc2b72f355908ad4638113d3550286362f5 100644
--- a/include/media/v4l2-event.h
+++ b/include/media/v4l2-event.h
@@ -100,8 +100,8 @@ int v4l2_event_dequeue(struct v4l2_fh *fh, struct v4l2_event *event,
  * The event will be queued for all &struct v4l2_fh file handlers.
  *
  * .. note::
- *    The driver's only responsibility is to fill in the type and the data
- *    fields. The other fields will be filled in by V4L2.
+ *    The driver's responsibility is to fill in the type, the data fields
+ *    and optionally the timestamp. The other fields will be filled in by V4L2.
  */
 void v4l2_event_queue(struct video_device *vdev, const struct v4l2_event *ev);
 
@@ -115,8 +115,8 @@ void v4l2_event_queue(struct video_device *vdev, const struct v4l2_event *ev);
  * The event will be queued only for the specified &struct v4l2_fh file handler.
  *
  * .. note::
- *    The driver's only responsibility is to fill in the type and the data
- *    fields. The other fields will be filled in by V4L2.
+ *    The driver's responsibility is to fill in the type, the data fields
+ *    and optionally the timestamp. The other fields will be filled in by V4L2.
  */
 void v4l2_event_queue_fh(struct v4l2_fh *fh, const struct v4l2_event *ev);
 

---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261202-sof-ts-1e86823dbb50

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

