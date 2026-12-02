Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202199;
	b=edBMxw1eokqLyfOoyliDhOeqkWyjh4vpDNqTdaee0AMmO/+NnfNwlLTvWD7IlYaH7vjI
	 k9OrRr0WAfviY4svo5GNe1B39kJtDLdcEXy+tOWLTpJ2WkJtNAEid1iAVIIyZvnfphQ9s
	 lDmQ10nBRrFewU9P0CjOCRlwoWap4tW/QAUTaxkBzPS/nmdF5/XiHnScEwlL7WkYVZwaE
	 BQiAzXhmiQ3h5D9z1uO9iy6BPECxl4FR0TxEJTstMMM9hG9YkRQ7aDScsodPO2kNeTQEV
	 j5sUti9NzXpkhjWW1x8ckwEXCZlANknZ05hdQlhuwQx8eB3oIhVtZVfpjiyZxD3a1kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hpneSn41DkiLWe19Ol1NZW7m1V8Wt7EWZZdTWBPlMyI=;
	b=vKUP3rYokdTtSV/hnJGUzSCMaS224LEpa1nRA6CZ7EFolHM+nFcCzl+DmOg1tjm6jUc3
	 v5WwqdoDZ33LYdlqpWSMW5USMW++NO0jFEr26IOXTsHklbGPXyhss+HEUQxj/6Lhwa9E5
	 ry4+CwwS1x2JhUhML1rbQX4jYSVjs/x4MBYzI4qk66Wq1EJB/5az8nWQHmn6HaYcxeVtM
	 cY66T7QqXDwsE5gtLRHDGcZT0eKjQpMAqdnjfmdQoeZ5aU2bctxPZ2jgV/ngHxw+qiugt
	 cK9UQcRULKWkvM4kTGWgChNpc2mOOmjgpSRs9cxrVcMq3Kf3kkCTI5ikdZFA6OEbxkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HcL/KuwL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ds57GnO6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204F4606A33B
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 09:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204F4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HcL/KuwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ds57GnO6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26peo64111531
	for <linux-sound@vger.kernel.org>; Wed, 2 Dec 2026 09:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hpneSn41DkiLWe19Ol1NZW7m1V8Wt7EWZZdTWBPlMyI=; b=HcL/KuwL5HfhBxi8
	SmGHq+E60E6NsSbpXBxhvs7txf4fip5ADRJPVkHQn2hybznY22lf6CQ6BS9Otfzd
	X/fmMLmtSJCCwkanzPFlJXJeyfvotA5Ja9MrWGdZyBRGwg8/9NH6kfA0iokIQuXV
	dtqMQfFrg17FPjgfMx8DKLmms6qrkQlKhcgw1DcI2zz9sZVBvBRHp0Yn7mqwF5VS
	J8UYW+HveEExfY0ZkIhB1sO1H8WFTQ6EOr7cKYeR5jAxoGTVDIUJn4EXVwqvTWEa
	kApim7NviPQXlwxHuuT500yTzmhi93XW2R+h6AMa5CbncoaCnpoEdPp/UMVlLORo
	cuRFUA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vketx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 09:03:15 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso717391e0c.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 01:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202194; x=1796806994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpneSn41DkiLWe19Ol1NZW7m1V8Wt7EWZZdTWBPlMyI=;
        b=Ds57GnO696mMkxjWwwsAknk+OKvkimOkrLmwPWU0PbskRsgCpMetZneTqBzUKYqWhK
         iINOQUuuaD+0cRRi/gY6+s+bXPIwuDzwIRdySHUCV/mE4Qi65RjcjvPugemBSGCG3wgK
         J0p5/vb6YZWrpsTZPNlRiXPeh7x5jRBDeZSdMG0tjxrv3VmKOdPQRVIdtBVPwBM6cNed
         8drqA1lDElTeYQRPbQ3eZ21u3oUn7BixRNEYrprnUf9GFWf/EKowiKJsMsiMCNz85QSp
         6hhRBmHgUPcr657h4rh0J4WyDVNYxwIGuKAdaSQHMEK7Rgp04lP1IntE8KQL843mx55g
         X21Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202194; x=1796806994;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpneSn41DkiLWe19Ol1NZW7m1V8Wt7EWZZdTWBPlMyI=;
        b=v2ZNRi/dG2alnbk1WvmI5XwtB0+dp+Ht9L7PBBhf/i1fkgGw+ZI62ewWi9WWLtNOWh
         1XInP4GOhMjfPTPQ3u+65h3ojvobu3O8/aFNY6PkESRKv4SQlGWSFMqWpopU8jhuGex7
         gR243JrAe3NINONCGlrMfMZtNVME01NgMUJduI5HPpLMYeGZQevQaC3MxRot+fnPdBG8
         TndjRBGqJulpf/j+hJrLw8C7688g2+P3T5J8+IAIhDKPBilS+mhDLfpBRzfu+mLzD0Da
         zBvS31vxvOSW2B9fxJBytLG1x0Ym/crCoTdyaFY0718qtIaoms6OXB2MNAHbH235dcJZ
         tczA==
X-Gm-Message-State: APuU4Z9ISEtcz3JlKz8k3XRzE72nLv7cEqL2yUE7u/QRpDn1W9ewK5h/
	OsFdy8MaYLQZ/8MbQD6MqboKrtJDWreVA1w/JuGMhN9ceaAI/F8NoNNk68WNh6TD1xaMjz4zg7z
	SocKGUt3zmhhTdt0tUlM1J4TRjnpn6po9rStp4J7CODvPVug1v5NoGeIeDp98mx1e2g==
X-Gm-Gg: AZFdTZddRNryOgufLbQ3Q4Xj4Pd8NqyaAITZzSzu/UrM/6jGii4E9iOQ/eDaEApPwcT
	15N2jKadX2InKeblxZp8G+6VK09gzFnpbfdC6/uY7NucfJA/PHhoQTHt4JM14KuWw9CNyk1rp5W
	nF8KLs/xNleJAiq1R0mAxiF99kiX5HjJJCoAUMqCDw4kY2i+ZbGJCbJjgz5H7JGsPy1ZS2dDbGL
	H3PXDMHlwE9Jz+TYOrITADky1y4LNYTT0+sOH4fmqhcxpAJJxE6ogNUHs4BCUxDPqmRhNbWv9KH
	Tv1SL6cQsKp2ed+NnBGjYg44CnSApJee9CwDnUJxR2wj7EgPhb3pv0CeDPtIpobEZBV1zHDg/8p
	fu7IivfuIsBUfh6Dr5IN/I7OiiuxLfDz5tSKE6+EtqT2J2RstQkMhVQQhzX9jYUb68QmUzQ==
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr29040727e0c.4.1796202194324;
        Wed, 02 Dec 2026 01:03:14 -0800 (PST)
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr29040708e0c.4.1796202193520;
        Wed, 02 Dec 2026 01:03:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea1fd8sm1316919966b.38.2026.12.02.01.03.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:03:12 -0800 (PST)
Message-ID: <018844e2-adbc-4222-af55-e4e956818016@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:03:09 +0100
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
Subject: Re: [PATCH 1/6] ASoC: cs35l33: Disable runtime PM on component
 registration failure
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
 <20261201-s2p-asoc-rpm-v1-1-477189293ad4@mbzuai.ac.ae>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-s2p-asoc-rpm-v1-1-477189293ad4@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX4U6ExjXTUlT0
 x3M5Iv1jxhWShW9N1PpvjfAcv9RZNFeYlY71puH9paO1z0TNmTaPhfFuAuIHE49CVMQQ0t0SoCU
 fR/s46wAup0pXRzqml0UimTq4mtPWaR02MTbStI0Klivl55Bm0r3H/Y1ISE9DbcHVCfGiIii1Df
 cOY3fL2KueEdkRHX+c8hOKHy/l1+FulFpMwK+QIlbzy8MSwAijlLR75iQkJU3eW8tyLFyt21KqO
 Km3EE9japtVX7cL4E3exqdDGuFZgNWX9opdEycv3eQthENFxQzCfQwFc97zqPf8rpNlKfuryMq2
 mp4B7bucRBwu7X9ZS44SK/bCOrg7t7QmqWEifgRlQ1OXE7+n1NX5Isw8wcrXblreIvhlk89zEmX
 8AKPR0QbJ+t7fG68pZXYrrsfrCEFKGRcjAJyv31wAuUVJyzHIkVgflQ7qps6JFHrrcCXOtPDXNB
 Dd4Yk8xtVI1vPtVLcHA==
X-Proofpoint-ORIG-GUID: cKB9ywNSUKLdL5i6A3pX7SHpKyZ4x48F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX+mQzIEZeFTco
 ygZu+4Dr3dLb1Y6KzStmUdp7QCqLfS8TvYmBtHAAFVKxXNUjD5xTgfwZRhSpCTqiodHiasrEAXT
 BR4BL2WURqhayUCChQDeeq0Yb8JN5fw=
X-Proofpoint-GUID: cKB9ywNSUKLdL5i6A3pX7SHpKyZ4x48F
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fded3 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=ZHnISu2PJ7wkcokV9vEA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020035

On 12/1/26 8:07 PM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> cs35l33_i2c_probe() enables runtime PM before it registers the
> component, but the error path of the registration does not disable it
> again. remove() is not called after a failed probe, so the next probe
> warns about an unbalanced pm_runtime_enable().
> 
> Disable runtime PM on that error path.
> 
> Fixes: 3333cb7187b9 ("ASoC: cs35l33: Initial commit of the cs35l33 CODEC driver.")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
>  sound/soc/codecs/cs35l33.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/sound/soc/codecs/cs35l33.c b/sound/soc/codecs/cs35l33.c
> index 40a3a7449a66..f3d0843fb5fd 100644
> --- a/sound/soc/codecs/cs35l33.c
> +++ b/sound/soc/codecs/cs35l33.c
> @@ -1245,6 +1245,7 @@ static int cs35l33_i2c_probe(struct i2c_client *i2c_client)
>  	if (ret < 0) {
>  		dev_err(&i2c_client->dev, "%s: Register component failed\n",
>  			__func__);
> +		pm_runtime_disable(&i2c_client->dev);

Let's instead switch to the devres flavor - devm_pm_runtime_enable()

Konrad
