Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636887;
	b=VBcdSCSgL79ZNRM/OtAN7/wpXqZutpKHrviokS6wCaiHA1pl69amCQKzioL6A0QNIJjx
	 oyTVJQ0THfRypVQY61pE+cU6Rxyz2Dj0MM+hAg/Gp+UOZckVC9vpPvEjsSroh+qqfGR5d
	 ribWn7qDO804ky50WocEdOOMKfWESmbdz4S+R2CPRrCeUHbWxgU+VGmu/zHpV9scJ+Ynf
	 Q77kF7n0IpsqJWgPhMfOs1EG1CtXkXPgeTuqTjCg+6p9ZzLU+JEsDF9OZT6hQsb0bj8Cb
	 +HxvC3/zIVQB7uYheylZ9QFqE8syG98+eOT4XMxCOZmWScZzlyLEatrN8lsddL8EITQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RS9uMAnJ6IUqd/UY5/ne9KU2FlmhYzsLHmMg6wFNf9Q=;
	b=YJjT9cUFZe2diWko+BAoFH3FzH6+Ok8VJWDDHGwyHwJ89s4ypRd8Y7NVoEn0vLMqSRBc
	 G2qWWlQgT6HU9Gcl4qaUx4zwYzYpTBO3wzE0U3qFnk7UGUnazEuazIrZGZs4SSwDjunio
	 KqLxu5QMZZSFxa+6GwL/RqDx/v534vXz8rUe4qxGQMAKdYF0h9zCfg2fq+DfeHWurEzfG
	 B+YYExkDbALKh6iGrfW6BCWPRe6qK3vkY0ShZFY8IPZMN1HZkaK8Rw4Ok4BrRO2/pTdQU
	 ZlDBKQdCVFULdnRX+4C6NH607wbMQQrbNyW9MlIV9XMVu9ANnQoIqbvy1I9XtqdO5rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUmocg1W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="j73tMv/f";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD3F606A324
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 09:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD3F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUmocg1W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j73tMv/f
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B79aoWj2764158
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 09:48:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RS9uMAnJ6IUqd/UY5/ne9KU2FlmhYzsLHmMg6wFNf9Q=; b=DUmocg1WO7FvMNCm
	T0GqshuXb1WUsfBGlerApT4/5NJX5JYHTIKYKOaL3pJYIa6QgfyHSNl5Ne9MN5I7
	AxmnUVGZwPn47dVsB6KPYKG7DoDm2vqPTXC0tLFQ6O23Nh/O1ReKmQ5hMk0MhMRk
	En6GxN5xUPSftyFCFqCfBMorgfnQqFLVPT9wue8oaEK+JuxY3xiwRkYYHcbklNKc
	a0QdzIB8Ddfi65nAAX00rznoI/4UgaCeQNrq50lqOXeugW6WYAEF2q1YhcRcgjHZ
	gLa9IpAFxFAh9h+Y+PgdnOpJLkrOzUEJWkBzwqi4KoLObOkwl1O+UbRHvCp+PkPF
	O0ucQQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8199-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 09:48:05 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso444507485a.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 01:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636885; x=1797241685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RS9uMAnJ6IUqd/UY5/ne9KU2FlmhYzsLHmMg6wFNf9Q=;
        b=j73tMv/fsTEXcQBTynDmJQH1VawIjNu48zrTglNjUVxJaDOZnBhx4Mnhdovd5XOpPy
         dJKi5ve7PkY+bzjhrGewsi8xdFd1xtKgmTuYlgqPlm8LbtBGW1J8i5p5TFBA+qMyFRYr
         Hd74HWOsy6vKKWr5j87/wj/LP6lK49dtM1Dhpb7EqdO8JVWHs7nJHVBxf7Dvtif8gztk
         A8vWKy2rPwOz/VVXiM6HBihie6SCBmQglXV5mSSAXoOs1HMmfeLelzeJv1952RkWyb63
         L5S1cKYuV0fYf84QScmY8q+j+zSVxCo5BaxcsiP2qD3T/1GOlUU/cvRQvY+80JVqm9fn
         hjOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636885; x=1797241685;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RS9uMAnJ6IUqd/UY5/ne9KU2FlmhYzsLHmMg6wFNf9Q=;
        b=DeELE1feqmW15GWgDck6Eq13g9kCptHtOycXELe/WXzuuI6B4xgXL80IOYodSDyJOv
         OuXV76yhLk+l4kXgo7QqcQyM94yDwK626osDioLpEFaCgZF2/Vr/hssyZVMlY0rH9ZzX
         SeJFijM03Ux526L81iqU+bxEKWYok6ngycUMlzK6q9+mozf8um2BBnEHdwqKo0GdIdcR
         RHpbXgo/cy0YplWm1ew1tP0o8327aivWaryrOFu2kYrBDuwGf32/ckq+D8zkvSbv21tp
         HDZDoyDNj+StAFuOz0SKW168/Vm/qvN3MP9nJxbDyOwewXrbGa81ws4VjwlkS4GHqBEN
         TgAg==
X-Forwarded-Encrypted: i=1; AL+hErGdmeM0o7JHu/DuDpvUY5bLMAkMT/BOjrpunFvW/6XN206aA9BLKi0LqhP7oYvticb8hpvhxncMDOdabw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8s4JyBLuF7omNzdVkZJuBSKvereJzWHLddOatvPVhQBo99T+2L
	f1orFXWBXZRFtNQIe3DYGiB/77ZtIXkHRX4ZI7xwNS4vosyNIFzxHBd+s/73n8Au12iISInYGVw
	eab0RghWshV8pWkpRGK3NzPNAOneBhlNuDRCDuPv5/aEZ9mr6rS4sylUcGQaijky97Q==
X-Gm-Gg: AZFdTZfxU0v5vsgP6FjICPDwzAZoa9wVKSQ31Ew5byxEuFjpR9J5SRx3bet58K7b3Hi
	NUE3MMe5E3d4NI4fEEZXIfNXj7bYI4UGYen6rpQyIAEmw0P64d7PBNu/qMZ9oXsNdQ8AmKGzVQd
	l4j8mfcU2/Yao0B7HHsZOIolCFjW5xksJuoJ9UqaDvFBkbyqheoTKRvC+6C02q9K5rRfWSgA1Ym
	m73RpHLFw7+Y+gENz3o8msTFvI81q/li2cA+xss0EV5FHPkl7WJjX+qnEVwEmA60KfsaV6pDM98
	nlT1KQ0SPEBgZCHhz3XdqBEF2YjMC70n39untjmX3/1P2t8YQYAPMsDbtff4r5tovhElyZoFkaT
	6hk8C7R+L8nP1b7NXC5yF34xRkR1CDuEBwVXp3lNr45/iJuN9hDEDheCkMgHfE7qqJfPIgHgfTQ
	M2
X-Received: by 2002:a05:620a:6c0a:b0:949:b9db:f736 with SMTP id af79cd13be357-94a827e2b98mr1502460385a.25.1796636885278;
        Mon, 07 Dec 2026 01:48:05 -0800 (PST)
X-Received: by 2002:a05:620a:6c0a:b0:949:b9db:f736 with SMTP id af79cd13be357-94a827e2b98mr1502459385a.25.1796636884884;
        Mon, 07 Dec 2026 01:48:04 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm283735235e9.11.2026.12.07.01.48.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:48:04 -0800 (PST)
Message-ID: <8f7f84f9-01e0-4847-9776-50829e15554a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:48:03 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: qcom: audioreach: Fix payload_size in
 audioreach_shmem_set_media_format()
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com>
 <86cbca62-4465-45a8-b99b-f443abca45dc@oss.qualcomm.com>
 <CALemegH7F+xcOgpjH5Ups++36JFBY_VU_YH4f44o4SXpVaECoA@mail.gmail.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CALemegH7F+xcOgpjH5Ups++36JFBY_VU_YH4f44o4SXpVaECoA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX1fuQutFCHCV3
 VBLVjSQtlcVn7DKyAnSyacBszUU2HqPM4qFSL35PYBetdcLlxK+uxS6l5qNdjGU3iJgVdtDsrqG
 aPx+2npRh2CJQhHaB/gX7iUQ/KLCLGI=
X-Proofpoint-ORIG-GUID: Hr3y_Cgxa-rBobclKC5yYaJQ0NPRvT3M
X-Proofpoint-GUID: Hr3y_Cgxa-rBobclKC5yYaJQ0NPRvT3M
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b1680d5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=TegrJi8v2EsduYQmWKAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfXxs7Z+2HnxlhW
 LF0XVFgnvEXNyumf/IORLRdIBW3q5On9xe5yPneza8W/yl4f9N0tzBkjWMUchE5Oxv6DZ2tzwqw
 8zeHmMS4odYmtBGqi3FU/FsEgo32SmmCQBcos0VzenfN/KF5wJ8EqY+FWksEcEB4kMqVRZQIIzH
 xD6c+tRqTjVm0TYHai3y3hKH4Kalx6VgDzhcHdblGLbRZvubC6dDiH4xmqRdJmyEii2DUZqksVh
 HbXAFosDTXTCIl263RGuc6GN8m04pKBs6t+DoJFb9d9BJ4sF8jdAoUa/ONBZFeEzDTtOisFCEJB
 535zepFh3wS8py2wkDjrzJdJbSJcvAekkb517Ndo7iRraZ45Ip0QvxkhWcTNGW6YrtNyn2hufdd
 1pCWa/VCZSe+R/WMXqKBGA4/RWS8skGMdDfp2xqFUM1GBrHgtaOWmq7Waeo5rzc2X7Gq3kkiPAo
 azH+xegJcKCVyUrh1KA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028

On 12/6/26 11:19 PM, Lorenzo Golluscio wrote:
> On Sun, Dec 6, 2026 at 10:28 PM Srinivas Kandagatla
> <srinivas.kandagatla@oss.qualcomm.com> wrote:
>> On 12/6/26 6:52 PM, Lorenzo Golluscio via B4 Relay wrote:
>>> Fixes: 25ab80db6b13 ("ASoC: qdsp6: audioreach: add module configuration command helpers")
>>
>> can you please help me understand the failure usecase here, how exactly
>> this is triggering any failures.
> 
> I caught this while auditing and verifying the 8-channel TDM PCM media
> format packet serialization on Qualcomm SM8750 (OnePlus Pad 3) against
> AudioReach's media_fmt_api_basic.h, rather than a stereo runtime crash.

So this patch is really not fixing any real issue, but tightening the
payload size in media format header.

AFAIU, The existing code works because the DSP cares about the param
size more strictly than the media fmt header payload size which is
always in excess to param size.


The code change itself Okay to me, but does not warrant for a Fixes tag.
Once that is removed,

Reviewed-by: Srinivas Kandagatla<srinivas.kandagatla@oss.qualcomm.com>

--Srini

> Because APM_SHMEM_FMT_CFG_PSIZE(ch) = ALIGN(28 + ch, 8), the current
> expression writes 36 bytes for 2ch (exceeding param_size = 32) and 44
> bytes for 8ch (exceeding param_size = 40).
> 
>>> -             header->payload_size = payload_size - sizeof(*header);
>>
>> How about
>> header->payload_size = payload_size - APM_MODULE_PARAM_DATA_SIZE -
>> sizeof(*header);
> 
> That still includes the trailing 8-byte alignment padding from
> APM_SHMEM_FMT_CFG_PSIZE(num_channels): for 2ch it yields
> 48 - 16 - 12 = 20 instead of 18 (sizeof(payload_media_fmt_pcm) + 2),
> and for 8ch it yields 56 - 16 - 12 = 28 instead of 24. Using
> struct_size(cfg, channel_mapping, num_channels) matches the exact
> media_fmt_pcm_t length and stays consistent with
> audioreach_pcm_set_media_format(), which derives header->payload_size
> from the struct size rather than the 8-byte aligned container size.
> 
> Thanks,
> Lorenzo

