Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922074;
	b=j9rG+GXAMQXc72UkdXMWRcVBGce7d4BcF4MlvqInnIvbCnUHOzmCYIpmyfsIsr068ZE2
	 8lnI6fgx1g9GTQPCPsGd+9r/V/qagXr5pG3jL8OCk0c4lzhqbFXS70mgnztG15AhcYpp1
	 UbPA6ClmcrIyi6jWg5DFFX4rP4n/xBOtMnxPPqMh//5xy78FTetA2PpWlmmGOJwhz8hP/
	 EOB1bUxaGIXUJcXwO+5MUykpI3LYxsk/WXTyBG8D4cInYch23nbl/9ICLUbNXCKyxpNdx
	 W9izun7MA9uNvHtiYSLKVo0dTiYJfqUUtPDvzaJc1LhSzqP5y5wGLdYv9lrHvCriS4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
	b=jvh91HnFG2dz6L22MelMilkRgn8uPw3A4Lc5U+lymQPU/2NCxAlWiC+1idNp/83z/bJa
	 N+kVLvmnDqGvfqUk7dn4ihVwwC9dxrX3kkSd+9k/nnCc/gr6e0OhcuNB5/TkrTOHo8TW/
	 PDbTpECI2G7GZ8Vj1YhWHmqhbbPlNnvaoOnAElyEPZT9CrEKnOeYFqccJ27JWgfObQ0Of
	 Mi5ZwTGw/YzE6RepvS3dv6vgGvGKIGO82+qtzMnWZXl69ZeFJhFYoUPHs6Vbj5tDGFEOx
	 Wpa+zRw51Fk+9SdvDAU868JBy6DKCYx/cvkSpeGi4ySDdwgiHfK5Q+W1ZH366jo6y6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ+uurXh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdVzgmKB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76F6606A333
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76F6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ+uurXh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdVzgmKB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VAWM572109
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:47:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=; b=SQ+uurXhDGsIIzbx
	hnqb3cen5Y1MrNmXOMFhfrUb8jsB4OtznKiZEH7NMyAvp8U6FyxhJBl1Kn3XWMV9
	E8XZqHrb9TSE93ImOV0B2nSWwoZ1EpKbMgcS7srylZaIU01yi8itpj9wOvpi7Xz5
	nn67rB2vvSrPBWYMH9pCUJgHSFYUe0POF9WIwk6/oOlNCtr9DnbBqr872uwRK32r
	7OlIar4eVMyM0FBeiP2Q5T9FTqeJxCpt5Y73ZYqIyrfiBx7rVJO4GgytNb5CU+34
	YJMhROMCHtLs0sChaXWT1bJYnSGmSgndzd68Gr73QKmqedGUireaEkjL1Fb/nDlX
	jQL7RQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0ua1c5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:47:52 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso459034b3a.3
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 22:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922072; x=1798526872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
        b=cdVzgmKBJoelfKjFzAoeW9/XdRsl6bk9XUIaA1cUPngbBe7i8ShiC6T7daptaQNu3Q
         k9HUuPfrR15SQqLMtwgOHeMY6Cuc3r8ta6ONfb+vFxibcVNx5pR91BT4pRsrdLRnQynV
         tbjmT19gPE18bZFRYjel4YC2Sh5JaCWz/MgFGa8AZfeAQ0ItbZewEahr/xgqg/bdGvRj
         lYpmBByq5uCtFdPkLPdjysRER79JKpqDarkh1PuNLrNxB5/bz0NYd2XEJSNoPDu2ELdj
         bgqIlW5F2aWaWT01xA7V22pnDvUdP0jLW6Kc0ikpu0rHnT+mWlnmtaJtp5lBSm2AaqrP
         QoCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922072; x=1798526872;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
        b=l3KCUtb0IZoef7FSoSX56RhPDceRHgBjE/V6/OYs8SQPCU8UgoyuJ8Nr0YrqLgtr/Q
         L5v5AUCqIHeRc2KV+iYn96HP+ELkpqIOh9HB9+bxHW08pezxKbPKNJwOmY5sKsuZz2yg
         S41tkvwPhCtm3DvCxwT+ciXlneIKwspOH6MFARqEJl+1WxWp94EXUrqm3m+FPt9rRXim
         dx/uitLNg50S7s/MNS+zZKo3J1xiiFl6mNL3GNbbn2tXP+4vjMCj40JgJUhrKBEPL1ny
         g1NGJH1fhEazF48BGkZP0Q8QIShDyA55bJLKql3cglzpkjnXNf8HEbpqb7GpqLDm8v0j
         I1Uw==
X-Gm-Message-State: AB4q+uGStj37yVe7MFoXiY4P2YAWAhxfNW95W99Kyyeawehl+AFBK5Cj
	Pe8m7hnKgoTjoeCPETfjNC6n2cShJb3DbR6AtP+hFhWmrcnx6ank+sd5Hl5Mcs31QcZBX7R2iNp
	2DSVQ7K0rOoGh41oP+WshTSykss7vYxdrFioQ8903cogUn4OdFDdnWGpUDcCrOhLTbQ==
X-Gm-Gg: AZFdTZc7t+RtS8B+YhM9Kaz8eQrWVaczER7lrtf2mMX/EQ1aL3DUKvmzA6ruYFetYtg
	h8V1TfjKD8zpfc77X3IgTNYounE3di0AyT4YOejXCVDHpZCLx5FTzzrh6sE5NYbfCqGqWA8Y7jU
	U0k0OHOxde9mzi0AC6vQ+IaZAaBIVNqHnx7FvIiBswS6pWNHlAWxE94C1yE5glS23/2S462YTOe
	vlv/9srtsVgFdFoozKWRFtP50bmzD/BB6GazQKHatELJL0s/fvYabeuyVaiM4IE5Z+mhSQNIphH
	lx2+DE4RsraW8cCmXXs3z2CzJsh0yFYpROm72YdC5JzeHaKb3HxYzqHC1kmI/QOE8ihL026f+22
	PmH+FE9Dni4aE7FrEpQI+aWYKzHSzr27ojdAa8fd6ouQdlLTDqpVKGjnWqTuFTHP8PyzqUK8P7/
	K8gI0edNBVFKMBJQ==
X-Received: by 2002:a05:6a00:98d:b0:8f2:5229:49d1 with SMTP id d2e1a72fcca58-8f274dad236mr1153768b3a.51.1797922072211;
        Mon, 21 Dec 2026 22:47:52 -0800 (PST)
X-Received: by 2002:a05:6a00:98d:b0:8f2:5229:49d1 with SMTP id d2e1a72fcca58-8f274dad236mr1153743b3a.51.1797922071735;
        Mon, 21 Dec 2026 22:47:51 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm7394441b3a.13.2026.12.21.22.47.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:47:51 -0800 (PST)
Message-ID: <1c85f83d-15bf-42b6-b9bd-ad5a457d62aa@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:17:45 +0530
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
 <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: moq8zxC3ft8PxaPK3JdR9lN8BN302a8g
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a1d18 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=JXA8iiLMIP6R-1E2wPoA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXxNL72kZZ0jeN
 +LJvQX2Ij7UEC4ccq+OCt4b3AdeXhD0cohLC2vAtUlQKjNYKmHEl8BZrzZJKuZHXJfNcZvteeZg
 V8Y3ospW7WCLyQV78quqQko15PBP3sw=
X-Proofpoint-GUID: moq8zxC3ft8PxaPK3JdR9lN8BN302a8g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXyGz5xwxMgJPN
 cKvOBKBuOfA/PXSmTBvRDCLdXv3AtLWcQ5AdwStbJ2BLPyZKAoR5lNqKofqbgrFJRYKoNlMdOLl
 9H6mPIjYh8r8WFRWLjK7iCE/2mS5Q9RfbZivKmW4cPVkCjubukFlUZhDJ/M/ZYCUR4ntQNYS98p
 wJGJ97FWlvZDoiDSpVj5cbRuG6tkrv7UlKWYVu/S2s8omiQ1r2sqiaXcVM9E9j/MpDwWYACyQUo
 jXbpC1Ww8CbwPP+QBkqZoYTDcqTokwq1Fm7WFa2a4zHWiQaqRp2c+JNgve+e+KJu1zPKM4iT9cG
 ejdszTO0qtnC45fKhWCgCOnTMH21JzbzSkNhpMVTa7JaOCWEVJsm8p3ipccmhjiPK8MJwMQxdqk
 JGwFppoGTRG2BEnrClv1GFDxnzpB79PUb90IEmkw6E1/ZcswSVctx791mCrRarKQOfDD6grTIzY
 bD6+39/a92bnvU8ASSQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

On 12/11/2026 6:00 AM, Bryan O'Donoghue wrote:
> On 03/12/2026 10:22, Gourav Kumar wrote:
>> The decoder instance init uses the format structures right after
>> allocating them, without checking for NULL, so a failed allocation
>> crashes when a decoder node is opened. The open error paths also leak
>> memory. If the instance init fails after the formats were allocated,
>> they are not freed. If adding the session fails, the control handler is
>> not freed.
> 
> Break up your NULL pointer checks and your error path fixes. Also nice
> catch on the free() of NULL can't believe that code slipped in.

Sure, will split in v2.

> 
> ---
> bod

