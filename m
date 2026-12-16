Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422868;
	b=oBqfF5aXGk4QjWEW9W/FWnIJQWBfFNY2RDFFeI4ROecBaB8jpemad3DAXYfn4MISZOok
	 dR/s7G3Av1YLs0x9hqWkp/rasWy8B4Qp1fcZcwHQzpcu/ySfkpbKnAf/teRm0Bx94FDi+
	 o5hc6IgbolEfV4lb5ri+1Nf7AKKyQtqDcivN3ppbMkdEwA0QQ7qUIYZ91mVd+40hpldQf
	 uGV4cH9kyLWrf/0kpQfoRnkm7J6k1mhq8H4X8yOb8vfdTWm7DfsoLvlAK/TZz+rtwl1H+
	 lbSxACyocvDODy9uiV9Es/CToxLeRzuJyizQetXC9mu+3Gvx5w/MQw5DajZDOYV27wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GM+jIoW4Rdiu27CLa4JdFd2xEY1+jQjGEAh3+MCXjxY=;
	b=QsOvirWk0jvQRQu8lM+B9IcwHJypuTj4J3xJB3OICgSLtV5SrYnQWDJ8/ak7ynuVaMv3
	 rMkmL/RFpz7VuedI2TLSvpds5xOCdMArpXE5fcOqljeLN9t+LtwQRN+ryRZSg5kDqcSYY
	 u3qUd0BS0lB1DVfHc/CyzK+nmMPgQUJpOqvhb2d2jGW9/MNvUc1rX+VkyOJuYGo48mlDz
	 Se6e1kCkcbZixFTFZENFX6xopdA/ITAIy2B1AS28rXH9FbpmKuRnvHVx1IBZ6p5ypRp5h
	 +ne0Kws6U163E3u+Cel0pwqsJGbZMGSfRHYcOL26Qy+uoBuIA2QGgYzI7Xv14GXAQ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SX7bOi6Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZiZ0db/B";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C86606A32E
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C86606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SX7bOi6Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZiZ0db/B
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbInJ2331156
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GM+jIoW4Rdiu27CLa4JdFd2xEY1+jQjGEAh3+MCXjxY=; b=SX7bOi6YirZHm5HF
	Pd9VZtbWGEcoGQjwFshOE6dAR9UBpj/3KZKZKI/4272n8XgrIphu+rfdP1OxfHAy
	+NhRqvZyHbMM0MxYsfrpmalKYBn3dtGPnH3g7o5WPzTiiEapdp1N24qVEirvjw0E
	szLRt5HkIR6XJKKcLpEGFYJpYKWIbYt7gkIW55epTHmapk8UJ6afxnIVCx/uzu6n
	iA1sRzPyxYZ+b/F2HgyIoRfWHm35ZTE/pffRGJ8zTSy15/9PhVU2WEEjAQDMbXfs
	pgXOR4KeNwJ4JD6v7g6o8uBXMYT2TN8rDPn9P4J8pyJphieo+GtylBz1f+gkwd1m
	jCVsyQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53nrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:07:47 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0282786c5so130632e0c.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422866; x=1798027666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GM+jIoW4Rdiu27CLa4JdFd2xEY1+jQjGEAh3+MCXjxY=;
        b=ZiZ0db/BYLKn9aQVh/cALi2hGeIjeJWQkNz20+ZSNrAg9a749CSFd3B6m/g6STeSqU
         swbjemM61zpSZkPZatgcJSisXkkvkAttH+gKAHTCac2jQn6P4fvX9qZmebZLel/N6Yyg
         UOR7/1xGiXDn3TdDMF+lJaXkIpJYX+ft/QxS5KOc4hGmNHI2CCSOMGnoqYMBF736ABTQ
         +5ZJRTSzRj1BOpeXmyAthB5vv2n75zBrNZR67Zq/oPKtKDRxSXeOGw8h8URoaOT8vcY5
         CxQPIAR5fCXWxK8cNjwqCqw1EDmVcA2ZrW1bgOhxvlrZsoCazO7y3hpHUErfwTS4XerT
         PFLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422866; x=1798027666;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GM+jIoW4Rdiu27CLa4JdFd2xEY1+jQjGEAh3+MCXjxY=;
        b=xbB+hf1Fzkh5S8EjE54fKpmd+F3tNY0HYwJZBeCZHKfGZ5D78BOLMx2FxUdqoExt4T
         r6BURAXkKlzyHY+6yYS/rGRTJpuS1IgCXho9rP9PvvmFs6c2JVLArv8bjoVh5bIhegsm
         oIHBkmQndpMHcmN5B60UAv+8u+mZ+QeVkPeOGbWEswG89FcEcLnwL6h7hDHnCgeaP+tl
         7d+do4onIYUyLa3ghe0+Seb4c8egqddnHLEpWbXD86l+YFblzFspTZauLIe2pjH+ASXo
         +9T0yjZcPsTaZeqjY0xasP9GWOvEvdZS1GP5zqcNvFS/uZMdwtuEAcvwkmL3A8uD65T2
         ZsTw==
X-Gm-Message-State: AB4q+uEdfegZRd38wZskh9TG3+W9Lfp7jr52RKMXcJE/b7XioYmqBQSI
	KvjrmeqfgWunYrrGHNGk9Ik81dwA37tf8Wz2sg568PqyknrfGksF3vjJPgMkGM1w6vB/Ew1hP1D
	vcxUww8HPNKHs0WCIBB4bTJ8xnG3KaYTk5ZiLmvKykd7bw9N/ycSjZ7F6BuyvrNDc8w==
X-Gm-Gg: AZFdTZcU3I+v9WqU4rbzPQ/VL/wbvVlhntXYXtjIAU+5AiKV9hkruTeRf4p4cMOvRtF
	Fsie49j1waiD09oXCNiziev6WWKPRrShLCnc2F16qMPDIvoLDwkcgHpc8C+Kb56En4+JEsYlXRX
	HyJc7qFu1zozHe93j8Ji/nQoU2dYPBD8n49M3Cb+1U2TswEVYOawfdJENRKTkz+tfxUhQTolzKf
	VKv2SW4aArVXJWtvilyAlPKzCsLcc913ZPdYYn2JX8FTG1RSRybyRbFQCPh6+CL/FdmnqMCjO2Z
	mpNa7HmTx2HCxWXh6jIGgNkiFPJ1kIn70ZZk0aueDrFY77NrC3cHwajm5IP74PN7lNjyRrtnSDG
	qU1gSSd2GfpyzlNfe2hXRr/4TgMnVHML9W05aMUsT11YZYS4p+c0ycCZdnwfnBU6w0FH/Wp/oLE
	/dc0eDvg==
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1252196e0c.4.1797422866392;
        Wed, 16 Dec 2026 04:07:46 -0800 (PST)
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1252179e0c.4.1797422865990;
        Wed, 16 Dec 2026 04:07:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm70642966b.67.2026.12.16.04.07.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:07:45 -0800 (PST)
Message-ID: <006c13f9-036d-4e9a-a22c-a57e39462658@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:07:43 +0100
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
Subject: Re: [PATCH 2/2] soundwire: qcom: decide on clock stop when suspending
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
 <20261216-swr-qcom-clock-stop-v1-2-7ce09519540e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-swr-qcom-clock-stop-v1-2-7ce09519540e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: gSebhTbDj-C2JWWo56cbJMPM0D_Ec7rI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX+zDU1LfhJ/Gl
 tAwHwc0HjR0SBk1UmaVdNbdPbUci6+QJNMs4rXwOq18U7z1faWUbgaUqqno3kwCD0gt+9GV6LWL
 zRm9V3cBcmPwZknJWXS/n8IVm3g9DME=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b227f13 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mc7-9WEbYRzqC53E5qEA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX13ZQgt3LB3Bo
 lnhLuH0+myGm4NkVt+6WGcd7oiscf89/wu4XMI/uNpx/gdXZH12xDXUIO55ewwSHNLBG5XTAzCX
 +6L/5H3+5MJDAQq4h++0+kP4dqStcr1fmzk0BDPb8cs81Rdpm1QEwjAMn/McbgPsgw+Bu2tj/zQ
 YFhx2rJlFjEu9nA4dNoB4Jk3ht3rS7HUIMzLJClMAx/Rid7cAwYMNb/8MLxVQtTAdcvoARyUZhl
 r/H7EU/TN132hiXT3JYUJnr0gyUQK/Sr5XHmr9ts6CHFGtpp04YHb33pT7W+LkoNdagxIp06ef+
 LNDYrDDrfBY6bk5B07jK8oPSkwE9VcByXa0oC6lkm3B/ossJBt/1rr2gKxVBaKt2FaDYXrzwrMm
 Hm11SXPUGgiUCXkHgb/exDnvsjbHCCJbxAG9zmNY5OgGPm612eCpfkugHWTtp437C4gyF5zGG3t
 S1Qwl97xAh5YBGct3dg==
X-Proofpoint-ORIG-GUID: gSebhTbDj-C2JWWo56cbJMPM0D_Ec7rI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On 12/16/26 12:56 PM, Dmitry Baryshkov wrote:
> On RB3 the WCD934x SoundWire link at times stays down after a runtime
> resume, and the WSA881x amplifiers on it never attach again:
> 
>   qcom-soundwire wcd934x-soundwire.4.auto: swrm_wait_for_frame_gen_enabled: link status not disconnected
>   qcom-soundwire wcd934x-soundwire.4.auto: link failed to connect
> 
> The WSA881x doesn't support clock stop, so the controller has to be reset
> and initialised again on resume. qcom_swrm_enumerate() works this out
> from the last device it enumerates: it clears clock_stop_not_supported
> and sets it again only if that device declares clk_stop_mode1. A device
> whose driver hasn't set its properties yet, or one that isn't on the bus
> at all, leaves it cleared, and the controller then stops the clock on
> suspend and resumes without the reset.
> 
> Decide on suspend instead, from all the devices of the bus, so that one
> that doesn't support clock stop always gets the reset.
> 
> Fixes: 4830bfa2c812 ("soundwire: qcom: set clk stop need reset flag at runtime")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Same as

https://lore.kernel.org/linux-arm-msm/20261213-qcom-swr-system-sleep-v4-1-1f94cd0d842d@oss.qualcomm.com/

?

Konrad
