Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036979;
	b=RfVHaKXqCq4zhc4P7ZXYWJ4Rn0Gw2upONRtc7w3p3E7TiH9daXZSt/Xs4l8jEbWLQacL
	 FkBAlnVefRWkk7DVM400b8VbfhO05QTI6FW4MhtLnYruDUgwpl90XJVByV10JM8Z+O7of
	 yH67E8IJb+aelgUthi6eso5iJe5FHEpOMwrUden8Mf1k8B7SYieLTCI9PY5Xlm7JNoUls
	 Zosrp/EweiJ2TJOXJ6TRirX70C2tfxtGAF4v2R0hHXkq1ysMzbn5cTdat7I5Mv683yARQ
	 rygl0biJKUXjSAHS0pUZjoznBwy5+84UsQGOezi+G9AA+ummhRoNI0CIPhIkaNtXGLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036979;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
	b=KoLMSrfD6MD2VpAtcdjIGsoLtJC8dsbEy0kAU2dWprnDf+09vdP69exXMVXA3cRWm4dH
	 q3lO787Au3+Uy9wx9weE1iYEzMpyqbiWESuNyNtUTYcuxIWsb1Cv/maEMdNrBsK6JJ85d
	 fx60Cc7daOf8LyOdWbgAKkwYLC+S8enuokhjAOmWknV1jep36wXfVk/iqZZah0H3pUC2s
	 NNQsEp59i0iLbFgDhbYMbjpZ8wrcVy3cEfOKxVFSHzaBYgsBDdeXEZuLjI3SOPi7uGR56
	 niBU2c7ahj+Jc+/YNI6mF1LEz2zi8ArGxQjJzKfn21hcIOYx8Dyer27HstUOBTDWudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzFpMcsB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfo7uMPc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B625A606A32A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 11:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B625A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzFpMcsB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfo7uMPc
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAbhnf1509542
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 11:09:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=; b=mzFpMcsBXDxtJtQI
	I7VlQ3JJlXRPqaZyyUdwvFpUVGoPIzzBOeno9MtChFTMRM7IFBN2v5j1F6Ym/uq/
	PBqBSPM5ldKb2cq3cLsYakBvxgecb2wfVIP8WCD86KrUTXQmnHwBm86QgZzoeSko
	WqCJiXD1LzFi8/lL7oZudh4yvizGJYYrQRU7oHWH86tFHL8daRU0b94zXw32aTaS
	V6Y4fBYNXUBO//dTwjP2LWbX0TZFsEkVyERITv5gGWhIkO6da4H9KnyFMSdFUR6g
	1qQNAPDlomJJCofSKlYx+wow5HwT38Tnh1KKbIb8ifbEdny7U2smOhIJIra1fVjb
	LNWXCQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dr896-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 11:09:37 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94970ad532bso918337585a.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 03:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036977; x=1796641777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
        b=hfo7uMPcs6gmokiXjneoiCv0Og9XzFRVb+WdFuPteln7rCZoEktKddAlpZOD3VlQkk
         JURrHQD0IdJ/Qh33CNMHxKHZCEZFt0OV2NsaHGdHiRetun+fv/dL9RDkL+YOdWR9Y6q1
         i6qGugG6/YrQQTpYeH+lhiDWKjHxqE54J5sagWGDtrepnenubbt+7wng4Dj6Ed44AtWI
         j+wbff76fuQqu5rr9iiAAZ+Kszukg+KZxhZujp03byuYjGbdagaYXlYKaug5y1ZPtuGA
         UtbcPUpngjxh83iz/5+2SMujWVZRvY5xDnxea7lZYiAgfsu/2lFs/9en84FG0XvEsOM9
         MN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036977; x=1796641777;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
        b=fEfg8N9b9p787vyYHbmdG656BALmkJc0AjiapxP4nYwGQLBuaHSgAWq0xp7ob9eoXJ
         K+HgkgSZVzYqTgi2kbMUtV8CWg0fL85ef/1owvYH9yDHeXfZS7RxxHCHxetNiBN+/zDH
         QPyQHhLrpLqFtONIUrD8EcUuWhirQPHlyBnPq3p10MccqxG7AVxtydJcw+gcKatvPpbd
         GrbDUAUApVWE5yRk0B4+6gGjnCguZIM1cYNLx1LW3d3hC87AFfd0BNUwqZ0WFwPlz/Yg
         d8sGMJ4Pwm0mEtKIjlMek18I0W4r4rL83vyfKhayTTbUs/cdOtZ1M1tnuZsVpv9kBVIS
         BWdQ==
X-Forwarded-Encrypted: i=1; AL+hErG8LftCZ3IVHSolr7GQEVmtkfAbEtiDHkFfVWkuxEiFcRKcdMJX3yJ0GmQw2Gqj26+RIOUBSy9ZH88+iw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+G422sE3tTajmDiM2ELBo3Rhp9ygrZWf/WDeWHzTnIgSxCH1bK
	TcxMiPBg9RD6s4Z/leiolf8ukrt/Eh0TLEaxHJVDmz/dBc5bZucVpRBYCNm8Z6WiCPlGrwcTlqC
	bLzXgBguNqbi27BcR0HtCGjqlsGGHwtslui4Mz0MWq4NdIl2SDZELxyeWZEgsJNIAIg==
X-Gm-Gg: AZFdTZfyFS3cQSWt0NK2XmKuEKxVHJp1MUr5xj3pJU3Kgv8wa0wPNfI7ckG+5PC8z/6
	o5sKYjcVEpsOiXftVSOp/Q8RbvdWXwbPQnFcKPmKbehiubPfdt7oigNnTg8nslj/Q2xkQhoAwRR
	tAuWG5GFTtEF6tzO/6JWlvEawDx63Oz5Hh3DfCb5mdvt6esNy9WbRc2O1gAaJva4APff/R1g9N/
	2UV2myaicHVzgEpIqU7vuzCSmcn/r5HGVtsgXerMP3BrR2pF8s0BRsVDwxe0OYbbPMbFwWgfF0x
	+T3MkY68o+jLgrvAmh/j6gtaeH75u1hBMVeGtc4xopaj8Ip7KEOJHsrklzENw+Nb0YIIIUxX6yv
	puOAJMcnt1adeNvk9w5nTknQGb5ZDM4+pwyZ9ePdDOl8jOErrE1fdW9TXNa1XcNC0Het6BvSVUY
	8Syg==
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id af79cd13be357-949bba7874bmr4219277685a.56.1796036976894;
        Mon, 30 Nov 2026 03:09:36 -0800 (PST)
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id af79cd13be357-949bba7874bmr4219272285a.56.1796036976382;
        Mon, 30 Nov 2026 03:09:36 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm166201666b.26.2026.11.30.03.09.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:09:35 -0800 (PST)
Message-ID: <0a64002a-bf12-408f-bfc3-366e0fd182db@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:09:34 +0000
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
Subject: Re: [PATCH v2 01/24] ASoC: soc-core: always allocate default ch_maps
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261023171433.820092-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261122161437.5994-2-srinivas.kandagatla@oss.qualcomm.com>
 <87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: HTyPsYtGcpGIc4kzfZyfK8JaWVJB0Zbi
X-Proofpoint-GUID: HTyPsYtGcpGIc4kzfZyfK8JaWVJB0Zbi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX8zyvwz2oUl2L
 3TNDmFfD/iLi4wJmZLqigwGex3nROgQcgOa5E1ePLJgXrF8gdhB7zvxKeQh2xB/4oBhXfcY/EAd
 XXQ3GQkBlnlMy6suFRhBO/Vuo5tSlNGSNAuzgkQCWBzYDtAbj221T8kBaYsZsLKrfgFJdjWBmhO
 bNTHRLyqFph4ZF1d0QSVpjxgYMvcBIlZHcH34CrQ/p8zH1Gp6R5wO1GscNDYv1x2HllsygtCNXJ
 QnNp6yPoPXxC2x+rR7EaAkVXeWtTAh0PoXB6lTH2nHAZEv6gnXjhxLSVZ+lm2fQg0RqHUFA7XcQ
 XNZOOMNgtPu7/NlU7QRv+PP+Z2AZ//Wb8VhAmYZg6GOQKS/ptkfvvk0ZaECyelzll399n+Bwwp+
 HIwErSMlyJVp9zt9/A/QG9x2hNYxsSByWJRHFENAwe8HlGDNTrLmsmBZx5ITOKXu85ueBqz4/gw
 qjSQQt5FCpoN/jonP1A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX4wdFoE2vEOsL
 gDkhZq6jxvHhgMkxYlMTk6BSHx5IcvcIyT2Luba5+MKNdjUDqZwW5LAg3SWYiX0jN4qYhofvT9I
 10hAH02UaXZgKabprn1JfFKp3pP7hd8=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d5971 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=HGE-Ny2RMiq9GG7ijjMA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044

On 11/30/26 4:31 AM, Kuninori Morimoto wrote:
> 
> Hi Srinivas
> 
>> The default ch_maps come from three file-scope static tables of twelve
>> entries each, and links wider than twelve DAIs are rejected up front.
>> The cap is arbitrary -- the tables encode "cpu = i" or "codec = i",
>> information soc-core can synthesize at bind time for any link width.
>>
>> Replace the static tables with a devm allocation on card->dev sized
>> to the link, and drop the MAX_DEFAULT_CH_MAP_SIZE check.
> 
> Hmm... do we need to alloc ch_maps for each links ?
> Except N:M connections, the pattern is same.
> We can share the same maps.
> 
Thanks Kuninori,

> Current size of MAX_DEFAULT_CH_MAP_SIZE (= 12 current) is no meaning,
We have two choices
1. to keep updating MAX_DEFAULT_CH_MAP_SIZE, in my case for 18 it will
increase .rodata by few bytes. I can get away with changing this for now.

2. looking at the users of this ch_maps from for_each_rtd_ch_maps, all
we need is an entry based on dai link num_cpus and num_codecs provided
by core if machine driver does not provide ch_maps. We can add small
helper to return these value for a given dai_link and avoid the table
and MAX_DEFAULT_CH_MAP_SIZE together. That is something that I can look
at if we prefer this option.


--srini

> just a temporary placement that I have thought enough size.
> If you need to have more size, please update it.
> 
> Thank you for your help !!
> 
> Best regards
> ---
> Kuninori Morimoto

