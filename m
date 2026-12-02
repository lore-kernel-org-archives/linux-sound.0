Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202337;
	b=VfpZ+I7s2OIBbtnfUpKU9jKDCoC7pZBTMlAOv0eBt1bQKV4fSr95PjeD9Lo+ptFZ4X/H
	 gtXibFprTtRFcuovZL0jCLXsiMo6JMnplj2Bc1hRg2Tyyi3Y4bHRlLu6ixfItaDZvhu6s
	 /aK6ukiVYvmiUjFxFj8G5ZnN7knMmlCayuyvohlMMDokzYAT/EhSwCgEWqZ2Lp2LuWlts
	 EKMFG7HMN1nTyquZMREEgQTGVhOwtZgsAsSlK4Cu+kjZ7uCqW7ZxZsEgodhBuPyus055V
	 7zKttXWBc16nrxp9JYRZLCWCEk70J3yp+sTMibFPQ9DBvL2NdLGm8cvOSglj/uyRZqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=frLM1lnFtp0S6jYFX4bdMpUokD2HDGoj1VtjbC9y3Cc=;
	b=Y5najqX30Qf9pGGG6P2JetQDqW7y/yF8finXL81pAiYXl0C3qbHaVzyiIUGkxfXoD09l
	 YFEDwiDuQqW9bOvc4psQDYYnowVn49TE/0xvays4p4+OyVMDnX4JKjDEi7JPIpqhUCBF9
	 BQsWORcZmiYqE5x7G61yyJGLd7PNjyvq6GTNzwCSomB/BnYYxX8/3b20guo7xtQ7dLJla
	 11c/J/RjppmMpL8kHlQKDkJBgZvCG1YnFVtkRjQSMJJuE/cE+uOFq5IPRkZLmZfcOvRP4
	 9+09JUeD5S2+KzSx0lraXP3OfnyPePhL6XkDZ3gNWGc2kVM2BK31UqlEddx9chNoiSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pe3B7ue9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlxkXrc8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBA0606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 09:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pe3B7ue9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlxkXrc8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8Gb3684733
	for <linux-sound@vger.kernel.org>; Wed, 2 Dec 2026 09:05:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	frLM1lnFtp0S6jYFX4bdMpUokD2HDGoj1VtjbC9y3Cc=; b=pe3B7ue9HoWAyHkK
	Zb8xAiPQ04kYUSbPDdIHRqB9h5CRsUAUlFI/P4Z30RARSI61uih16/YZ1x2kkfBb
	HO04a8FQ0CAjoOPzq+b59dZKXnSXFSjta6wnNmKmnMHiSa5+fLROx3raO75ZH7xK
	RKkcyo8cg4tdVsW62nx931pI6s9BQaCF6YHLAJ1sEm5SsAgTzlbkgEGD9f2svz+2
	B3+sMfIeRVqhLszLTcEMtfcbf8L7Q5Aj0fZmZSteKtQUPY4bpr65pjQv5uREGlGi
	kurFOCtSJkkVfD6QacUAiC3J3QMl4afQvdZRfZSX9Fz598UuWYbNs2N3K9SqU3dT
	iV6Lug==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1ar25-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 09:05:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so26880141cf.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 01:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202335; x=1796807135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=frLM1lnFtp0S6jYFX4bdMpUokD2HDGoj1VtjbC9y3Cc=;
        b=YlxkXrc83gdq5UVjzVi/slf/OfgoZxEV+E+JQcaXuL5sXXjhA0L2CcgcS2pc0qsc2Y
         XETnJtQ9qGtEYyD9D4W8D3ifJ9zMD3ILWbBdcjsbi5uEb/cXiTkJuSpwpcuctsZOk4e3
         zVTjpSaenoAzt8mk5l7XpldsyVdPmSL97zAgtwT0UpjWTN6a8NPLt/F1drzdfZ8b/lE1
         k2zIM7jnk8dRlsS+vp35eW3B5Ht2tnzDkkYksTbXPRkqf+XkkQDJnpMClEmSRtZ/NqcU
         BZRt5dWoi22NrRCx2p1YEwK4TyNC8JdcLq254Dg7/HSDUtB0sXqLnQpErKJYWMVxrbMD
         ykQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202335; x=1796807135;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=frLM1lnFtp0S6jYFX4bdMpUokD2HDGoj1VtjbC9y3Cc=;
        b=a434nWUbn+CGEmzoqk62oV4hpzeIIi+ML18zKqk1RQBFMwdzTXR3CF1ZRIbqqtMucn
         sKTwHthUK9Yj4VRZtyB20/3sfF53qzNc8/BFE7DmFfEYYAqBy+v3tiAAcQ0ESz/9lQ4t
         jkd8Hrpd88PaFSLFqhF8DVBZX4HpvD6OXtBWZM0EpbosauhIkBo8D6/lfWJxynhjtn7q
         p9v/79jJ+iFjBteTWT+AIureTZHKCTeLet1GiFUh2p08iJu3ZjG8TL8t4L5tr/qc8c+7
         42QBEBLLbVZY4vsN3qNqBSJmytsKK/SHt6Ejln9GlnysxHmtVM8spA0FnOOQS464n025
         WOkg==
X-Gm-Message-State: APuU4Z/gaEmNLPQaep6/QraZicwLGG9NzSd2rKoDiK3x8BT4NjRWTjI3
	fPL517RAHzgftI2A+mXGmir0kPpLcp128IR7q0C3YriOsPZFrEy1Oz776uwlbX2FalFJLh6WFw2
	OlVs4A9kglb5JCaZ0USaILzhwJ+yhgYljbZ1tuKyuoHw06WOcqrFe0pUbXuL4YgacZA==
X-Gm-Gg: AZFdTZezowcSmXmm+rNW97nzJrOhWP2HAZmzSZjUjXXZdhAtIvfaz4ORrnSCZoMdr+Y
	4Sngu1L/FAfqvsct3dXSXL7E+iSiS8TE8RKGwGbU/Iz4Q6yercR+17RWOH0MOUXLLw0yRf+f+Y7
	+Y7tyOgd6nsX1gs8dmpuZGwY7jkuhuQVeHse7FaFCMUBMSvOoA12fdp2oNHi36bE8qGhYZUAj9U
	VsGqroILmAx2uP+zWEkdibGgdoEe7eHQWV5WhoF87Zhi4fxan62rIa6HpsPxX+Qt8jDp6ouCwNL
	Z0yqg8vQJuRcaxuztUSMw/BbvomGs84i27j0/ecaA7jz2MG5zcNH0NlT+Dw03MItwSHsjaP2mkC
	VxF6dqI9rz6H+GIRxGBnTi/+JHNlR1CG0iq8zqL8+i9dMwGorVOBFmT4ydT+QiIwvbUxLCA==
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr748804641cf.2.1796202334718;
        Wed, 02 Dec 2026 01:05:34 -0800 (PST)
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr748804001cf.2.1796202333988;
        Wed, 02 Dec 2026 01:05:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe01a0sm1332200466b.68.2026.12.02.01.05.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:05:33 -0800 (PST)
Message-ID: <3cc43dcf-eeab-4daf-b15b-55f0f9ec3022@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:05:30 +0100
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
Subject: Re: [PATCH 6/6] ASoC: codecs: wsa881x: Disable runtime PM on unbind
To: arina.kharlamova@mbzuai.ac.ae, David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Zhang Yi <zhangyi@everest-semi.com>,
        Oder Chiou <oder_chiou@realtek.com>,
        ChiYuan Huang <cy_huang@richtek.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-arm-msm@vger.kernel.org
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
 <20261201-s2p-asoc-rpm-v1-6-477189293ad4@mbzuai.ac.ae>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-s2p-asoc-rpm-v1-6-477189293ad4@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5XH8_di-dle7NaC3YRY9jm9ZhHHQXZDg
X-Proofpoint-ORIG-GUID: 5XH8_di-dle7NaC3YRY9jm9ZhHHQXZDg
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fdf5f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=E2AErkAvhsGc34OyyFcA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX4jvdtR0iEVlv
 jitwyQW+3V730h9CIE7N6wLdw8hRCnvBHl/YQ1gK9tqYl+s1RwoCP0xS5FPYDW8HtmRHQe5Zb28
 CHIensfJ2+FhnAtrURVJYGf4ZJeJP2Hd8SJS4QQ0QyuOgWD5DhAaEeZxfVRxCaiOq5assXCDSpw
 kmPkgXlJo/6IWjnxJVrPLGIpR1tB/XcsYDxT6FmRauw+siKCm9dovK4qlBfV72/n6wCVCsDrZ1W
 6nyUxne4idovo6kA7wECVRZBauE7QrHwCnngXUYCbdzuf8AzxsQAwqkHrqJSNVI/pJnz+Aku7UV
 /UaeQESZkBq4n1H/BkOWIeuBP6M2hv7FL01T5BsELFLzUgchPI7gFG/gXSNTycl+ML/z1Bqwucx
 RULK7cq0wsdL+YzEkOY73idZa2tCyuN9tLH7HBMtZC+CKq2MD2Oa8SvNISlKoclHGXA2a3H7b5G
 +pbubI1fH7oQUEs6RJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX2tyINTJT5DBX
 pRRmCtC5KffUTHcxhZrhFXLCdMJ66QvfgYrHSaEl65QV1stj0LrBxZON3RHpXriGsx9ArsML6/M
 cIbgjtKAh3tYLH3OFAdtHs88tY44v+Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020035

On 12/1/26 8:07 PM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> wsa881x_probe() enables runtime PM, but the driver has no remove
> callback and nothing disables it on unbind or when
> devm_snd_soc_register_component() fails. Runtime PM stays enabled on
> the SoundWire device and the next probe prints "Unbalanced
> pm_runtime_enable!".
> 
> Use devm_pm_runtime_enable(), as wsa883x and wsa884x do. Runtime PM is
> then disabled after the component is unregistered and before the
> regmap and the powerdown GPIO used by wsa881x_runtime_suspend() are
> released.
> 
> Fixes: 8dd552458361 ("ASoC: codecs: wsa881x: add runtime pm support")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
