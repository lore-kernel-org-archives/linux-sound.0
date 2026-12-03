Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304907;
	b=yQ8HU23H7bg75Pap7H8AEfU/o8FeVsRW+5WJOkHxdrEnHK3URT19pywwlAwAuoXnuAee
	 hRvqhLwU6GsSJBxLZBJeYNLKXsYf9lybTnoPKCf8eLZXsJUuV6hU/vE3VnYMbCakYhfwT
	 erJZujIBoojM0Y+jYw8PQRKbScRu/C7B1R7ClXv6gHRcNMWVfCzTIN5E7PVrKKY/nVuSH
	 eUeHuf35vQkj5/LNX8v/dK8O3OhJ3H7qNrDXOt54ZhYs5jYtahuJF3RJGlR/k6F6usIfc
	 WmY/WLHaAi5zguplGq3D+2KA0XvynY5Smybkgp+t80OcI+BMHY+bR2PH2xmzPzDUXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
	b=YhPL3z+rC4fb4Yy2pfr/S/u2AV4zB9KcFZc3S4fMiptuCNN8ElWY4NQYzQrrj1AtnhUn
	 DIENPx3CxyaAOynfAe1/mF57Vn3kz5GyN8d1GVoZIvqa/WpGY8G9rqk25k6EhVrXWmMiN
	 puVP3xO5obvuiGUX2dYxtughW2k1y5Y1kGCo8Wfvgs/5RJO0c2VtjYBZ+VzGr/DfnQ/cm
	 iSWAGWh/eGbmHEHnaPc6u7ulQCPAc0vk5yeNpWM0wHFTw+msKVpYN1ZIQ6xmjQ5MVrGfp
	 uFp//GTOKSxGGjwm2SV5ot+psSda19fKltRbrjKQGk2ryhvNNJf3c88h/6er9WJroSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Id6A8caA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25211606A33E
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 13:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25211606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Id6A8caA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGSVg757116
	for <linux-sound@vger.kernel.org>; Thu, 3 Dec 2026 13:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=; b=QPBnA98fgryErJSt
	+5aeBVYSuZCrfCjp+fCX+L/Ts5KoTfYrVhCvH5sbQTNE2uUkt2v170u+q9holzDT
	Lu+HaWfXJUHJmOouqsjeDxJie/H/2u2bmtcb9PkBIBjWHb6mwc3M8wVXH3VyDzga
	nHPSaQL0pTzImfsyJbjYVq6wa0TZIlAzNMV2OlMXBvWzxCcBT1p/Vau5iffhYi8H
	9rgQD86+cItY2gcZQkUuzDZ3SKOxHw4TtucF1TZBPQsRVe4gmQ8OBqU6XCyATIl1
	uRFb9HpCvRI3F9s7ROEVIqTQQxpAcs0EHFbVazvQqHsyk5uwqkJsnDkGkGimlPjG
	g+oEqA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhvfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 13:35:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495af07676so2118104285a.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 05:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304903; x=1796909703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=Id6A8caAeq4fZzGdWgVzdyGn42i/8KeYk3yMD1qdtwr2KQLXdPXG90zmEq8NLZpsP+
         mNMNP1WPLeoso0XNIklnBIDOV1OU8X/uWSWxCKjjPhHXzC4LHqGst4vbOBRkEMtXppXb
         58dtACL6RGf4V/NbVBAZ1m7/ad+RUdJNTnwWPTqDYar+uYL41uVDAajoYgedzECE67gg
         uvV7JO03b6YTgvRsBOKFzeD1ANzsnoO5P6PfJ2Z3DU3HiC0qVvrCPUf0or3UBIrSG+mJ
         hmIQ4FWFGauLyIXsgTXOW0vczpigGBlDUBX+C707rGob+mLHGUSALeUEkwUcXRe4PT4f
         doHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304903; x=1796909703;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=ufu7N6TFvv18kT2iZ4Kqkmv77OGyUYJIpNi6Aio57xENnMxaPOeZCWDzANJspIBFRA
         cga7QKd1Da5rmwzVyTTEEldOBN2eNR1GZYJD5+rlesE3EY18zGyPjfk3pS7vlRDfYaPP
         g021OfLyZTxotOhNPqdrOR8HMM8GBikhoEJUQn4t1/SSDdH9JAP8Mrc6woAOT0Mn4Umv
         CnsKXFbcNqaB2Gl9bOZ1Yknq7FATYIi8LiX2R//Za8B5QQOiiU27D5mm+Xbv0cuM1mTS
         pVaZxrG96geajJ5AVtxGXnfY8MLIz2TdjXcsdMoAbGzYGN8auU3ugBebzRQ3TSyQnNC0
         3g7A==
X-Forwarded-Encrypted: i=1; AL+hErGiI5sX4Ce2whXi2p52VK+6gqt8/eTHL1rxEbDe6kDhBgw6ReMtfNRGtXkei3quJd4skr5/fqDeSS2fng==@vger.kernel.org
X-Gm-Message-State: APuU4Z/P2NucRyqygEgPIw6Tl7t37qUcSmxcKm101g5DsHu8pVPVBIBi
	WjMr6T0GUssFgZ8cc6a5Yb2QSXVc5ds/H61ceGIzuaINjFUmd4P2ILwjUW88YxJhtnMPXWd/AHS
	WUUjL4kCfG6mmN4FScpaQfR+xcMB7EpQtcbA3iRmG/N/dxwviDAwXY/+WN2plNcjE2g==
X-Gm-Gg: AZFdTZdIqXJG0UPY0Ly/4W3LZ/4R/b5UnRNMPqKUfTMS5DzHStYw8/Bb81oCotdIS9I
	mb0xhfYsW8wlYd+q585LHgWDaGdQGMjYUceWTUBXyNzSKCRhGRguSmYDHDDPC9cuSVV/dYUjQED
	Vr9WZrji+esCzvzsTngcTmdQ6T0mSOyLj6jiqmfLSeR1Z+SePd1QFT58AdNb6CwY3hiGjpe5JOW
	GQWuEkv5/GpvcXehtTg9OkXqSsqkUsxLim8wF1X9v8mCEM6/I0RNnF72ReZwJWFkyiyH+voWqDG
	5Q4h+eZ0ndFS2F1vg4MxuIyG13nHKqANvlX+RvgjgeaMieyTK52Qq0rT0ld+ptURPwVHDEp5tRb
	0DRfa2nTPsHdGuBhhv4sQnZA1USO/YL30FNSURt39NYh5Eiq8XXiur/cLiakE/C7Ixu3fIqjiHN
	fc
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id af79cd13be357-949ba9a05c6mr8077629385a.36.1796304903456;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id af79cd13be357-949ba9a05c6mr8077625185a.36.1796304903024;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f3e6sm76189465e9.7.2026.12.03.05.35.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:35:02 -0800 (PST)
Message-ID: <67b8c4bb-82f4-4085-ad47-08e40212cf0c@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:35:01 +0000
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
Subject: Re: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
 protection VI feedback
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
 <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX48K0RB3J9Bq1
 QfBVQ7C1Y2OpYaqCwnMijCufqbt3VAZKHu4gciq34yBvw8HC9yYHKHdz+T0jg3lLuk94xHm0Dh8
 CjjzWdhbnMULtqJby3VwyLTCe79s54BQsfvKMMK3Iw0P2k3zvGaRB5gKvS5fFWgxBibAqGDuP2u
 AUHs5aniggstOKkwhYk5Rylswv1AdzD8ifcoQMfcrnRZRaltXmKS/ghq/TvjWqlz2iM1zdmnkB1
 2I7iQMTJdYvrFQf4pPjviR2GyklitTJnSsatPxnCM+Q57Mr2jXLpSBGONNRamd51dNI7jYRooNz
 bSEC2xJ7JIV+FqoklkOzimN6AFRh692l+hH5uEsPWvGveiDkKwFNUu8JTRQnUXhfKTxYNA6ZQ8Y
 TPSMheNxAM3B43ZkeqkK65HkezYMfYpoEk5PeMUefcZPM4BotWjZscUzIVcchHKP+LFaGSpbUvJ
 JhHhk1/QJNC72vXFgwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX2Wda9Pd79c2i
 OfZoEdYaqEErTsDxz8IW55IV+nbUB57NyGml/HF+ejzUvB7/MzL2gSgzY7bDeC284V+PuQEwvxN
 p40e5ye1Gs2hgvbXILTcY8d83RPUo48=
X-Proofpoint-GUID: dO4rL4AaXGuw4qTAaPC77SK1S6y7A_bE
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b117008 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=qbwID_QRwwrUub8pYvkA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: dO4rL4AaXGuw4qTAaPC77SK1S6y7A_bE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 12/2/26 9:31 AM, Konrad Dybcio wrote:
> On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
>> Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAI to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The VI sense master ports (10 and 11) are picked up from the VISENSE
>> slot of the per-speaker qcom,port-mapping, which differs from the
>> mahua-t14s Gen 7 layout (12/13).
>>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
>>  .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
>>  1 file changed, 15 insertions(+), 3 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> index 93c7e3a02041..c5fb20ef9f1c 100644
>> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> @@ -477,8 +477,20 @@ cpu {
>>  				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>>  			};
>>  
>> +			/*
>> +			 * WSA SPKR playback-side codec DAIs plus the WSA
>> +			 * speaker-protection VI capture-side DAIs. One MM1
>> +			 * playback open brings up both chains via the
>> +			 * machine driver's multi_direction_codecs flag;
>> +			 * the SP<->SP_VI control link in the tplg handles
>> +			 * the DSP-side pairing.
>> +			 */
> 
> Other DTs didn't get this comment, so I think we could shed
> it from here as well

Will do that.

--srini
> 
> Konrad

