Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827774;
	b=vgIzp4ZIh6+PUgfgGoT4wSmSaZ4R9ItkJrlruSUYPWjtZQG45P+RoRSCsuUMOkdQz72J
	 qEkkQVYDYDvNU5oSunhEHxS5qMANtUsL9gancBhMBHMArBKer9glr4e0qki9HmtTVhs7l
	 AyV02/B/7tIOVcElWm/cE1xHksUMdt40ZcNjweOm8JGNUbZ4mCsQvNNuOxvIX46SVQCak
	 uPGA0AEfkQ+oYY+/Oji5ZvjUK6pXt7Z7EQOjbyxETas1hYUGAasCUaivfoo979GBbwl6l
	 7MswqzfvGP9g3qcRPtaizXs8oGUS1wlyK87NslTbp1LUvEFf3ienJBLg1NXq1R+2Q+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=;
	b=zSXApYUWjaLZRAxYQSUTXDMtIjHAkBHJjhqRq2w4FrbJ11jNaiK29jt5/Xz5gP7sLYbQ
	 JbrQQrG0mBESSRBTdgsOv2urtchBqLqjctYys9/7ft08BTnkO5z7GpzAhUEj87f3dbv02
	 rdTarENMeB2IIv8qfCeQKWT8kCUn39gS/oM8p+xBNJfYI6xVrf3zzVn4TkwR4GI9QjNgD
	 tGLCDev2QQ61fzowKaR767nAaKPa7rN9iBk+GTY9CHogCufnl3MttBEbmQ1HIFsFn36Nr
	 yYddu5EifqYTYVx1v9X3ectoLpXoZJ5mEu/UnUb5EwLn0K/RGDdcgYMRno+vVuUDlMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5AIyH+U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WUzPD6Ry;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477E0606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 14:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477E0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5AIyH+U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WUzPD6Ry
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EICUc931626
	for <linux-sound@vger.kernel.org>; Wed, 9 Dec 2026 14:49:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=; b=m5AIyH+U+2ENEp85
	QpJQgchlxhHvflzcfP51ncTdXNCVQ7fWYZdjJiFPLgiUB23SiMXcfdi9qAExkxut
	P0bWlv+wwnWgSFbTFyWRnsqtga/8r2HCVtr1fuBLLH6ifWrIM9UoR5gWQLjxuBsH
	tBjINHlL3xidhhFDJDmUhd7uy8V+fhc8H8cWLD8I3xSPKgw6KCDfUOjNUTfcrEoY
	veNwGDrqhDPHumvlyq9E70IuMtimm8Sg3VeQzwY/tP2LhBwZb+3ta7If8zGpXZf9
	Zdu2KX7OzCm0rI994NR0ApR7nIHqQK0qkEuYk/V6SZjuEk2HCdUrNL2jmbKp+Zbb
	rx/mMQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr84xb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 14:49:32 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc081f3066so18488137.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 06:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827771; x=1797432571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=;
        b=WUzPD6RyNy7X/ihroFJX4ic3S3Tz2ddZkWshoOGgbG9+K7zP7HrSXUNO/2VNFeyCdc
         OCxuACrqHiq7YinAWj4YpdoNmT2R/9PRUJImJdzF+jT6OvlwwjTK2Y8v74wb96mdBZmT
         PR+YOKr4u6Lz8P/3oKWSVXFtvcZaLnimOR5yogTHcpfy3LlsGB3xthZjkoAVNjfU74+b
         1QYSmIj4Z2Qa7+SdlMGHV0SI/vtWVqxqiHjTgKMTLNHtWLN/v5Ye4R6mFrlsPTm3qY5A
         IIVgs4m0ipyrEduko9vTWli4pRg4wt7LhYAsG1wITLriQqA60063R38W1jb69JK/gIbn
         OilQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827771; x=1797432571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=;
        b=hIH7Gutx2VwYbwAa634/gFyeUx61IAfZ0e3GZyIu7UT4iqglBDKFdnao+1jVH348n4
         V3KDViFQB+VGOpG9binL08V2lsyH9THq9mEwUwDpKlbIZheyJPSgCPYFlgpauaB57Xx0
         eP9QZS6SYvUhEJgTknq3i7JG0zoNQaAtsexSerTzjCBrnRu+iOoxPnlZ/aj8jsMAB5Ly
         ErnkW71fMjXe8JeRvXHylKpNH86V0sADrUS+RavVSo+H59X0yK8CGlGT3H0HVj6YKdIU
         GSnuxa5FobkWHOdXaTdoLEVIfBl3o4sDBe6n4V7TwC0Q/CNvsxZEsNI6WUKtX0L1SgV4
         /wKA==
X-Forwarded-Encrypted: i=1; AL+hErEMWO9NHaTLCqMydOtTutwb2pdvFQHVkIK93Lk7u15VoGBgqMEeJ1tUfs8iWzM8A8PXEPAC3+E1OLhLig==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9cWzaopz1HQfe43Akh3eIfKn3f5csvUknbPjqs95OW8e+oACu
	0ChjxpLhFKAPaIAqaSjqNuHqGBO4IPznICfRERD0o1Fz5joc69OgEaRmKN30htBFYjyrbsx2PdS
	pOf8xEYpPyl4i4JBvGk4pvi5UxtGVBD4H7ZZHb+jXEM1gRbhYZdLbSk330ih1d2BFow==
X-Gm-Gg: AZFdTZdn6eJWScBcnp3ZJDLDtZxKTXbUzRFxeo65j72N5jDtX3t1oSuQVo2eAg+RUNq
	vqp0zdCugFfX6DMEVjSoEG/KyfPPma5hYv4vZ1tMHeUIUsogt+x4ufI7/aPLrjhCIOI/iDGVT6D
	Ztov2wEJnpB2iCXAAY256o9vfD7v528T8UAAsmvrPEsW39EcUbMK0/WKfp2VBbGYYEv4Lr20rSn
	IiGx47XvkkQBAO2HNnUQ6ARDW4ale4pG/yNf9JlSZamrZnfP9fhrTtwWv2OeI8Tl+2fDYWuMqdk
	V5VLwK1b4g/cIJAgP7MU5a6cpkfUbSvGcxpL98qpbuzljWWZbWao4pajipL7zKgrWRN+zPIaTPZ
	eSjfERESMS1xIcOAAuNMdxUtPxrdbBLd9/8DKnl4dYIEO0BHDuO1Yab4m23Q3G1x6cr/wsw==
X-Received: by 2002:a05:6102:a1c6:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db48858895mr1093234137.0.1796827771350;
        Wed, 09 Dec 2026 06:49:31 -0800 (PST)
X-Received: by 2002:a05:6102:a1c6:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db48858895mr1093207137.0.1796827770814;
        Wed, 09 Dec 2026 06:49:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662fa48sm768204a12.9.2026.12.09.06.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:49:29 -0800 (PST)
Message-ID: <d900c37c-b058-47d5-aacf-55a1872b5254@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:49:26 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm630: Add the SLIMbus controller
To: fabricioakio@gmail.com, Srinivas Kandagatla <srini@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-sound@vger.kernel.org, devicetree@vger.kernel.org
References: <20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com>
 <20261203-sdm630-slimbus-v1-2-deea19192b3e@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-sdm630-slimbus-v1-2-deea19192b3e@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: wUdrz5CtFrR8lJGI8uCPZ7cdPd4pdxSj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX1kNZ2HyDGswS
 nyDh80O0PchxnmpXDZNNF0JJyHvkx/mZGRLgP10nHKfCkiBR8PzotXltabB0aSl7gbJtWSH7+KZ
 zJMKozI3I7yYq/WxJ6k2kdTFT4tAbEU=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b196a7c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=dOGttlP_3VR16QbyAQkA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: wUdrz5CtFrR8lJGI8uCPZ7cdPd4pdxSj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX5Il8wuIs0fvc
 ZxtK+aBbj0A74eeV2vTsNUzxFZt4U4ULGq66OFyOEybmNg4YNERG17v5NwCMLLM58WClQ99bO7l
 BMsn7fTdI3I7OTnprv4+ACF7mfeufBiKfq6ElCh43jtfKq3tt2DA1mo1wIETk13pWTFHkIPR/SV
 a0i8QpGkEFnNpOYaFfAQgILNrXGBlqxS7tT7QcEyZql17czxkGKttNWY18iTtvgSTgjp2j/7NX5
 +Bmr31GX1W0DLrcee0MkRKSxbeKkxmHr28l1a5yPB1PO5/q8be21MlIVygDLjV7zzJKLKkc/COQ
 /0IyDQAThF8RALX6VwwmEQQN02dQFdyivyIWPUKV1/tBxIc7NSvrH7ZdyqVf3uplRCom6HiVwZh
 qwGMvytnvXZdeCeD1SM+OkhQ0O1RDvxjRO6nZxUNwzu82BheQt4nQQZt2Vs5JWK1YdQs/tBOh+D
 tvJ28Nw8uoyk/Zorkaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090055

On 12/4/26 3:01 AM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> Describe the SLIMbus controller of the audio subsystem, managed by the
> ADSP, and the BAM that carries its messages, both disabled.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
