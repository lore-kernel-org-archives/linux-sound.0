Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820414;
	b=AcnstnYf8u1SlT8It4AnrnL/EltpNtuRBGolyJS91ElQx8LJZeRHJcHPbj7etEf+QMWm
	 KMB9gz13rJ/TVMSopyFhfDMlRIJ24kbI3OzYoT6eFNOzP6Ws13lsY6aEK0Tlp475K2OLH
	 ZV5eI28U0+i6Ta/3DzEdOi5JeL08DgOsuAi+Zj74Eb2mo4L0bhyvx6f5LZO7nyg/qUi/Y
	 p00/7WPK3HGJY34MWedqotohTd+SCkv08bDeZkG552CWJo5o06eQVl0ZHVp7CD9EZaH1z
	 +fCX9dE3EOK9ChJRk2Io5dtTECsE0sN+TJA5yBHHjfn+TwRRixJa9sPvf2XYnkwb6yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xYsTbr+ZaDnVwss9p3jJFVIRhPS9cV63ZAq7iKISKPE=;
	b=wVBf/857+wwK9sZ7+4gFcYhaQGwOBl+7DibLHRVMKjeIwsSq+qlCtIt36NWLjnp7aw6f
	 cUzYMQsDiz8zMSH7ZKAV28fCpdjRVvvxywfMbfwa8prLyoPgnyD9LgTy+muMyh5IlUHx/
	 YHqwFVp5t8wjizMrDYK1y85VNn4sHxTemXpO6nfjmJMSeTS6e6rFAAaRoZuRBHANCyChJ
	 eD1ReMw2Oi/F16ATKRjanA+BU+CEY4ZtRGT7w2qHfphtoY9clG2PeNSuqMk8MZI+mnPSA
	 wzPayVSVYLkp3L6jDb/S9ilUn0ORh3R/8PsdwhN49MmwtG2n/1iWh7Nr2AF2iqcPIwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nt5aLous;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iwPMJvSA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE04A606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 12:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE04A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nt5aLous;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iwPMJvSA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRPI2324725
	for <linux-sound@vger.kernel.org>; Wed, 9 Dec 2026 12:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xYsTbr+ZaDnVwss9p3jJFVIRhPS9cV63ZAq7iKISKPE=; b=Nt5aLousNJIqA1TW
	5elUCzBi/+HLyGvJqAvAbnTMi6KFNbpebBZdzp2GomoqMALYJ5J8ZLrpCU/1w1LT
	qpcHT1mOu5HsNsgS4AqVUaiAGo90P0yvjLD9VsZ9zho4rHrS5RLpDU3JlagAJI2Y
	RM92Qg9eanz21wNOkiy4HIN/HQRAjvQuoPeL232cv2exXRehDqn1saqsIbNDVmpG
	6nJ0sXVkFuAUQ239XJGQCEJxV5DGUrPCWE+VloU64R6h1DcZGgjHABr9QfRfwhdJ
	sp8cvWaOZnsn+PU5ruozvq37CIaeoX4DM+bXxHkgv2oyUt1ZLAxXxoPMumYxnUak
	PTTFgQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhap5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 12:46:53 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc081f3066so16637137.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 04:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820412; x=1797425212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xYsTbr+ZaDnVwss9p3jJFVIRhPS9cV63ZAq7iKISKPE=;
        b=iwPMJvSA+WGqo33JC1YDJD5qyl7gi3a7+dvPwpSSsmXCw2Aj0r+zmC/FpoQpGZpdQf
         Ef6LmMRrOadRcEXjyXK7UTd+dTl1FaYbGu2jwBDfGwmPCsT4MUcGzVAXMs9FfQtLN4uu
         qZfO36ugHzC7eZYjUxL3opWPB5YG6jW+/c1dIRS3roLl4pGAoeAIsVGH9U/Dl+errsTO
         +KLPvNXtGRUgIk5s17DtMtmWCtc+UikWNJszys6kV+mrEoouwqRGnRQj6rV5hNQSb+5a
         1OtXdLtcmXoMH+dpCoypKP8XPXTltyhJrKfAkNWUao8w+AIAUCKBNUIvQBeo23o788f0
         ZdZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820412; x=1797425212;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xYsTbr+ZaDnVwss9p3jJFVIRhPS9cV63ZAq7iKISKPE=;
        b=fQaTJE0OleBRydr5ZbV+OhiRo/Iut04VeSavxiD+k8cDZzC1dDzMhFqbB4OlwWBWjU
         BHUsZxs+srmjiU3xMcOvBXqujd5H7Ta+AGeq+vsKLMJn2+QYkUZa2MUU5Dnyi3Ujud/y
         Wfyt5nBkqaMjOYCmNqWXCbGbr3k/+Ta/Ua91aSLglx+QjGW46g4OVh95/v7mDbuVd0QZ
         7m1lHD75CbidsujHTmClO3rOczZChhOOBujWs6GRgXw212Ggcx2cKsVOuIEd7l1vUEab
         J2H53MqIS4jfaTFEUVxwiSSfsADXgD9+omtM5o2LyKTsg1bxrIvyx8zQWqVV/9PZbwTJ
         aiTg==
X-Gm-Message-State: AB4q+uFoPwhXTNFvJGZj5rbXhpmMdHbKnFBW3+gEQR9TXgwFmeJWBKHn
	U+QNtGGpF0X/+KlbywtMabmCSASaQRvOGH8RQRkbEH/yDql8JcE8VYgK3kyyWKht0SY+ps5boSn
	l5T9dO68S+kLIYoZZ8PZZCnHcIsn4xqOP0bOIaR9KK6BclsBqpTmS2BTaqoQTmJPWaA==
X-Gm-Gg: AZFdTZf/1EVEbZj+jCMt0FJ6QPXm5ptQU71zgukcxM5fJYgzen4XhVnJukBR9LyDZ8f
	wfiZOQrIHGEqDEAPJYXAHabyJsq5/6fWq39XoC9dJlltVTh7DZpzmAS3TVv5P6spZuT5RwyrWKz
	gx/3l6bQwM94JaCjNPCzM4xSy9sz1QXskFfBxReLdKtdbjYxrgb5rtmPGiLp40uan2z0zK+2cUd
	Z7lCQjuAcu4JZFaCSHpMxpD1LhLJz9piGcluWY77g0GCzO9RLMB80MDeZei/GqB4bg9UWdfBfUo
	CgSb/VuGlnJKwyZpBHb8LQG4s/BfQUZXlAGBYWcDFwrC5YNbmdlvzki8Na4O3Fu8SduhrP9KsAX
	f03/TiRqyIpn8aidDpf9uMBMNM9WOPlXB0Am4y7jRFXBONCK4BYe200qAA2l15uv/4vz/Mg==
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr781143137.3.1796820411769;
        Wed, 09 Dec 2026 04:46:51 -0800 (PST)
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr781115137.3.1796820411305;
        Wed, 09 Dec 2026 04:46:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662ec2esm701012a12.8.2026.12.09.04.46.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:46:50 -0800 (PST)
Message-ID: <5bf9022d-5438-4c00-838f-59990f98024b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 13:46:48 +0100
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
Subject: Re: [PATCH v3] ASoC: qcom: apq8016_sbc: fix mi2s_clk_count leak on
 startup failure
To: devopenm@proton.me, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Stephan Gerhold <stephan@gerhold.net>
References: <20261209-apq8016-sbc-clk-count-fix-v3-1-5bd10ef1b827@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-apq8016-sbc-clk-count-fix-v3-1-5bd10ef1b827@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: KRWNU-B8nozYXgICSWlOR1uzrIcY1GOP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfXzgIBtq20c9ao
 6u0IYkUzHv9E1iMHH5W/HojX1K01ghJeq3g4ExVjA1NTUKgohpVedwubXgailRBaRmns56iNHlT
 id4gEUCv45cWvNx0dgi6z1Ccp1c9oGdEgbce4ObbSMwb4GiK2E/IlGXtJl1qlIIHpCHl+8bovyH
 2Z7YVb3Y3iH7ZLNKicd0T2d/l3UxTmQbSqHp3ST5xKfCRsCLyOWDU2+hM0r26JHwq1TJZCyOFFS
 7QgqzDMbE8X6CLm+eFngNrFp0sXDz+naLFWTs3j1WAUpSp17a6/EEZtfaQ1fPAduhxrES5jXJBR
 IHxr78NBWqWa4YckaClRjqrftkPv4wldYJWv2elN2BqZwHcr9Z6KuYETirJeyk8YZM36CNcE3yp
 eRYqtfU+nSV6uE3P3UmYPnloLaFySRkQFqf+56+Q7TTXkQ9BY6e4pcHbJ0HzcnGBP+f3BjMRV6U
 iELVN7vT5Kh/s4FOKfA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b194dbd cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Pakalu5Lq3yXWgWnsyoA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: KRWNU-B8nozYXgICSWlOR1uzrIcY1GOP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfXz29Gq+UGK/QP
 dX/p1BusJFIKo9no0KDsMHdq6sq9J0pf9Vhuy/ssK8HUuR105lS5bvRHUCfrayLgxzfrAWO5wkZ
 8QKwx5Sp2ZyGN9ER00WXMlJPpwBy6SM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090047

On 12/9/26 1:04 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> msm8916_qdsp6_startup() incremented mi2s_clk_count[mi2s] before
> calling snd_soc_dai_set_sysclk() to enable LPAIF_BIT_CLK. However,
> ASoC does not call ops->shutdown() when ops->startup() returns an
> error: snd_soc_link_startup() only marks the substream as started on
> success, and the rollback path in snd_soc_link_shutdown() returns
> early when that mark is absent.
> 
> As a result, a failed first enable leaves mi2s_clk_count[mi2s] leaked
> at 1. Subsequent startup() calls then increment it to 2, hit the
> "> 1" early return, and incorrectly skip enabling LPAIF_BIT_CLK.
> 
> When mi2s_clk_count[mi2s] is non-zero, increment it and return early.
> Otherwise, call snd_soc_dai_set_sysclk() and increment the counter only
> after it succeeds, so a failed enable does not leak the count and a
> later startup() can retry enabling the clock.
> 
> Fixes: a78a42fb48b8 ("ASoC: qcom: apq8016_sbc: Allow routing audio through QDSP6")
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
