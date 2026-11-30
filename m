Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074772;
	b=bnDYV3bEg8xqrdfqMaXPOar4uHhykdpE/lnPvKDlmNkgmLRr7HzoB3dmDZ0Dl1fUPKGj
	 bhg1nhdqpaPgRKN7SBUhLPDNeh3Xzo2LKNO4lezjvV4RUu4Tnm5knPl6Udt8I6DapwK5P
	 7ojMG9ePcaU3C5cVKWMiLlizDnZXm54nMZslFtuz95qN6KqYXiGkQRPNgHd3wvMoj281e
	 8jccaDLpFperaG2Y50NwQQOl3DZgdZl8DauHQnfHKY4QqCneakB5i/8g/qV5LFLuXp/+U
	 kJglGV7w1jJaEsW7uV1elkeStx+aRlNSk6/mZD6Yqop79VsFQUQwUqHbMbLpcNHOiqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aK9WmvSRwLHlOLkcoCjcUYw12shTPpiCYfjlHUSPAkI=;
	b=kHwknbhYl8K036rM1V9WCGHw7t1qOfn7lr73J7FtQ5zaP8kLc1xfK9n0eb6vn30zL44/
	 5mHsaXxOq1VRoZWkxEf/61L9pyG9eKQnwnO1rEkrtZVNwj8vtqf1MOpahoOH/c2wsnR7H
	 DbFaYfLixs2QpPEvG6LUXbM/LrLeJmQRGmnVQrC8bK0sHKcz8QSowCjcZqKBFpxAXowpI
	 CmfPJ4E7vPL6T1XG7UfSfEGYG2GT13G6ISHDyJbWjVZpvG0M47sB9S0Hl649r632MgzF7
	 aZaZPjxTDv1teBXEzhxPWstsETidGU2Q10qCXnQXHpPybnQFc2+ASV1PKoxBU545ELg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FsFLq2Jy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjzdy3Dm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC86606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC86606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FsFLq2Jy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjzdy3Dm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQHRl2033150
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:39:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aK9WmvSRwLHlOLkcoCjcUYw12shTPpiCYfjlHUSPAkI=; b=FsFLq2JyxbENBGsX
	VcST7I+xi5nCpfJXXDEAn0OScGxeAreBNdtwYKxVQG/aGJkRCpx0JSosNTu0RFtT
	/fUMbv4oAjPvxmmyk6FVAUMFdpnn9OP8nXFu2iKn0bSXud8Zo95Xd8lF/IefHw3m
	yapWtMIPhDnr0t6s9EoCHIARBWEBRRNfmQt3F+h7BQnH6dBIZ5BymLgedgJM53hp
	mJ/AdQN12vL1LWHpJgnJ43iiJTaXjdgsQz2d89c2fg8HjmHxIZ9tcByCliNj9dAI
	No69uG13qyu3eaRTJjb5Lo6XxhiZeLyApAfE7iD+HFOGxNYXTGj7dJPhqlDBcDem
	+fEuCg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0k7c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:39:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fcso173786485a.2
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074770; x=1796679570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aK9WmvSRwLHlOLkcoCjcUYw12shTPpiCYfjlHUSPAkI=;
        b=cjzdy3DmVLKIEf08xP42/+IysxXBBUw61IdC9RMyS0Fgh2r6m1pWv3mWruy8lGFYxa
         IUuvmM/eDpSC/fiGNoNrMTk41UY7+5SdM4eBoRPLHdJG7H0P8ESootMU1f+gv1DdC7JP
         tlsWSnwKz6FGUhMv328500Hr32Bo4OdDlA1rP/6vcd8JUSB8iIA7yud82bP2UQ+zdZqM
         mF9AqoXv3tDKMX98Zb92XkME+jAFI6Ai0yyyIe4k4WHo59Xbtr1nPv+CegJMgQ4VVayo
         w78WAXuYMCl/Ualhm71MZQIQjqtm3a1V1b3tZzZqVfDzznyYaWzQ8m7y+Ka46NSku/3a
         xMgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074770; x=1796679570;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aK9WmvSRwLHlOLkcoCjcUYw12shTPpiCYfjlHUSPAkI=;
        b=GF5gI1ek5ebnFkQVquMM0N/kaHxdG2s+jwSuN1YAYJkq96UwvSjbgycG4ofd7Ze1ab
         0A8MnQomv32lLwqxu75HhBt2DgG3S85Oz7gpuhV5jb/ivmfu/h4X10UHwiVARKdmPbTD
         9HwSJ2fqH3McBBJRhhIsEGpLqqsK0tbdwgQhHdmgce1YiX4DF2tyPLnHGMTIXcHiTBos
         2+Lb9iRFCYIcTY2LbooTObRk/wEr3O6FVWF7DqEnQtlGCnU7ucgOnRWm7RdTjo4QegHq
         X7LMvIsNrkvSID0T/X0BLNHY3sfAeaI6cEU58o6qn+jWr/5V5zNqQHuBgd6xfyDZVcnP
         kpgQ==
X-Forwarded-Encrypted: i=1; AL+hErELZta0a1cr2aIFK1KBWC0IKpfOrxCIgkphMpMc/Kudlm81d93gLRq6wL1s3xMuwA4EyLLP9TchyMN/Lg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZUFonz4PUF4RvRn4kg69/hSMxqRYQoSym94/QYuqi006QzKaA
	Gq3Smq6DqpYi8YNe4IjW00wrWu+dZP93DNmyR426a3VpcCHZhlVelFmQkchfgxTk2D6pJEQOj3P
	Qmqd1vEvoUtQpcYfVnmcxWMXhFILTxkqoZiAI/7sZwcozEZvoEaxuCEjgg2ehVG6mVA==
X-Gm-Gg: AZFdTZfSC0q8XwZJwH4aEhz0gVU/FKDhczhoVdC0AGZ58lXuIN8FeM2dxKIixX1FUZw
	8PN/dBc/SFtL613PQAeX73WMb+0OcX+xeFPz4dnjGv0i5VugvWCrcBXXSXDTMoxE5vhSdx2L8Q/
	aUtYULmIzQo/2qJm2gk5l4THJ7Bm5yDgjej5fYuUVGzcdvyM20a4DeBiVShWB9FSHBJwBWTU9Iq
	J3jjAbWqErMCe+0e+L3Y/gZ146E0bSxR2w8SYpd7MW+jZ117tQpqlGmGK0j6dOqYeGPz1+yGk9E
	GY8+xGU1g9QPD+ziM5Ay4y6A/GBc/M/G+ZbzkHFgflzY55UaPAdKvEGDvpKEmZSO+YB8HhMeOZc
	gp961R77M0xUm48JLsq9zdGDzAx4ZGnS28unBPpOEFSfqi3e9u4vtomVfGxeseZvJurhhMLBVzs
	4AGg==
X-Received: by 2002:a05:620a:4443:b0:93e:c12c:f121 with SMTP id af79cd13be357-949bab3e8eamr6397888685a.77.1796074769498;
        Mon, 30 Nov 2026 13:39:29 -0800 (PST)
X-Received: by 2002:a05:620a:4443:b0:93e:c12c:f121 with SMTP id af79cd13be357-949bab3e8eamr6397883485a.77.1796074768973;
        Mon, 30 Nov 2026 13:39:28 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm65436818f8f.30.2026.11.30.13.39.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:39:27 -0800 (PST)
Message-ID: <61429a6e-0bf3-4b1a-bb73-f02d345ffb4d@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 21:39:26 +0000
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
Subject: Re: [PATCH] ASoC: SDCA: push port+cluster caps into DAI driver
 properties
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-kernel@vger.kernel.org
References: <20261130121702.321036-1-srinivas.kandagatla@oss.qualcomm.com>
 <aw2Uew7C7hJe/ULL@opensource.cirrus.com>
 <aw2W/2/bGC60CdFG@opensource.cirrus.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <aw2W/2/bGC60CdFG@opensource.cirrus.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0ded12 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=O_li1I8OhTR62LOTP_IA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: LBXEaLZAkWOVqYwOzZvY15muo_iMb2NK
X-Proofpoint-GUID: LBXEaLZAkWOVqYwOzZvY15muo_iMb2NK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NyBTYWx0ZWRfX92UGDoYLouyn
 NBaHgohZ4wtRLQk3k9vTNr9jQuJ77cA+xy872CSZsSo7PM4P0MKuWmdmtuHSeAEjnGc2u+icycM
 yny8ytGogSbSkpY7Cy6gddwJZu7dY98=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NyBTYWx0ZWRfX5t2sl6j8VLd2
 fC1lp4KbYGuDHrMQBdsmirDHxI68DYaL/Rm+U8BmEfcZjWqOrXXaiYBksmBLRnZe6hhAzJdY9AC
 I63TvgNM93iExducJ+gWtJ5ukqn2Z9U2TfVDj4SuGmK7Ii+zpS/d6wnzg5dc+9RDlohxqEAzY4F
 6Nu0BDu1hBzsy7yQYbqVx3OqUD9MJ5g4eZt6BIBBozp4tCOul47rKggzeEWvuSh4TMfPjU1WyxU
 qdMeNTFxYMoTAaAYT+WfXOf8gTCXx7W+nW5e61bFoLRikGsffsRnqbDu7Nymqqm0dKDN8BE/N5I
 DTbNgug/mDTj3gy3og8A4uZpDD85pW9/xM5ueOnyWLWk+BCUvHNTwoyJnpuXQx9PMjX9vIZru9R
 aQea2zPSPazuXCewrguxM+ie1usNWB6NfrnE9jTTx/BbgDzq+sgppl03zvdsmrv0fztTg+1FqVO
 o4xBRTB68M/acB+DqAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300087

On 11/30/26 3:32 PM, Charles Keepax wrote:
> On Mon, Nov 30, 2026 at 03:21:31PM +0000, Charles Keepax wrote:
>> On Mon, Nov 30, 2026 at 12:17:02PM +0000, Srinivas Kandagatla wrote:
>>> @@ -441,6 +428,11 @@ static int class_function_probe(struct auxiliary_device *auxdev,
>>>  	if (ret)
>>>  		goto err_pm;
>>>  
>>> +	ret = sdca_asoc_narrow_dai_caps(dev, core->sdw, drv->regmap,
>>> +					drv->function, dais, num_dais);
>>> +	if (ret)
>>> +		goto err_pm;
>>> +
>>
>> Hmm... I think there is a bit of a problem here, I might have
>> missed in my initial look. We can't really assume that the
>> port assigned is fixed and available at probe.
> 
> I am kinda wondering if just going with your initial approach but
> with the addition of a FIXME is maybe the way to go here. I think
Sure, i will send v2 with a FIXME.
> there are quite big problems to solve here and from our side we
> only really needed the port constraints for the bit depths, so
> losing the channel stuff isn't a deal breaker.
thanks,
Srini
> 
> Thanks,
> Charles

