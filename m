Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490471;
	b=rP8h76cQL+wA15onRwchnYccPFGEgo9hSZZM5XNAkmR/RIYRENz40u9p1CdcFgWF3Fed
	 w1vFyS+zyyn3oaq71Gq+KWFyj20mU8I8LTao6TtHx52C7LxtHcKTHwgmScZG/bYMg9+yt
	 +lslx63WUhMBATGfUOLoYTc8PvhFUoeg863VF6mUJ6/E/qq8EY+2pCxImpOYfaPY8URyn
	 CLJ5JipmrNNKxYlGqLShnp1a4SYRR3LF4zydVfEynx35IZZdJ/ZTRc259t6sbeKTiwZVf
	 i1x9tS1KkP/w4Aq8EsTH7ygQ6TbFpfDX5pg9m2PgeJ3Nys3fUj5LLRl9Z/pTC4u1t/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6tU7/kXYPGOJwwjJVHiX5S5Fl7q55TS+fkp1QeXJ5Wc=;
	b=0sZeKIaUBUkQCA5UTVEXZZFToxn07lTDJ7bhKIi46JY5s4q5fHsFA75hn7N3JhOE3zVq
	 FddNGdb6qA313C2N7RP107ZIs/3t5ZCYT5eyGLIPIKK9B8dV2fKSIgw2P35CieetGHJZS
	 4PzNo4s4EMg8CTvBDwBIiRKgnTaUUKeJBWtvXbV+/x5c8OcwDccQD7f9TiQ7hDZtqpHMw
	 f5uL1/6/u7MworOrQ/wyIxRMVfqkZIQo+Or4kTkToO4zcRwObY2guPRTWWU4VbOozfH4K
	 wgpudd/wO4nrccNtYX39GO1rJjlWfYDJ/L9Jh7+d6zJIY23baWALK+dYsUZfG+droaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B0Cc2fIb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BfdwTcJl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E93606A31F
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 20:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E93606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B0Cc2fIb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BfdwTcJl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSJqZJf1728499
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 20:41:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6tU7/kXYPGOJwwjJVHiX5S5Fl7q55TS+fkp1QeXJ5Wc=; b=B0Cc2fIbI45qjP/a
	lEdfSNzgWwovZpQsPSSHgoEDHC0lycuIHRzsa0uTJpAetV4WI5dwdJMQ+b4jc9Ac
	70gqOuOePkRuQd277s/ZZDqFSZXI1RFPQqi4rGlndmceFngvbNk9O42po+8z4aJx
	6qG9b4Re8E+s1kHqeMAMi1PCyk75WKQ2kFAiOLU52fGe6tHyg8e5yXSsiTA7Nrw6
	joPGGm6tHgnFKi1nkSsVNxgEbAI9X8E9mvm13kKH7VaDn3oXd0mqZw1epMJBHnQA
	ZeXaqLlXqeWy+70qaL4MFxV1czAKOLOnj1nZTpRPRRw7p/pRYmY7NSdHRLyUT6sP
	gNVpKw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rt0qj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 20:41:09 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9528b562a8eso695192985a.3
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 12:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798490469; x=1799095269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6tU7/kXYPGOJwwjJVHiX5S5Fl7q55TS+fkp1QeXJ5Wc=;
        b=BfdwTcJlLRIokTGSWCkswO/lJG1OiGIqCk1ZMbc5+z2T2ilKmJTohHLqHBrCpX9He5
         b4zZy22fx5SoS6PmcKJUVZoQOqjkTe16JRWI14uan5TE47Myvb+RfHMM3g0ocliZBOrC
         hKTKUcZBQUz7lGziGT1jcie8Er5AetNNZNid4ifOPEe6mf19zjrRNAxHh5WpG9hCb54j
         IbivEtCgXrw9sKn5FiBalI0jnwptflmtk9mnP/q8bdNnLF5/mELvTp/A6vsbEYtOs+bN
         tCrVtJMBzLvGppWiEa11e0zxbley+cvNXDXNfCYEysev9+nh5PHbZJc7zht8LjhdVr1z
         JcVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798490469; x=1799095269;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6tU7/kXYPGOJwwjJVHiX5S5Fl7q55TS+fkp1QeXJ5Wc=;
        b=CKZSiiA79RDGxReSXDl0QyxUf7V2OHuW+bEka4nNzFaEuXRO76B1OkzMMqLAbzBIwZ
         nLkXqgoTcT0AJLMd+/zhaIwC42YAlGS/hVf1mFj+V6Ek0l6+PIO2O2cAHfsCjCloDRy2
         2/dJFi56+DOpP0qxoaxApDkb6i6gMIytZjaMZ1UBnMeSKIex/Jl3gU9fhYjeAeK8WSp2
         2yJ1pM5O9IE4pYPEwZenbg/m+F7RrZPdHr7ua6xdgVDNY5GNRd2ty7Y45+Y2mEEPocSB
         KwGZ4LBW15Sz1HkpYee4OraqSoWpdQg+FfycQuWTMJ/WdzrudOVEvuEjSVlqLH4RTD7f
         uqZw==
X-Forwarded-Encrypted: i=1; AL+hErGg0TikppBX6U0RMisB1EyED80zppWDFv3Sl4Ky/Wg8Fr2Yc67oTfdqkpvPrwsXJCBI6X8/9PDsEUK3gA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbaIWtFJfo+W3g8ts8vS8zYaEuoBwIblCviPSWaz0yETztanQ7
	uMHGUiMGbyLitAxBHbhlXp1vOxO+hR3s7xC/M6Nl1bhDGHnGClZy4UzKfg4gxkEPYpWu9DlV7NO
	hkYzMmltWG5is4FbDBIR3zyIwKuHLaar1kc8SRW8kqEEJ37VN6Iluk414zJqYSLGqjQ==
X-Gm-Gg: AZFdTZdYJSrdy9JrOGhJtTikHdAaRPORYQQ/uP1hwNczszpIXsPtieuZuMWY5t1eG4/
	NFxkX/yKexzhd9Vd64fMylgy6SgMo9iW/jR0qA88tBz91IfWi8XwIlHR4Zk/STzs03EVa5ts1iU
	rdQsUQFuaiwo480ubVds0tKllu3mJdRYE+me6BSBbT5EwklVvEZ/T++zBHVuC8nwRRqZr9Lx+rI
	QejxBH77AEBrQWQWZP4QrseFOdHi6gEr5VST9p7Aj9QqXJ3v5Iz6mWDU4AZdx8VyCuavoE67ki3
	b02DOYQD+R3d1DzphrIEPhoajOXmncGPzGdz9s12l98o648HK5qKtL2WlnQ5B0d1AnplGjKzG1u
	V+FE351NxNwYLNbvQrV+pznYQlU6JIqQA8dacLpVlfKXhNzAZJz6w/OGg5ZYyleCNlkcZcefD3l
	hnoUdGT7KD5Yjutsu2+63+925fJPx/n0WCHWWQlhotPG99MV3JlT/0uYKRRcBBclraw7Jw6/UpF
	glY/zl3WeQf0v81/4Y+b2kr98gWkk5DieS2UCYjYb+rFzLM0FQN2Z4=
X-Received: by 2002:a05:620a:454d:b0:94c:8bb7:dfca with SMTP id af79cd13be357-9562c002a77mr3759092585a.28.1798490469082;
        Mon, 28 Dec 2026 12:41:09 -0800 (PST)
X-Received: by 2002:a05:620a:454d:b0:94c:8bb7:dfca with SMTP id af79cd13be357-9562c002a77mr3759088485a.28.1798490468499;
        Mon, 28 Dec 2026 12:41:08 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d10ea41ed0sm7015943a12.36.2026.12.28.12.41.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 12:41:07 -0800 (PST)
Message-ID: <342fcd07-3516-4e10-bdf2-f44121633f8b@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 21:41:06 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 0/5] v4l2: Add v4l2 mode-list sensor helper/framework
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans Verkuil <hverkuil@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org
References: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
 <azJ_MSRnHfCDtwIY@kekkonen.localdomain>
Content-Language: en-US, nl
In-Reply-To: <azJ_MSRnHfCDtwIY@kekkonen.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA4MSBTYWx0ZWRfXwPzFhcjVWJWf
 8EzOc8+nyj5N/uIlniLX1hjzagobWavkcVfgPhvv4y58OBiu+VZj5Zn4oSdc2WSX252c/xSzGgp
 zyUuF0d6HaUg4oyfiatcjTN2xsX2XkJ3kxgLN+NAnZYhZAHdq7jGXb7ofs8jmgwWwqhdS+HKeDC
 /V96OHv+1Twow4YhWSsy6JpVto5tE9QfDFjgRU0br0DddK9jt6ufSfutsEoLX3WPUsZP+mUPuMK
 c1fYTEHCrqr5ur5+Z/gwJMRI/cHERCJHcTkwiFydkyy+ftVmbJlntDvBsKiqPKQfWs5d2atnhzk
 XYT9I3wR4cJAJncJW7xZ9BNHoXW264Y4I3PbNRTbxyHYJwhilaVt9S6FPfhzkE2rB4cqxkTaAbQ
 0eToMnWVhWCnsmOzskuOFFIIutM/tlqnWGhMpzJni0yAncrG7Hz59zo/ZFNHmZ/GJB29VqjQtxf
 Z0S7QgxW7Yug4xh1fcQ==
X-Proofpoint-ORIG-GUID: JeJdn8jR6ndtTJzqH-ij1XfCp7iP9OOr
X-Proofpoint-GUID: JeJdn8jR6ndtTJzqH-ij1XfCp7iP9OOr
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b32c965 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EuE7co1LKLipC9pPPakA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA4MSBTYWx0ZWRfXz4bCsyaqdaCQ
 A2hkqinLdpwM5g38z/kXFlTTOldOKCjJLOIOdMQ5B0xzmDnjxDTtNcVhD6jRdKxknvcj9J5PgJy
 bYApHtOM5tmrizN5+NSevrzjs7CxIT4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280081

Hi,

On 28-Dec-26 16:24, Sakari Ailus wrote:
> Hi Hans,
> 
> Thank you for the patchset.
> 
> On Sat, Dec 26, 2026 at 12:41:35PM +0100, Hans de Goede wrote:
>> Hi All,
>>
>> Ideally sensor drivers should support arbitrary output resolutions through
>> optional binning + setting a crop window. But in pratice most vendor
>> written sensor drivers use an approach with a fixed mode list.
>>
>> Recently we are seeing the community upstream support for more and more
>> camera models on phones / tablets / laptops based on out of tree mode-list
>> based sensor drivers. This is a good thing, but there is a lot of boiler-
>> plate being copy pasted in all these new drivers and often this is gotten
>> wrong or deprecated functionality is used.
>>
>> This series introduces a set of v4l2 mode-list sensor helpers which contain
>> all the common/duplicated code between sensors allowing the driver to only
>> contain the really hw-specific bits like mode register lists and setting
>> controls.
>>
>> Advantages of this are:
>> * Avoid duplication of the same hard-to-get-right boilerplate over and over
>> * Making it much easier to review new drivers, since most of the problems
>>   are often in the boilerplate code or using deprecated ways to do things
>>   which will now all be gone
>> * When the new "Common Raw Sensor Model" lands, support for this can be
>>   added to the new v4l2-ml-sensor helpers, making all sensor drivers
>>   converted to the helpers support the new model in one go
>> * Instead of extending drivers to support the new "Common Raw Sensor
>>   Model", they can be converted to the new helpers reducing the amount of
>>   code and often fixing a bunch of subtle bugs at the same time.
> 
> Some of this is driver specific so code changes would be needed either way.
> 
>> * Sensor drivers based on/moved to this always use the newest v4l2-core
>>   functionality, like:
>>   * Use sd_state + active-sd-state locking instead of DIY locking
>>   * Use [en|dis]able_streams ops instead of the deprecated s_stream op
>>   * Proper runtime-pm, with 1 second autosuspend to avoid needless
>>     power-cycles on quick stream stop + start
> 
> Most of sensor drivers we have today are indeed mode based, but a number of
> mode based drivers have been since improved to allow dynamic configuration
> of cropping and PLL, for instance.

Right, but for every driver improved to add dynamic config, 2-3 mode-list
based drivers get submitted in the same time frame.

In the end a mode-list based approach is what out of tree sensor drivers
use and this is the biggest source of new sensor drivers. And there
is a lot of copy paste going on there, with all kinda subtle issues.

This series attempts to offer these drivers an upstream path, which
reduces maintainer effort to review / maintain these (no more pesky
probe-error-path cleanup LLM fixes) while at the same time improving
the quality of these drivers by offering a robust framework for them.

I replied to 4 pending mode-list drivers asking their authors to take
a look at this framework as an alternative to base their patches on
and that is just the tip of the iceberg.

> What concerns me most in the approach taken in this set is that it makes
> multiple assumptions on how the sensors work. For drivers to gain more
> capabilities or that if something in the framework doesn't fit for the
> driver (there are often subtle differences here and there), they cannot
> use, either right from the beginning, or no longer use the framework. Sure
> you could add more capabilities to the framework, but it'd probably become
> rather hairy quickly.

I don't disagree there are certain assumptions in the framework. But in
the end 90% of all the drivers do everything the same way. We may need
to add some exceptions (flags and/or offer custom callbacks) but I really
do believe there is a lot of value in significantly reducing the duplication.

Also this is all internal API we can always change things or if it turns
out necessary for some drivers go back to 

> What I think could be done is
> 
> 1. Add helpers that do not make assumption on features. There may still be
> some room for this.

The problem with this approach is that some of the value of the framework
comes from having all the helpers combined in a single place.

E.g. things like taking care of adjusting the exposure value limits when
changing vblank requires using both the ctrls part as well as the mode
struct of the framework.

> 2. Add helpers that work on a single property of sensors, so we could
> potentially have multiple such helpers drivers could pick one of to
> implement a particular feature.

For the next version I'll try to separate out various helpers into
more standalone helpers, with some data put into separate structs,
so that e.g. all the power-sequencing functions can also be used
standalone instead. But I plan to also keep the do almost everything
helpers as helpers on top of that approach as I still believe there
is value there.

Note I'm working on converting more drivers and I expect most of these
to work well with the framework. I hope you can agree that if say
5 different drivers can use this without needing any custom handling
that the lines-of-code reduction that gives alone is enough to at least
give this a try?

> As Laurent noted, the metadata series (nor the CRSM in it) do not address
> the UAPI issues some mode based sensor drivers have, in particular
> selecting a mode when it e.g. assumes certain cropping or binning
> configuration. V4L2 API assumes these configurations are independent and
> (virtually) always that is the case in hardware, too.

Right, I was sorta expecting the the CRSM to already take care of this
for mode-list based drivers too. When I can make some time I'll take
a look at this and see if we can extend the API docs there with how
the CRSM will behave for mode-list based sensors.

I don't see why the CRSM model would not work for mode-list based drivers,
mode-list drivers will just only accept certain combo's of crop + binning.
I definitely am expecting mode-list drivers to also move to the internal-
pads design. As stated I actually want this mode-list based sensor
framework to make it easier for existing mode-list drivers to move to
supporting the CRSM.

I expect that even real drivers will not accept any random combos because
of hw-limitations.

I do agree that nailing down a proper userspace API for this is important.

Regards,

Hans



>> This v1 series only converts the ov2740, which might not be the best choice
>> because that is also one of the sensors getting metadata support in the
>> "Generic line based metadata support, internal pads" series (1).
>>
>> For v2 I plan to also convert the ov02c10, ov08x40 and gc0310 drivers.
>>
>> Eventually I want to also support sensors which support arbitrary output
>> sizes though set_selection with the crop-tgt.
>>
>> But one thing at a time for now I would really like to see the current
>> helpers (patches 1-3) landed + a couple of conversions as examples (1),
>> so that we can start telling people who submit new drivers to use these
>> helpers instead of adding even more duplication of all the boilerplate.
>>
>> So I hope we can get this reviewed and merged into next during the 7.5
>> cycle.
>>
>> Note this series is based on "Merge tag 'media/v7.5-1' of 
>> git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media" rather
>> than on media-committers/next .
>>
>> Regards,
>>
>> Hans
>>
>>
>> 1) I don't want to get in the way of the metadata series making progress,
>> so I'm fine with only converting the ov2740 driver over to the helpers
>> after that lands. OTOH it might also be interesting to directly add
>> metadata support to the helpers as part of that series (behind a flag) to
>> make it easier to add support for metadata to more sensors. Either way
>> works for me.
>>
>> Converting the imx219 driver should also be doable and that is one of
>> the drivers the design tries to take into account, but that is the other
>> driver supported in the metadata series...
> 
> The metadata series makes cropping freely configurable in the imx219 driver
> so I understand it's already out of scope here.
> 

