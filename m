Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887551;
	b=FnrIt7owbslMI7EbVmmxTIYy1W/eJXB9mcpOskB5N93e7NLwaEQgbzYNjmTrcMXdNjin
	 PWoMe8eWtQ6rhiSRDrgSw8MT2Ydo7ksU52c/iNIY0V7AR6wZpWfqPQdJRvwVr9R59lhwr
	 S6gZZfMqiNOAohG7+zeiaYt7tg+VysvfIc24w3rB/8ku4f7mFHqRMQtK8xeh00YEheOEo
	 t2neo7+mRdffRIxZnQyUS9OOQ7dWuPQrf/CTdFp6YAJ3p1e8R1F77+gzzrAQZQ6XU4hC4
	 Fu8joQPZ2SZdGQpqRafqOFVzs2pJHwexUNLyiMrx6XrLjPX6uS6l0O4sgXamE9ICbiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OepFUwrfKHIGPhgJ17BT/UcnVY2PTJ5R1YNRam+w3O0=;
	b=hPIsbkKrP4OOImxFBMp2yurTLFc+HBbfxYhkMQn0Uu4nugCMmjqtr7hBMsl/DuvkqmB7
	 1gzlMl1djL9/xDNbYy9jZ1LT+Qio+h/baqoMl9+ixj8vbZfYwN4CLFhU7cpzip6G9KYpk
	 HLyYTbyikTsEId1C2eL3rknEGW992vHOUChW+UR71Fbv5ef2y1ZYzmnjfHYaiDCUGiGPT
	 P2XHk4Ul1Yrgklr+XX52RTtjx9px2x8LspRRAAq7J7CQA6I+yn3rDErNnDu4amnMuDx+Y
	 3oufDmlAqpMQJEC7crGpHyVU4oD8uPYVcu63CUznaTbfzO4fydLd/4gqr46c9GAxVPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=acApSjOn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dfLD45sG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0CE606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 07:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=acApSjOn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dfLD45sG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA4S1Ml2398154
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 07:25:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OepFUwrfKHIGPhgJ17BT/UcnVY2PTJ5R1YNRam+w3O0=; b=acApSjOnpUj6qCss
	7huNLI/E6R5ZBd/EL3CNgzLjUZFSxC3IKIbH8+OePNKqWdqPPg16sj32WIXeaRKY
	l35AXOfvFaomvTzqwjKilfYLxsZM3kudsN2ldkJpHsbSnuDjqyTFI/K3bDF2+Cj7
	eIdfJgBVHlIoQ0DinVbCccKoErEnCxVXfs0Ty0B7WBRb9x3InNaIr7jUi5U42fxX
	3SMvywQ35C7CMg8Afp78aEpya/Iq6UbGyjPuqGk5jyh/V/FvuheKMbxZKOVWb4x3
	CIJuon0nPuFAroaOkwDRRTNeUD5at0UEElQFpwNiDP31mNMiNj9MG/XBAKALhhtr
	wQuMvQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n8jd6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 07:25:50 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so1071923b3a.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 23:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796887550; x=1797492350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OepFUwrfKHIGPhgJ17BT/UcnVY2PTJ5R1YNRam+w3O0=;
        b=dfLD45sGordgU7iVRcFavItNC7X01KBaypxYIOCAhkF7Gc5fRfobJs+NBnPqIn7nW/
         TS3y6TuERKO3m2Mh0zhXpzfaNWkiEqX1sFcnLCXvqDo8wQkgW/nsFqIMcdCSK0OkZDmu
         OuYrG403odTUkvilGBO8058IdN4mbogtt6C9VhA+E+cwJbxkjJD9Q0UaFuklTzI9Bm9E
         Nuf/AYhjrspVS1by+VApHMClSesHPIr69bptmDZGbq+p1wmRpy3y8uA4vZLVwk4nBiCy
         cYeoEFg2/LBseSQC6luSukaydSWHlPuEiiOxDwKqoGl8UP2okf2lonr2wEc91jSAY3wT
         OKyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887550; x=1797492350;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OepFUwrfKHIGPhgJ17BT/UcnVY2PTJ5R1YNRam+w3O0=;
        b=FJzDcuoLrFYv6I03sTNrUQnaa35ZwPXKHStO9mUyvyMsa/BYeafdlW8h5MLRXz9WAj
         /KqtPI+ynm2AH97Nl1NEs7T+w3EWoFYb7uP80v5ga//+GAMivXNXCmWztcQEM0GrGay3
         PjfjW7/6JI7rNAj7fEPuqKgOMDeQv13gGo/qIQEDCmSl4TgnhQHJQlHUcNE5/NTh9U/V
         bfIKmv6Mc0C41k0Xkf1joanc5dQysXoaZtEsOwc9NHIXpjRMKOL+3tkZjfygX34Zhk0i
         12WgBWwDaStLdjEg3Vder0nZOLPrjZerW7B+K7iwIolpVcZLT4xCBAAT2VJWyci+qDNM
         IaQQ==
X-Forwarded-Encrypted: i=1; AL+hErEWOsp8LKUPTu/v6k8kcyQs3ms3GqPTiElRfSgjc15Sa8es8VGGGutCgRrfJRRqeSDU8+nP0aafIOWppQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEO8j6CNLEeucc6O/p5SAKoCoNgbGpAbGqmzfUy3SxYYLsGmmOn
	+OwtvIIP85pUMF/N2xnRtMlExX5ALUvLhveNya5o9sGtonPeK5pkuCcVBtYhh1nWllLQJhqT/+s
	Wp7RIPg1j5oRmxxx64I59enCB+NdyGV+VZn3d0eBoXqYx/6rKfahnwAiQ88qSL0lC7w==
X-Gm-Gg: AZFdTZcDvr826S8AZMtPOREwH/XqATrm6urElLjysut2hRsx9hpEASlRQo6BfudutQA
	erbMBXU7Rn9YNayysEc1K7/CnBdSXiuOmIqvRT3Xj6QU2faofCJYp3mBvLPmcLg8V2pL2QyMPQ1
	lCTbQ5vwnNhNXIUQK6bluImq0Zqxauc/afmCu5DtklqHnCgkzQxeTBdyTt3WXdeT2npAMlfQoJm
	S83N5NS9+NYst1dbGAP82f3QVb82Fa27qrVisGGS3vR9Qu2ad250thNEWkFgxLXtDWng9gLKLYV
	r+avs7TGJdArqYbdQxNd6/vZEeAW0HRXfM6RscZ21scnDj9g4cfQXo/XW4U2Aip6cy6Vq14CVb+
	MeNI4yFicxtHvrSJAQksjWJ9OjHqZmFcn/3kr+vH9Db8g94YoXnGdE7tH5WAX+wrsL3euGdnfLH
	Ugww==
X-Received: by 2002:a05:6a00:450b:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8e6678bdc0cmr1440348b3a.15.1796887549759;
        Wed, 09 Dec 2026 23:25:49 -0800 (PST)
X-Received: by 2002:a05:6a00:450b:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8e6678bdc0cmr1440327b3a.15.1796887549240;
        Wed, 09 Dec 2026 23:25:49 -0800 (PST)
Received: from [10.218.21.218] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm1489181b3a.57.2026.12.09.23.25.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 23:25:48 -0800 (PST)
Message-ID: <a487b15c-53c9-4e42-947f-81e39ba9d7d2@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:55:43 +0530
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
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, linux-arm-msm@vger.kernel.org
References: <20261205-b4-sdca-wcd9378-jack-v1-0-60ec9bff39ea@oss.qualcomm.com>
 <20261205-b4-sdca-wcd9378-jack-v1-1-60ec9bff39ea@oss.qualcomm.com>
 <axbpV8Q/W2OhXvQw@opensource.cirrus.com>
Content-Language: en-US
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
In-Reply-To: <axbpV8Q/W2OhXvQw@opensource.cirrus.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX/BlLzk4KCvBq
 q3o7QNuhrbfrRKDS1cQx0UExTkwnft4fXhYhEIepqoz1KH4hP22vypJGoC2E1hXPlb+hl4sms3t
 xdC4aiB8BmQ6V6CUqLcAh7vbBVxD53Y/FTCyo19M6rMa2H/I216OQG0eRMXBUUZaqESnKP3Out7
 R6FC/Suwokb3f6zOzsHBOf6h3/yoA9+uleFG2cdRqv3O0hyW3mmB6EUjFTQDY6dFhO9fMlmW5O/
 Wz18T5aQoObgEGlimxvut8Irc9ZYCHCFkD+RFZwqRGAJSTHLAC8wt+1jlG0WJXoEumLCI4ragCz
 ISJ3J1dZIew4vJDmY1GkwKxFtTHGl9Y3R2CYOjbqs5n/zH04G2Y97kd0WbzsN42p+60dO8fe57C
 XShk1psew6arfEW0cZFgR0wW7x/yO6Tp7nEOxYzAiSzLhtKO4E/S0Deup+mZxzJGZgdOT3wdVgl
 W1EbcBw8nXqa/CPhFTA==
X-Proofpoint-ORIG-GUID: eMoL2IEVEUxSD3sZslyIpmU2f-1ro8aO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX+yC+EBQZtDl1
 0UjpAoTh6BB5bZW94QovojVOmNw9/sYsabZXd3r/HWjQ37h8QXGGDA3t7lXYzGmU5R06DTV1E/N
 ZFMeO2lO7ULlS4nJXos5fcW7dzKbsjc=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a53fe cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=R6QBPy2_wU1rOJjN0VMA:9 a=QEXdDO2ut3YA:10 a=0lgtpPvCYYIA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: eMoL2IEVEUxSD3sZslyIpmU2f-1ro8aO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100029



On 07-12-2026 22:43, Charles Keepax wrote:
> On Sat, Dec 05, 2026 at 09:29:07PM +0530, Gopi Chandra Sekhar Reddy Kanala wrote:
>> +	/* core is unset on devices that are not sdca_class_drv users */
>> +	if (core && core->ops && core->ops->post_jack_irq_process) {
>> +		ret = core->ops->post_jack_irq_process(core->sdw,
>> +						       core->dev_regmap);
>> +		if (ret)
>> +			dev_warn(dev, "jack post-process failed: %d\n", ret);
>> +	}
> 
> Would it be slightly better to register the IRQ manually
> using sdca_irq_request() that way the driver can wrap the core
> handler with the extra handling required, saving the need for the
> callback. Might need a little thought as to if there is currently
> a good place to call that from.
> 
Thanks for the suggestion. I'll look into using sdca_irq_request() for 
the codec-specific interrupt handling and keeping the generic SDCA 
library independent of the class driver.

