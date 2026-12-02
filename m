Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201467;
	b=HQjs3zguPchm4taQzIHDOr2JpZLBSgHm8Ih/2kZL+wz8ygBaJFQuKH06qvd3pS9VGqXT
	 TvFtn1bTf/oGuTHEYshhuyTn2NgKnsBQwXLiZwLw4CMIiHviJID7eFrAkcC3hCm5fooiP
	 O00IyRHfwk7H3hFJjvusXSdKeKHPL1P5zIdq1qf6MTIvVTFSPLyyJBKFneyQQ4pOroz0c
	 okiyjf5AgbREDL1CyUPUCnyZRnPOw4Z358DjBV67PgoAOE+oPXbCNj0Az6HACNt5lPRzL
	 pJ3iwuelTG9X/H9E5V2xcL6nPy/1Nl2oAWwr1k+5OBIUEOv64d8bsFrxqVrJ9oRS7Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201467;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=;
	b=LLUXvTT6Mc1fxyLOV4UDVdjzxyxmz1zg66t0df6a/gN9AJz/Ug6VEoyEtlLW9coUp/os
	 /lnc2xU9mDJ9UQDZZMUm3l61cje1VYjfhtM4MHPkdmTA4A6CQg4EFW3aZb+pUCGayCSLv
	 thQbU6nW7NkUNzQztPM6EFyuPtynPp54SgfxEb+M56GTflTp8LgiJWoX4yFqLRHOf96J3
	 CJI2DS/b+bnNhCmFbCaWyyhPS3LGiNLsuMFElwfVkU3mLMIyDodrEe4vrPNNjdIPHhrZG
	 YT7yenkUOhc5ExiOv6cFc94ZdVWzrCH4nTjYr8GQnd55OVT9oERHiXPgb6yXbcU37GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUZdJ1Ve;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxVjVSkN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F40C606A6AF
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 08:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F40C606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUZdJ1Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxVjVSkN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pRTe4111171
	for <linux-sound@vger.kernel.org>; Wed, 2 Dec 2026 08:50:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=; b=mUZdJ1VeUsIGpeZh
	m6TTWoh2XuRpKf62kbEObgWIEWEeun2PbnOEGW3WHvx6p7pY8wLYu30C9wPzZAN2
	EC+lZzHTF552bB5KwEzjPDEdOHW60xOeKZHtEIe/mbBRpCKDjHd3sk+YdspHCEQu
	4+0aaYCtOoVX4xw99+AiXM2hCHbN3HBHYtNjPFE3WzIReTB9ZBu0hT+lNFBwyzEk
	9QGi/EpdmtJVk7yeqwfvIXUUqQ7xQGaRveTswg0ODm8f638w48hUQvCX6vSsAXO5
	n/JeVFiPXhxvpuU5Li8UXBVIjMJR8eEoVZMyQjsD3kTV8EzOdi5YWuYIycySB9Yh
	ZuCwlw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkdar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 08:50:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496ff065bcso410432385a.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 00:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201457; x=1796806257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=;
        b=ZxVjVSkNpUSDB7oi5O9i/w+YJDMCe+klT7qhq/igb/qcgqsz+6Wj65Fnhz7Bo7MpHj
         VmYx4DIiDoN0qsoMBLw6Ayh/NuG2tVmJkydT7+G3yNoPng63HGN/KDBKkjT/FLxUnmmJ
         uyOfeKDUgF4L5milIpprsIZ7158l8B8qiJKQfleBmBYZRoERKlzF7KhzTDN9+O7mZiHW
         dlPpwakeu4ZDcylyiCab40uXtkZQ5347DejMXNvMsxca/S9B2IAiAqqau+uKr7uNduDL
         Ao49+S7xmR9l2mkjhp13KHHFqquj0nDPw+ig9WmHr9n4nk0jSTaFCXuoDcaGKa4YJA5Z
         FfUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201457; x=1796806257;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=;
        b=dtd9xHonaSgOa7hGKKWY1W3kjxRq0WlUHcUAlet36PgObBHxzp3brVniu+7cpwNBkE
         dKYb/ebJglUu+4NkPs+Cy226pbLErVZc7dwfTtViDrvWF0GPMsSg81yPWlIOAXPFK198
         nTpsoRcSX2eSoLGl6zGMKcmVTMW2GCDXSX+Yl60xbAYiZ9Cb5adcflajw/X1f6GG6/qP
         vaoYJHGNbmeHxfcpZfeL5Lq8tIsoXO4NFvPwtUz54LwU8MDSDQTMF9QZoqnUO0ChxVT9
         SaS4AAB9AcWzSkO0vnZQSUKj+XUUNBTP5InT1zH93JYjBDy2+TQMqrsmXFPCZI9E3srr
         OrhA==
X-Forwarded-Encrypted: i=1; AL+hErEkDCGSX/MMUPHQXbHQFAtG86QOpVGDY+LaJruckZTBx79OGnFd2skmiw/FJbqcJt8Jkq2HBhWKxHaLwQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/qH/JFPmvvuDAQNx10NGF0FsBrBegACYH32Vjh4QQxH6cQY+YA
	DsG5yyl0ASO/50K4lq8Tvk1PN8YTPNnegcd2UqoaiTCwg9vUPBKwj/eqTtdhRVAxomSBqihZXh9
	9aOSIg+tWdJ1eU3DCxQkuXsXAOmmTvIxf2lTRaylLCnANngt1i5I7M8jcaox0kk+opg==
X-Gm-Gg: AZFdTZe5ZFtK/e8O29xfKE8nHt8DO5JDXTeoKddYsMcoVVBTyjEypV0vlpb9FedVjdS
	DMBvYyvchk4DmeB6z5Rj8UJbkVsjoN4hFIIyvJfSyeZlO71RaE9NxYwMHIRAoq7YqWudMYWfg6Y
	cj7An05qctymBBwlg6kRamRlEbfNk6Xx+LZ20E1qZy4WCIeSJB8hs00RMc1ZT5Uq3GvuEc/O/a1
	ffCrGlWpgGw3f9D561Avf2Uw/4ncnl3K5DFeGXsHbwLp4rHeLMTLip8ildc0IDDbvBH4aMzyrSq
	B1dpapTNYReGNwhNFlCIOGOo7JIERtPmPV/zxP6LtL3eJ7ybNUxE7ECXvcqtLVovNFqB7sTaSYo
	ykNNyFHAP836fx/mhosx0HtLW4f5jeVEBjvRXONbyUKXLgKFKAm8xq1peklyapB5ywTD5Tl6891
	zC
X-Received: by 2002:a05:620a:2996:b0:949:74d8:4719 with SMTP id af79cd13be357-949ba9b802cmr7251685985a.44.1796201456565;
        Wed, 02 Dec 2026 00:50:56 -0800 (PST)
X-Received: by 2002:a05:620a:2996:b0:949:74d8:4719 with SMTP id af79cd13be357-949ba9b802cmr7251682885a.44.1796201456026;
        Wed, 02 Dec 2026 00:50:56 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c513afc2d97sm1308438066b.59.2026.12.02.00.50.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:50:55 -0800 (PST)
Message-ID: <7b3b306d-ca17-46db-8871-94df0c6a7509@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 08:50:54 +0000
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
Subject: Re: [PATCH] dt-bindings: sound: qcom,sm8250: document widgets
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, srini@kernel.org,
        broonie@kernel.org, lgirdwood@gmail.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfXy4hq4P9lSePj
 vMdEt0tvanzR1j2kHnBIASoawW/j4Zly4eWUdaEvbWqI5oE06LCy74i7LeHUqvRIZpfoeNM48dH
 OhL+wtLizyVaE0rMWQK7q10j5Nscvxj4vZILRBXgD6AsDKrwLayH+uxQq6wz5cVHEf402mY7IQR
 KTvSVrSX5fVA5RS6JrkpcLO8ZJMOV+aG9AnDrfRI8kXKAfJuVw7n8jzNYA8g02FiCwNNzU5GQoh
 83Pywaqfq774VAmXI1JzmwQIN3P6ItD0xdyAXkM0H2jq0lyOdUO+Zbn5dmK7ykNk9KTNGBq3gd0
 0IuEoK0VTwlAGIMLtAxAhn0/S0wSWjp9g0PhFts3TubAq2or8V2IgY8SeoeUGOlwrw5J3Ro8CLn
 9gnKEFenudqYTxbcwXvKjcHaxHkbt+MftCT0UN/0WPbfRkIdnGLJfd+v6VVP4x6MjZHjVSMUPZL
 6TvyO2+13/u4db5dfHA==
X-Proofpoint-ORIG-GUID: JGU4uHwCPHtZoZKvBUH_ADQwsPoHvRAw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX71Jm/sfSVf4U
 hrHxZm2Ip/JpS1NyhEZBFny28OtPDt92iRSqDK/InEDefe69CR/let8SEay0jL6KRYoYQT+ZrBV
 KPG/coi3GOJ9VomIQ6X2u/h8QH4MssM=
X-Proofpoint-GUID: JGU4uHwCPHtZoZKvBUH_ADQwsPoHvRAw
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fdbf1 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=a1HO_uCtGI5yBehsEcAA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020035

On 12/2/26 12:31 AM, Qianhui Xu wrote:
> The Qualcomm sound card common parser (sound/soc/qcom/common.c:198)
> reads the "widgets" property via snd_soc_of_parse_audio_simple_widgets(),
> and qcom,apq8016-sbc-sndcard.yaml already documents the same property
> with the same wording.  The qcom,sm8250 binding (which also covers
> sc7280/sm8450/sm8650/sm8750 sndcards) never gained it, so sound cards
> that declare widgets fail dtbs_check with "'widgets' does not match any
> of the regexes: '.*-dai-link$', '^pinctrl-[0-9]+$'".
> 
> Document the property with the non-unique string array type, mirroring
> the qcom,apq8016-sbc-sndcard.yaml declaration.  No DT or driver change.

Thanks for the patch,

I guess you should have also audited the device trees aswell, because
none of SoCs that are part of this binding actually use such property.


NAK from my side on this bindings change, Unless there is usecase that
needs this property.

pl note that common.c is file that get used on all Qualcomm SoC's.

thanks,
Srini


> The patch has no dependency on any other change, so it is sent alone.
> 
> Found while auditing a qcom,sm8750-sndcard board.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates recorded in the send report; the design decisions and
> any errors are the author's.
> 
> diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> index 1536fcd96..1745a8844 100644
> --- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> +++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> @@ -73,6 +73,10 @@ properties:
>      $ref: /schemas/types.yaml#/definitions/string
>      description: User visible long sound card name
>  
> +  widgets:
> +    description: User specified audio sound widgets.
> +    $ref: /schemas/types.yaml#/definitions/non-unique-string-array
> +
>  patternProperties:
>    ".*-dai-link$":
>      description:

