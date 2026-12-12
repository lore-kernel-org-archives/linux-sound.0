Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094734;
	b=GbTeiVVTKbopoT7sCCXo2AfLpWjobrD8ny8wT3DJGHgTWGKFh51rmBjBT+Cu+UixmASN
	 3YZPldbX3fT1/yPu4VoBiVfKxuEKoS3JmTEqMQbdcgE5xYseTudwdbeZIJznBqGC/dpNm
	 kj2CWGgw5V8vFtKNE925I2vQeAaQKoOzNT87c9mngFvE4C3r7JgDyH5GEdwAhYnrmXlov
	 hiw9gkfwlF2iGEJFizCXJyorFa8NlQS2g4wWqbmvZcPTZlVS6vF7zjdMAWJ6CK7Mc3lS+
	 7AopZsK2LlizTfGovuf5vARuvbtDgWPhAV2kPONLNPc5PFM4orn4GMbZca0a/XuUz8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094734;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vu04quFbJWEoT0FCMcNoyI0kskowM7QntTKKn+QHm+Y=;
	b=o1ZQ457Gdisv6ZapqkINSuExvLw3JJ0PScIm191jeuaZknCEd+QHjctnzXAwlUs93nUY
	 9kcN8n8uKXG0DaoQFhOWcyjmBoeuo3QcCOtgASfPv51xoVQuoHqH575QLUk/5pI7Gbixe
	 NPgmznD3b21mwACJQk9sXDt1x77wKBECfv6+I6tQWmBrk+izVS7AX4NyvvillI0Z/DpU1
	 FW0pjhEtu7Zpbi/xi+opObdA+k3bQzroHT1Q3NI3sE3gPcOcPeslTr4mJXxHgxerhho1Q
	 5XEQNTcpvEFkJ960uk3pnnQRgOLEQeK/uAGm45PxJSLH/lqFA3aEfAGouciftR0IVSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iPQoGDJu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ROf/c5l8";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A48606A31D
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 16:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iPQoGDJu;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ROf/c5l8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58WZQ161158
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 16:58:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vu04quFbJWEoT0FCMcNoyI0kskowM7QntTKKn+QHm+Y=; b=iPQoGDJuR65ME8Q4
	JWLDwHMpl/g1SEjgtuYRvCG5WzdG6O4BJaBImXVUOr/t/WOK1pnwfOIl1Ii2yqRD
	mr6E9lPycXIp6m5IzOt2Ka8jmGiK3UpjuRjovA2TkaK6m+0919JNWtZdf4EQ4RER
	LFlSxp9679XNHrFgizoljLnXWyh5hgo9ifwLR/JSSm5Yi0v2i2oRYQUHKF935hJP
	OFoBokQGcoeZDpBQ0WwnbsZU2gA4pEM5bfY6gd498/gDVIWHZ/5I/p0j/UEV9rb8
	jktaO5vx6fSy+N4HK4ijIAqInIANGYr/PBQN23RxUDeHVpo9e505y9HcSSG2YuA1
	yeWSPw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq13xb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 16:58:52 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso16549315ad.3
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 08:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797094732; x=1797699532; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vu04quFbJWEoT0FCMcNoyI0kskowM7QntTKKn+QHm+Y=;
        b=ROf/c5l8heEoWMJO7qDygpuziaAECmzyNvr4guFEHpESZmDxV21Dl3Eqd/G2m4GUuy
         vuBoboruhdfmr6qooLeh1ASWWrdUIi7WxD1BtxurFqCkdq3gIB/uUDZxhSowTbHJgADD
         zkbK4ygTn4h8i5H5p+jINzgRJzk4Y4NR4vrgho+UtqAx9HTJ6u8vlzQp53QNoYmxDjPW
         ddXALtDcpY5V1+J/MWLuEMqhVysdFhm8PvvtSC9N0WPQJ2apZt7vQAQfLvro1XL+wmtB
         4Yf9fWOr0FNUkhzn/bjQRZ6THMHr522FVzF+8e1A64qZmJ+JRlLaIh4EsTRB5cHaMuvu
         nJXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094732; x=1797699532;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vu04quFbJWEoT0FCMcNoyI0kskowM7QntTKKn+QHm+Y=;
        b=MMOr2H4pwysXCIjvbfNXYBh4vHQ2d6uDAJhlVk6J+hWu3TGNKRz3XCoUS/Rk0i/g6p
         xYi56oXfpJ1QjsR7WAjSeEzou3EnLrUqWzlHCN41yrPFgPJA1zWOdyiCZtHRsQGFwKV4
         lPuVbSfeBjmVvv/ZPSptcaVPuqsvHM0lPP7C1YFj73c7AXtWQYDSQrfO6FWiLryTbisf
         WyoM4tT2ax7mO4+pOzKnk2IAfACKK+za79doisSrPOZjf94eyQOb6dcWUzAXVYJru6/Q
         f9xsA8Jh6RVhaLVH6ZzG5Wo3FTfVs+b8BaucNNRyeKXBhGUoTLmbG6uGx9qIHSGSqOxN
         w5fg==
X-Gm-Message-State: AB4q+uHPiuKQ/pYKgw5znzet/Q7eK/sNIRshb9Dml2I/as5qEUtoZ9yW
	lvgClxASd0RfFqHr22Jjr4AAtPaAogCnO3ZCo5u6YbCAAkm7dv5AMp6A+bEc3iDZC64271dfr/o
	KdEJfVTh64HQSiyqTo3JCA1u5F+f+zyUnQk6K5lYtJJ6aphfwOXuxNjKqNJjzhtQa+tdkKETdrQ
	==
X-Gm-Gg: AZFdTZf5x5ssduF6plv1Bc8guNBK+QWfAcHd2f+jQIXHZGLoxA567v0xJo8aqhu2GUH
	LYPNC31ZaOFnQIlRDMtaImGmH4eBdfkgevyPl/RHIq8/tX1VgD1LlWW33USud+pzIAt3NcxtBLr
	KS40GKkURty0ZqILhT0S8nrUx01M4+qh/bGOIWN7fn4nz/e1PTDrCqYUFU8d8AkZt3FPSIXrsX3
	N9+3ciFgyeXRxlGkROeTqDpLQE7a5q1H5MyujOUi0l1D0M06UxGa54BYFe9EMSS8IuU0TIxErgI
	GCcIJYWOI90Xd847V98BhHHRhxJ4j1Uk9VDzGTKbQUuHtFHPDHLb2sLSjYhEDPlmaX3j2yUp+Xn
	MeJ9nknrAVMu9+8Wgyq0dZFLl+PIGJcvb6tnTYZOir2yjRM2BvIZH/ILEWPb0KwNqMPPn41JYSk
	twnF+x
X-Received: by 2002:a17:903:3550:b0:2f0:a8b5:4330 with SMTP id d9443c01a7336-2f4a9299ce9mr11396455ad.18.1797094731905;
        Sat, 12 Dec 2026 08:58:51 -0800 (PST)
X-Received: by 2002:a17:903:3550:b0:2f0:a8b5:4330 with SMTP id d9443c01a7336-2f4a9299ce9mr11396345ad.18.1797094731424;
        Sat, 12 Dec 2026 08:58:51 -0800 (PST)
Received: from [192.168.1.166] ([106.222.228.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c320sm5642595ad.64.2026.12.12.08.58.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 08:58:51 -0800 (PST)
Message-ID: <47e0cfa6-a2a9-46a8-aa12-18de0e65c3df@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 22:28:48 +0530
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
Subject: Re: [PATCH v3 3/3] soundwire: qcom: force runtime suspend across
 system sleep
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
 <20261212-qcom-swr-system-sleep-v3-3-b4d5d0237c39@oss.qualcomm.com>
 <sashiko-outbox-265716@kernel.org>
Content-Language: en-US
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-265716@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2NyBTYWx0ZWRfX4Nd9SLMZGNrN
 Tx4Xx8njfjkJDXkwlmZC3hmNsZqHPw+A1lq7yNeBruHabxjHXM1qjbpSFhEJqvCPyLpiW0TeLuv
 WzQ83kLZ8yQ1rqMJ6xwkuxOTNVDW7udqPGrrOtwHIt2HcQ9r4/CwgK2RfMk6IReBh/CrN0v5jbQ
 54JZ1xRKPO1HTQs90yOHTgRg7DE7yE5cEkkEuBpttbn6IoIoQhkEFpWlMR5PQfinxmuHesV416z
 WgAcQJ86dmVuwIRaA3/hd4CVKKjiGvOUqm8bF+KnPf1eXUAgomDQXNILbqIPtZYQgigIIzZp1ml
 nT9bFtoAmzN2Dhg6PC7PSVixXzmJK/TfNrUMx2/6hX8UJi6XEnhmwb8UCmjKNlNQnJZ5wxfk8tO
 cpfjBQbKRu+p5cVMihae5Z+bLsqghkavDVbz+OY3QCRwqL+NWg6/fUk1bbX9yuNaBWllBaB5M5g
 sdA0vhkEO9hCtcwAAeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2NyBTYWx0ZWRfX0IWUEv44SRBj
 lEesoztQ81xmUP2mOk11/FVRJ7KJdhckhm6MFhX/CxCekDHvfSXlGnL1SOQ0Zklv3fNjmAJbbOO
 MjubwROHmkb2NjaN2eNraEHa61Jr1Ow=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1d7d4c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=4gVs7nS4fONKYS4wha9u/g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=cURIEVlYHIL2ZgOgXpAA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: hpppuUbqLSauH13AT5na8XVB0nGYPbl8
X-Proofpoint-GUID: hpppuUbqLSauH13AT5na8XVB0nGYPbl8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120067



On 12-12-2026 20:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [Medium] soundwire: qcom: swrm_suspend() skips active dependent if
>    primary suspended
> - [Medium] soundwire: qcom: swrm_suspend() TOCTOU race with wake IRQ
>    before suspend_late
> - [Medium] soundwire: qcom: unclocked peer MMIO when dependent
>    swrm_resume() fails
> - [Medium] soundwire: qcom: TOCTOU race in swrm_resume() unmasks
>    wake_irq while active
> - [Medium] soundwire: qcom: race on clock_stop_not_supported in
>    swrm_suspend()
> - [Medium] soundwire: qcom: wake IRQ double-disable race in
>    swrm_resume()
> - [Medium] soundwire: qcom: slave irq stays enabled during
>    swrm_suspend()

I'm reviewing Sashiko's findings and will address them in v4.

--Gopi

