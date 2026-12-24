Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121306;
	b=Ycf7C6cPqi7EE2a+voSz9d06a2lN7US9nrLhQO1XArIZ4S4JmU9kQfmAw5oCp1zborzb
	 S2cCCJolyRv/zXXXC0fHVo1KyIOGg5s/0O41VrrDoWPoKqIx49CP9n5rkQRnKfy4BekqZ
	 q/77X98P0yYwxBKKfC3yFr5eyDjaG6WEUv64qEEhLhs0p/lLhtUUN7VGUBgTgvB7+6xwt
	 fw+wEhNlTbD9D2jf6gDfUXX/mARecfztzq8jndgLRW9NIfZ0W/JdPsDIH8gidO4b9WdS/
	 CKoUKkeDLXV+9zx771VZbRBh9pAsFqjQTu/zvwfKULnDZ5AUacYoH5eFGx6pPVQnoQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
	b=A6+f+Ca1O75srGAh+WlDOHokJ2C7JGpMLOq5R1EZ7Zli4wGLEQBpdZL6pG8KIcldzx1F
	 YKmZnCCv5pKVVbRyHa/VCbLQl9I74tTFxL+DWtR/LLizInT0Vhni6KgRmkjH/qpa3mT4+
	 RmeWHT6kZ6g1UnCXbsbdM60/t3KUDt/ECeyOweGnU083xWNjtpLpCMCFEexOnH+yzFVnH
	 XlnUUPGqXzM4Lwj6AK+ScsketS3jIQvl7JT3U2tmIm1DkrOBbq5wcf+J/x7P2NT7HpWNH
	 CH9rOn9S/gEMuDjpcXIkLTPMuiRBI0Nj9h3JuJO5hYAY9KIBsAJ+Rm2OGYr4FKEOy0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AuMU2xov;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLh7n+eH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8785606A320
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 14:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8785606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AuMU2xov;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLh7n+eH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3i0x673177
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 14:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PRK3mmVUUS/znVl/waWgxjmI
	9h7/B/YbSd3390pSIc4=; b=AuMU2xovzJw8v4ZkEbj7ZWbPVWOzUz+enmKoKGOa
	JSkTs3Z7y26loVnT0wGdIWcqD7SNxcG3Xa+igccsuIgeNkDT9bBt3rZeoCXTGlNn
	ekolobsTTC0HVWoPan76f6V7xpiw51sHyWrPct0Y1O2o+qs7f8auo3IO51YbFvxm
	xjyNABWEtlZ6C/c04nft65JVCnyJ2LA+WBIs1v99hQrF1GXekl9Ox0YHR6iBnS0k
	3mRzm1yWchAbZYcZFOrxqmBXiCE2BDw+wVkxR7MB+qXdLv7u6t6oFT89768IAqqK
	D6VOhZ5hSa7l9C3zvn6rQhDTEtsuHY0X744bQIgZ8AjvBg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2jy0k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 14:08:23 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd85c85ee8so1680246137.3
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121303; x=1798726103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
        b=BLh7n+eH8/04MwBeVxKxYOcucNamqoKzHZnuAe2OeRszR2u6HTXA8Ai/Jhu8Ih/rTr
         vBa6A6AVHfDGQtB1/bZnQMc3SgWpqZzTCsJy+InAAIOXWJyQ2k7RmCn+A6MtkP7Kjr7G
         /SaJOTYXuG64e++gLKREmvRugKxAS7uZoy2rWR5HnXQK31askeSlrlcFbX8Rk4a6Dsw8
         clqatmn3Baexpel4F1xKFIsc4BSjxM1ai/A1QwJ4m00yaFCZFivH20yWrqGnTb6Bz9dq
         PQh4KAzC1rCjhLq8GTAPmiJLODNL95m5c39qZ2IVgquV4a3KTKSoRJoB1GKn1eKBk+qS
         bFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121303; x=1798726103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
        b=PSXvB206+HV0E8mKhOb8jxiGn0RAG97lvGF06DLH5jsxfHy8mtdkM+0dd+InmiE3mH
         XMT8pNkh4ongOPdwlEtwdvuQKO2QOhKEGOja4xUF3gZdM1QfRDvUsWO/XdQHKBqqiAaL
         EKoio7SYLFhYx8mc5jvcgxw+nHa15kaWokATs/R5BOGv70JbVePuISD67y1YJC0fivft
         NRZ1KF4NUoonnG++UTxp0l4CUnjLmSyW/Sk9SKN+0F0aUfJZU4AnxiWyQm/xsp+h/bnt
         lv4yAvQyx3v4J1oy0MMcGrL0/IvAwlqzFg6IwZAs605ptW9dbpIfgct5DqoJ6gElOPyg
         OZlw==
X-Forwarded-Encrypted: i=1; AL+hErGAT8VK5aYo4KkXnyT3fr+VwWOqklZqqh4TqZIei4OuKLwErdKvpuV09X2CT4sVuD8EGpHDJFCg8daPLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGR8T5z4EwD6dn9YM3C6QsPvgITMA6NaiTlYGlC4VLhet1/xN1b
	Wc6XP/NRXmJ3C0PKvxNTzIZ9D2kJAVyo4XFV/Y91DPz5teSDpWSfb+EFa9726wbRdFmT34b+Y9D
	nDvabfE6loKP2wKOcKj032Or7wUTKIWLS0Iny7vV2GiYwX5F6ZuKDywrH4ZJ1f2OnZA==
X-Gm-Gg: AZFdTZeE/75STCbMdqVAJsxYvLkwFNny0kHGB/IetXq6CbE4LJsKWPpYSGkaUj2AiIO
	SEuQrY33Zv5DhI5tTABDf27RiwpHqK6QI/XUo2ngcwLRgMjT18Ny4Nl3nCilKBhlHqRAV7JgrZl
	hW54sAMH+z6VuDFXcLZtpQmB7PCEDS74niR0Tgtrck8Fg21/lfzPANVpuMoCoPPARHbyfaC53bz
	hSAgJHBIoAW6NfJTBzgJKU2iyYOuESz7QXfKEnK6KYxbvjCDQj9tOAZBRMTxH2+siL3Vm1uR2CY
	YPfDw5JoAhYoWEaXqrttKO2oK6czYGEyBUDDVoMRrAuvDUnLkvDBXHNpnKbmrdtl8CHNcoR5Uh4
	TVR63FW95EQmw8dNRSQWF11f2Ei9iFBY+JYOwDXCRjT65Yvq2LKk23UJPtPcJR0Osapgj02MlUI
	7s
X-Received: by 2002:a05:6102:80a3:b0:7dd:7533:4e97 with SMTP id ada2fe7eead31-7ddc0010fa2mr3688724137.15.1798121303123;
        Thu, 24 Dec 2026 06:08:23 -0800 (PST)
X-Received: by 2002:a05:6102:80a3:b0:7dd:7533:4e97 with SMTP id ada2fe7eead31-7ddc0010fa2mr3688705137.15.1798121302585;
        Thu, 24 Dec 2026 06:08:22 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm450144785e9.0.2026.12.24.06.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:08:21 -0800 (PST)
Date: Thu, 24 Dec 2026 16:08:20 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
Message-ID: <oe2fdsmxoj7lr4bmjers536g7qgvtjyzq3kmqwp4rhz5qjv7zu@sto26y5vk2vz>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX6Kgu61ZDO+dH
 hgiJ++EThPDcQbzZqk4vzdPpPLnhjuC1j/U+BlzRpkWv7zr7UwLBx62AZzo8er6IN/HT3mWe3Oo
 pu+ZJpzU/imMu4UiDCduVb0axut9CmcQ9rrVd/AFDINJFCk4YUT+ua/A0ZlzXPp05GfUJUv/8Xu
 oIfzCwh/ARROiutSAvchxVQaQGyfWlG/ep4RBrcSpNZ/apO7wLJKPpGQAqoXiSQF3ftPAK7TVY8
 gK0lncKpt/jkdqHwMqkFJeWRRQ2wNBkKcrYp3aRXZiSjUpPtqrPT0rxBlNcTUG6h9NTNiOB5OUf
 pBN4qcn4D8S27hh4ax2mZEpWQ/Jh2bUn1ubEGUfvMGIKkkYiKuk/tAFMSN2AnXp+UhzdEXRJNl5
 W8tQxum7EBjGplOz8Blw3A/J+xTAoQrcIa1aTydnPtEIrA4YZxYGie2cWe33OKDNuOcfr4ORFRz
 jiw1I2tk+/9nVQnkpOA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX+ClgAON0jf4b
 krLjD0BK8PIs+rCJaxW5lZ+SuR6TN93+lN/g32ISSgr2aWhsBk9qiWqm0i/ux1SHfygs3fV4c2y
 kMixBxlteqh4n6yPuYCNony+YOUoLeI=
X-Proofpoint-GUID: DeNoym36z4yw-49sNowmySDOpf2nwkR_
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2d2757 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=nzNRRroh5qzJuoHScxYA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: DeNoym36z4yw-49sNowmySDOpf2nwkR_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240056

On 26-12-02 17:59:53, Wenmeng Liu wrote:
> The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
> camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
> thermal zones, and instantiate their RPMh regulators on the MTP.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
