Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887060;
	b=1xyo05HyMK8D8OC+w3cRUH4Xt5hjSjqAgaxwJsRlS05Z9+75NGJaYNwFM1SKHJjl3JFw
	 HRxGr2BGwq0Uq/IeXOqGOjB08xvUHalq5I1YBaLzldK5LHJWqzcVXEk3Ay61LwMn9eSmr
	 RarNe9QcDs4Ls/2z7I44I1/zlwihAJMNB2wOgqAjeyNYVB1KNInKqTh1/WqttVzIEm0yM
	 QqmH21IEJXVoxLHN7QBQBElXloBqSMqdLjz74JkRqO6yxkc19w9miRgrbJyZiot50PiEv
	 gzFz9KjIKbxygt5StNRkTHmyP7bJ4uOKf1+Llz0eEtSwKiopG2HFXjaajm2ZxplWo5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887060;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q//49QZeZXmyw+fSslG21v+lyV0xV/Ww4jv6SyUavng=;
	b=JqyhkM5Cb9fLshSB2r4RJgjsXsxPljPWuACJrFRI680jiwLTqO98A7Mtpw4WzhtnQRSU
	 Ys4whIe6ShnfHdguxlJapCC1U2ruRFig2BcRyPijb4ahMWJnFSZymbzwZAT2ULjfDRYaJ
	 DUEOF8gkqcQRW8ZaxKpFKe7/NnVlfjIfaSk4Q/fUjYXFSKdSOTHajSJl9pgAQCaKPv591
	 TKrWasGgTcrFDnJB7ufCUZcJ65VEwiWz/IRoxY8BZTP1sFrL4N7f8nNtc9CePiUPNVocM
	 PStUn3Hcc4nWpTQmR11BeeQ8JHbCAR4d03xqtnAs74unvFFCK3/fNvKEaF/UcsbW6xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE4RX+Ty;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q+tEGndy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E97606A331
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 07:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E97606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE4RX+Ty;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q+tEGndy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6kUvU3135625
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 07:17:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q//49QZeZXmyw+fSslG21v+lyV0xV/Ww4jv6SyUavng=; b=iE4RX+TyZ4W+S7cI
	vAlSl0R+cs5mzfuTU078fKEp7zFMa3YfgMeF75P7ZuBo6t0EhrVmhmmkxVBj2Ijp
	MRTOXXBBauy8siQvF6D5bAwTewzn62ZSUDooVeaPW3eeCYSASbtAxkM1VGVYjHet
	MMwKhT8PW2iDVhQg2Ugkvhaw4shyYUGNXL+Qnz2kEvjS17yIPr+xw/ycXnzq2+Lr
	m9fOv5HELzHvlaTkT4zYJd3xDed1sTHcxOj2Edxm2MfZN1l+/jD/THabKLNORW6G
	rZltLYGvP9jvNIzLCLOuUypoNwTAWk67mtHR4zazXujDcwKugi/cEaeu6d/urNEJ
	FhJLkA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb522xqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 07:17:39 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f022026e60so7286895ad.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 23:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796887058; x=1797491858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q//49QZeZXmyw+fSslG21v+lyV0xV/Ww4jv6SyUavng=;
        b=Q+tEGndyBVv+Sa5nph+XbgctNQWlyxSjH3E2+rn9QPQBl+CgifFG/24e1YTuW76Zn+
         8C1KHcQcTvjXs+uDFt4Qjg7fmi52qfMJZXjpVxixKamyT5bl+bsBAWrr0ip/0VrBGv4Z
         RufWkIddcAKfuaq1bfMjbuhPdGVQ56F8KEddav3N8flXE+9a+TFxjzJZ5T+geuotmRQe
         bl0v6OtVlKwssvJR9u2YR0ag6Gpbbm9ipgxBx7fg7gxmh9ZNuQQ+Iw/GIx4Al4APmPrX
         l44Eek4+08JoFL/MrrXqEC5z4jvEdLx5GU0FWR3EKT3dJ5cRVQY01UwxYOA9acOiV9zj
         iaKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887058; x=1797491858;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q//49QZeZXmyw+fSslG21v+lyV0xV/Ww4jv6SyUavng=;
        b=Yr5p7MVpHJ9E4hHq5cWrJ3u6uflnM4PZEa+avhIK2oTa+NEqMA5wPgWxVK7SSQnNoE
         EBzi5Qc7VK0rxvxSOyBDq/4BHD9YbeX9sajDpZ9keT8vJfj2QBAy5EYTmdqvvjLCv+Aq
         NFA/ccdMVm5PGj9aFGHmjGkQ3uuC8T160biQyZiqcAKw/gjvxr5XEtWBPaOIJuGSsOYl
         MU9nQtfQXtMs7lVF3gZGwAJ+AyfvrUSldwZsfFhpFWbYvO4JucO5z1HSLY/YZfl3noC/
         wsiRlbzwblzs2xxS82sLrCRFQELWT37ySKnWfO8MrV685rR1X50oBisdDuUlneXxZVia
         Osxg==
X-Gm-Message-State: AB4q+uHdPzq4Osf4/tUylzC+784RmoZU0b+TdU2+sACQI2ALFEU6L08u
	i/AXAdgTa/LdBcDSfx26m2HYHJZx1zaGHLqRPNTfhO1rTGIoklbDWXR9l94cs2Q97TpST20if/1
	Wh8Ma6CBOBPqXx/XyZujCmzh0gqDXmIH6j/bVqNE/FFSr4qZ7mVrY/4bctuijhPIOCQ==
X-Gm-Gg: AZFdTZdf5Ww87bK6W4LQFYHEqyEiuz3Hqw8lexApQoc9vNv9tCmpMCEhwcGxet4QaY3
	rHxXoFQ9oWX1pSIFZFMxVg/fZTKczHQhWpbSGlZi4hhFpH7iakYQGllI0WLjDpblNKkOOl7CNeb
	V+Q0z7pKZhT17EdLTUkKFkA4m7bpYcek3jtbeDahV1muoV2h10Fy8lMKxfbKeD9zSZ5JhrpKnh9
	hzQwb2jiZH/NDBVEjUXUT2hn27NyNNVHxO5Wy3y8wIuYjm6VQCHdRUjQOzTtpb7aTknoZAfs9Ub
	mlMz526tezoEt7gAMhQVD9IZu3PJl4jqGOSAncgtiZFGVZRlFvtrsB7o6dZmdKcDCqc23rRpRCl
	/wODkQSw7VIQlk+TEd8paEsEz+nMXGU79/rSZbQNtiDEV4GjSOp2X/6DcIkoT6KDpXil5Z5VOv7
	G1
X-Received: by 2002:a17:902:d984:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f45738fd7fmr13831375ad.9.1796887058013;
        Wed, 09 Dec 2026 23:17:38 -0800 (PST)
X-Received: by 2002:a17:902:d984:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f45738fd7fmr13831195ad.9.1796887057425;
        Wed, 09 Dec 2026 23:17:37 -0800 (PST)
Received: from [10.218.21.218] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3e0a30sm32880915ad.53.2026.12.09.23.17.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 23:17:36 -0800 (PST)
Message-ID: <3371dbe3-b50e-4569-8d6d-1bcd0f16f4be@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:47:31 +0530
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
Subject: Re: [PATCH 1/2] ASoC: SDCA: add jack ops hooks
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jaroslav Kysela
 <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-arm-msm@vger.kernel.org
References: <20261205-b4-sdca-wcd9378-jack-v1-0-60ec9bff39ea@oss.qualcomm.com>
 <20261205-b4-sdca-wcd9378-jack-v1-1-60ec9bff39ea@oss.qualcomm.com>
 <7bf65f1d-be4e-49da-b90b-ad9896900642@linux.dev>
Content-Language: en-US
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
In-Reply-To: <7bf65f1d-be4e-49da-b90b-ad9896900642@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7CuTm4UnREXoEPP6-__kKf7GqMfTO5gB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfXx/Zi4djIh3/z
 m0eJ9bLcculJZZBo8yfVsnR5Ba0oP97SUyQhXb/AhTDOzBgMk75vSFDsqPfc2ZXS47byvfmEFq9
 oQurCQIXzKyNCmlds4Q87uqsAxe2E2Jl/tZOD48F/+rBcuabxQ8333cxpMckeSDfGdVsIjdp+J3
 xv3jQ7aC9tkYaUwM94ZZqZxyon3k5Uge10BA8C3mi/BYaLkaDBeF8Tz4ey5KpubryximurXxQs5
 via6hCptyvD56zGkQE1l3t9k2mH8eJLrXlTz9SDD2eoA9RUPsasrWyXh9ST0kfRqaktXi9+u6qd
 5ExVDvp4kc6EEsEa4+PcVlzgvvPMCq+WRtDu+CKxv82bvwtH1toYs+5JcMhE2m6v2MXCnq+ombV
 8Nrimc0wWC+UdN5icCMb/GYBSsCQDGEtzdJQpiQd0H7A7I7A5cYXuVIeUW94WFksntkNoguvvLm
 9C/0fo/vV9m4Ru+Y2cQ==
X-Proofpoint-ORIG-GUID: 7CuTm4UnREXoEPP6-__kKf7GqMfTO5gB
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a5213 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pMUA0EdJ9pgBLVZa7tYA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX44j22CCEQy03
 WvxytmBjJf2DGnqvPtVFHyMUaIN1wuSl5Kz+Q+ts5NJ6Hq6p6tN/zZCJIhmfcu26ruMM2aZwbG+
 fLIiCVDnkpJSKW6LK8pq3OjqVAw/8p4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100028



On 07-12-2026 15:38, Pierre-Louis Bossart wrote:
> On 12/5/26 16:59, Gopi Chandra Sekhar Reddy Kanala wrote:
>> Extend sdca_class_ops with two optional hooks so codecs can defer
>> enabling their jack-detection hardware to a safe point instead of
>> driving it from the static init_table:
>>
>>   - set_jack: invoked from the class function driver's ASoC .set_jack,
>>     just before the jack is registered with sdca_jack_set_jack(). Some
>>     devices must not have detection enabled before the machine driver
>>     has finished registering the jack, as a detection interrupt raised
>>     while the card probe is still deferred cannot be reported. Enabling
>>     at this point also means the initial state read by
>>     sdca_jack_set_jack() already reflects the hardware, so an accessory
>>     present at boot is seen without waiting for a transition.
> 
> Could this be used for the case where the device has multiple jacks -
> which is supported by some SDCA topologies? The wording above mentions
> "the" jack, I wonder if there's really any restriction on the number of
> jacks.

There is no intended restriction to a single jack. The callback operates 
at device level, so the codec driver can handle multiple detectors if 
needed. I'll update the wording in v2 to make this clearer.

-Gopi
