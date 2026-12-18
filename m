Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585004;
	b=ED1qjGz4963FAU00Zb2r5r+SWEe9a5r5BoWLuOtuZFzC6hySIXtxKLQLs8vPT3F9dR7Y
	 LNVC8uUyDvJ0T9lDn8OLsq7XYNp1+Qo+SLG9WhYwbXvjiMTjxkPAyH5Gor7LqweDCdtot
	 1ZrwfvFnBWbOyynkMR65/VVRYTrxGxifygfTzrp9DN9dkw65bpVye7+1bXUnIH8qVWWGb
	 FUXogQ+fvtX/w5O7S35Y2mz4lKqAYXLMVIzWLMKg3TTUOYoabMU71mcKiGMtMfByerAY4
	 EHx+8XGwFec8USeLIhrLrlXe9OQ5R5ooiu7ehb8A7q7VbgIOdOf2nW8giescTD4eujw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
	b=jkOxJTjLK/Axp92q9gi2DdWnRpdkcf8qGhwv5HM9x+SpcV3B0PuD4xzSbSGkzeJNjnvn
	 4aTipxc7pOiyIUIwJ7oOKc0dkaZ7rlpdNshtJBpHLr+FzvnsvIsS7cIpsTlVoc8ecnKgo
	 +iKWs0yNAN5AL7yGwWgMa9xTpGLAcilqP52TnglNzSbfFeBrVRaRlfS0mapUjr2Tzzkkq
	 TDitT4K+hSScOgJ5+0GhZSs4yNvTMtTEQOPljIuOYyZe4FNTxjSjpK5dK4Ec6c5NWA1Hi
	 jBOFoUw70NdoImzxLVhKpDs1KstXeA9YibS2EyeYyb5uiOnldfDjITFsaBH2bRUwMSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QV1tOT0S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gd7mRo/R";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69C2606A32F
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 09:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QV1tOT0S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd7mRo/R
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pwuq1470327
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 09:10:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=; b=QV1tOT0SFz/Mhdoi
	jc5ZTgqhjdXmTzIp3aMEJOF8PcUc/Ew5fbm+fCk6AIqP9xTnAJe1NpGpcWOXSzKw
	yYwmiKMICbLmGOsbl4Cx1t0yKoG4G77QZAk/baGz0jhSPkkep3bP6WAmkvNCUZOY
	sXEkG0D7m0Yjl3XHzHyqgRjJj5qxOamvp9wT6OErTOnQJtIiGLgTlNQg70NTQBOB
	5NHuSQmDG2OGXr4Isd2OKC+Kc4B8155AoNgQ/OAaluyD1J9pSCN0bRG9yhWJZXVa
	GgBzODFX7B8MzU9cQTCNqQpNZ/M0q4cmYDA28rU0L71dEs6RR3PLkkj6NVuq5P7S
	mINdbw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59grb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 09:10:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so371849485a.3
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 01:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585002; x=1798189802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
        b=gd7mRo/RLiq999E0k+MM627Kt8rBlbgbEwfjGkOYsKTFnJntPhv6jnw01E+tG7ovpZ
         V80Qn4i9njCuP2b4ScMNgxSMQFlWbf/NErerXr6n8lONLCiMkEQIJkVDwz6yTBQke+tz
         FNV2s6pIYuBchslq4HIu55iJ6Du2pepLN02c952dRs2PnkcpwPxKkkJI2TY0RWig/nLW
         d6vVhcEewsnMg2+kIHy2rFIWbFq7yhkjfAwbFEDN9MwJbMIQEU3gj6212/Yy72A79vlm
         hh81q7tYZrY+IBd9aA4r48C5JtynN7tWB1vabIdJU36ZCPqNsoumYtGXWdhyDkAqzo13
         +cGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585002; x=1798189802;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
        b=rLVJ75fRiPvUonC9gF/TeZ7oVHYodpeucNT697BaS9pbfaF0yt1zWMw/zy0REgoztJ
         Y4szfCQoLCB+S/DepAMsqBC8THwLD0DvBkGPreyiF/Z76c8DI1YCHkV2FWy7FEcGkr0/
         dSceryepjimUHy6l+5p6YTrmS2b7cl4YwaLqHL7qbIqBoW5HfYGTF03EztAr9ZZP2Nic
         cRieNiAg7Q1XOOphn6/qQ5rZq9ejG8HIyAQPNYwki6dmwYgoNcXO3XD0wcz53F/DCnG9
         TbhITLPoc5iIU6E3uFs9I1cLjZ13NRbzN3Qw9/ecLL0b74tCmdPi58OablaQ5gJEHa30
         V5Ew==
X-Forwarded-Encrypted: i=1; AL+hErFL7fLruZazv/o0YDOcBkIZQ6KwCelnFb4YoAV3aNIn7wVkSKj6A6o8DlA9wNQc8XNd1POMNBa9MnsJ4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEOl1py3FG+170ImDwOlaYz26HrTr7lz704npSLiwl8vSpq159n
	JvCdDrOovmg2KQtLLNIKGBiqozv/5lI/2c+w33VDQYHo5xeYK4YHbs7OaBHyBlBil3ECz+tVTaK
	pLxh2v6AY2dIBJOiDoNJ02tUMvNJ6eLQA3g6ZEmMN6My2+CxzhiJQu7XvjYBSxW53aQ==
X-Gm-Gg: AZFdTZe3H6pfkSPhiazWKC1bFZUz9cQmjS6y3SiL4/8t7jDEUqgU7lPXA7V2GFI6BQi
	GCTXd6xI0IuvD3iM3NZDcJQKFLnrE4GqRkgGFW76pxvZZZQcXpX5vlbXlLupN1v5BPTa2a0MlTe
	hEndkcB2FHimqCn7Ezgd4LoLHTGT7JXcBpBGe/GI28AnErgwEc4xtbwnAA+w5p7DqQF4vW3Xvc4
	uZz/YuqLiNiNZVE7lLclejuIkUpS/tt83lwBB7WWG7oi43wjcAhfrpA7GwcUnsqu5OSBoxZMl/z
	jI7wWXyVEz5KyuP6VVXOuaTwESKna3M2cQ6wZSuI/vvDqMBMszlSiCip0ZEe7iDPT/6Gi4xt/bF
	/Oesxg4sC8wkMjWAfD17URaA6I5YRl3v8+6DgysKK0ANElCpkYWnyChYLMfgat7gNAF2Q/omgg9
	iDSIrj/3dde+MO
X-Received: by 2002:a05:620a:a813:b0:94b:5b51:c346 with SMTP id af79cd13be357-94f11c0d109mr708865785a.24.1797585001889;
        Fri, 18 Dec 2026 01:10:01 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94b:5b51:c346 with SMTP id af79cd13be357-94f11c0d109mr708862385a.24.1797585001445;
        Fri, 18 Dec 2026 01:10:01 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18561321f8f.8.2026.12.18.01.09.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:10:00 -0800 (PST)
Message-ID: <98cfc3f6-fb4e-41ad-8191-2ad3a81ab9c4@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:09:59 +0000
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
Subject: Re: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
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
 <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
 <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX03zMXl5iSMXK
 As3xVm1cwfhoshScTuNgVbwDXpwwVusY5OXLfcAwKCrVDcaIqLb9EhP1HtIDB591/g7pEDAnXGR
 k3gvoBWleztk5vNYNObzf5UiVdxnKlTJMIlsN3TmIzA6i56FlZhSni1mMzAZeNa8z781+4KJWn8
 MvsLlwDKdJd6Y2eubULrYHIniogSsvk7904CfnsfZPh5XTAl4OsTqI6MWklIwlUJSr/DXsLnEB9
 ovLf3i7cPLN7wjdMvB9dEHpsYkk23ULVZoEKzaLJMDQnGSR0OOanXLZdgIPesqVpQerqHjzfyKW
 5vT/kGvDNN+fkX6rGPtrkGioYdUdtSeO8Yc3I4Ey/opU4hvFP1VWbzCnl31CayQDQ9j2O+z1tYO
 ewlH2ns4pHHB6e2hpBfuk8MJLB3qRbzSe2AbWM7pj1Kb/uI1iohCNCld4tT0CRAQn96g4BdPo6E
 Y7HY1gJnXNw5p3wBwhQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX6yhvRnczeC+3
 IWyUEdoMHziLOXOaDOPhUCjAA+povsogjiY1Ypkx/VYVuwzE4Ytfc3jPqqyb7RQmAWRMEErJr/u
 VuhMgaZcgxX/vQciPoFnvBTV8NinVkI=
X-Proofpoint-ORIG-GUID: aZUB_KmkHXyzUi2uONVHV7_IxnAxkt7M
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24f86a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=1_QmtBK7PyBu8Y27UPoA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: aZUB_KmkHXyzUi2uONVHV7_IxnAxkt7M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

On 12/16/26 10:11 AM, Konrad Dybcio wrote:
> On 12/16/26 9:03 AM, Srinivas Kandagatla wrote:
>> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>>
>> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The playback-side WSA SPKR codec DAIs sit next to the speaker-
>> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
>> buses on the same WSA Playback link. One MM1 playback open brings up
>> both chains via the machine driver's multi_direction_codecs flag; the
>> SP<->SP_VI control link in the topology handles the DSP-side pairing.
>>
>> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
> 
> Sashiko has 2 concerns for each DT patch
> 
> https://sashiko.dev/#/message/20261216080323.19893-24-srinivas.kandagatla%40oss.qualcomm.com
that is going to be fixed in soundwire driver changes, i have not posted
that patch yet on the list.
Will do that soon.

--srini
> 
> Konrad

