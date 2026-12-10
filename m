Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920493;
	b=pRxpDtiG4oTy1x82U6vmpp5y47LZAYlsAQBMvrTcuK63sYczmSKej/0J1V0j8fNPP2Fr
	 AtLGBT0oEO8X4izPXwUR7L2civzu1UpO9xoZbcTHr7d8vsct/hrmkIq7/W6/U3W0rLUC7
	 Ks3Gx+ajdfOoDotbQo+/lMbETizbEIrPocwQcyMRLBd7K7B5BftDduDWbK7Bf5a+J52T7
	 r+fyjWCDP9yJ3GgG9ZDzG7LfTgPyA1JBltnx9YB0TyO3tCmfaHzhMY5FJFTR9Ewz0LBVj
	 aEEsnrXWoSSSalXZ9rYxru97XjvcET6m73eG3ozOMSB3G3Ibekirb1lNg9sXKFulgOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
	b=gF9f7psskc2RUEigB7TxfSPYE91K8yBkLQGMvkSQDxQjlRHM0sYoxc144pF+OFrZqFlY
	 p7HflOeG+bllPHjf63qc5PHVPdTNKXJ3xfNRkzoU4XbmfLMGnPKdfZYBuxg+kNnOCMJev
	 vw+P3l+HTSfER4NYSmmtLVQE9LkZLnRcqYN34U8H9WHLpQK3V1sNMJTsQbFQO18QiySti
	 Iui4UEPraZvfcJo09IQo/irP3shTtsNoIIWfi8AVPJ16aaRIxmFMKienmQmIyR8lVtnQy
	 2Qwnb6aiLqIzUhQhirgq4PTZk5zbUwiUU54aom++Xojndrz+nlIkupePzPUCh1CHUPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd7qruH3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VuolMJWh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988AA606A329
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 16:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 988AA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd7qruH3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VuolMJWh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFkMQk2397033
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 16:34:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=; b=Cd7qruH32Rgyh7Vk
	FYpJhWNtqQazHi3XsLvmacteu8kqnE4TK4ra+X/eeKTwF31yaK9J6rZgz+nTHcIy
	TdvL+SSp+gqvE8fY3eSVA2BnI2SAwBy8IfIceM8txXHH9lHFqP2eK7KfWOfOFoq4
	zsS45eBcJOpTNXi/O3rm4daXhVEnhUFA+ej/97L3JZPyW105Hl0dVp9hgCr+yOZ8
	iYbKBnP36DE0V+NBT2Lawkjt+rE4fpj5xzJu6HMP78fYuyeyD88LiyNVXTvJLf2L
	1Khb7hEmd63EbJFh55rhS1DkA3qswAkPsGgzRXddco59ISFuw6d/21yTWjtq5qTB
	yw8o3Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nauhm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 16:34:51 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c97957d83bso138808e0c.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796920490; x=1797525290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
        b=VuolMJWhmFxPECGuHNx2Ylo+BTfdv36lhHIb2DQWWNP7VOFzTA6dEQ6S55Nha1eH3v
         1LitTi/INQIpiXaloN3iMlgbiJB1uIM9nMjQtNtlY6nBamS0fdWmEP628CDM5N5RqwUj
         ygUOQ3Pplg63QfQ+guD5Xen7F1UpIgsD7SFJgaTb1Xp+ZG21Whb464/v3Rdu8CEddf5t
         llySihJ9MnlxLRj3AI+TKffkX7QtaixwsA8j80tiRjKDaeTID+l5hjxK3/E2bxNJmgwi
         Pp+hAPrW1cxQtPGS7cSgaT03WoIA8CP7+3F0kicF0GKBt7gtknr2JYmQE4iVX5aV2sah
         qReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920490; x=1797525290;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
        b=fK8MCul13OkQZtQu/i0Ou+lRFHa2gMhBAyJ/WbuUECPYOPBCJ4kdMdZLqUbQ0onAqv
         gs4MG1YQ/jC3qeiGUf1GJDHGGtPltUYvWmYyZzww2HNOVMUSAz5bRUaMtmfWOr4t2sjS
         Bt7iLjViFoSr20mz9ZqZGHQYkUaIEfBzDRPRrpD+5ywslzLRZ9WjfMES97pehrUoie8j
         uLPMm5ZVp5ySurZwGdY0xZiRBcc96/mGYwXAI5lwe/hTIf7AmBqddMLUS7yyekj78aW5
         icwaRYPESu62C7U/8yJBvpeFvucnBT2ls6/D71jrSX0pUdN0k2cGWKiVcBFx061/Kofo
         re0g==
X-Gm-Message-State: AB4q+uECUppz50YgC2QCV4aSzFJO9OHcO6bguiIzxkvXqjKGjrZa9axb
	vUAC+Qv/FxoWV1gjxgDzVJ3D4Mz/MQ1tFiBtg/N9lUgX0PS7hlU6Dpn6xg6py+8rkPTN8I1aVCl
	g+X7ctDh06+8SsHqS7N+NN5UACeoyoFZ5T44HVBoHPpGqbe5F4RvJfTXce9YaoI3bXaTUEdn2tQ
	==
X-Gm-Gg: AZFdTZcSAnneX0PgcGErR9b7GBeXDL4wrfpB5tCtFfpTpCn53+j92fqfH7tlWyIP84a
	AsTCroUf2kkbh5anaNJlf4yfD13CixGUcPZsAX9V/ShIfbO1emXJBcHRDpJF9h2McS8sjk+gMQA
	7XE149ObE0xAclLTc+CVyoZ8Q6eSWOTEl2nRTCo6UwkmC0vJYCwMxoZvaidfcBMKzteM3RPmkeB
	09PJ5bhnTQGIO2hYtVPymy5CV6Ayy9aBKeCoMbWgY42q/qMnQ3oRCaUtUevbuyn8+i81Vx8/8+p
	DuONCoXJCi1BW0BEEPxFzUmCGihj5xaajxMH/kyPCc8F+inaiC+2N8mxbry1lYzCyh1U/D7hK3e
	aR4ZI24pnssoImPRAtS0299EVKmlz8LlANMbA+m8Pug0FbYjFs/yAwR/ByLd4DpNetVnfMp4=
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3778822137.0.1796920490171;
        Thu, 10 Dec 2026 08:34:50 -0800 (PST)
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3778783137.0.1796920489664;
        Thu, 10 Dec 2026 08:34:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a453c0sm2214e87.61.2026.12.10.08.34.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:34:48 -0800 (PST)
Message-ID: <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:34:44 +0100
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
Subject: Re: [PATCH v2 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
To: fabricioakio@gmail.com, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Charles Keepax
 <ckeepax@opensource.cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Rob Herring
 <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com,
        Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
        linux-arm-msm@vger.kernel.org
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX6cGzwzNQuPAL
 W2OgdFQuTaIJCKJBt9oQldzuN05CqM9zRI2S5Twjxi2713UsmNtelFfeQ5belL+HmK0FkwRdXeS
 Da9LZ7oi8ZzjRRy//9MWcOORgDJBcAKb6vJg1PZkBXgLdw6IovXHMpLtek9U4/W+zQLfJaB9ByD
 +wLKmIWx/NWh9zWVW0kaGViWWT+sDmyXIsnnVfGBfHwr3fwuFDzz+UnZhL9exlLvtHJ8S5NxQ1P
 5eAwDjVMApbMiS7qOWEFShAGmRqvgZ8QPsen6GAFAa+yRBVWX6i2AmW5Fhmn/hNVhsyeo0TWJo7
 cLR8fgpG2ufRy8VgdCExL9usOTzzdD4BOKjbLXhA+hPVTFbUEUPlFgul2cTuL0yurE+KFtgTS1o
 5WEhrVW1CE0GcrhYIQlDkRQsxZ/8bEERgipGlWiyEgu14FPQCGSeeOrn2M0nLMs3lYqK+SP6Pao
 fQLL6pAs6DTrDZTlkgw==
X-Proofpoint-ORIG-GUID: Lz4hPdikalqpJr8sN5Ep2V4unfR91LaE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX6WHiXIUjW10v
 6wF+pGbwnDMzrqupQEKhFjjLS2ku2Y/b/Ul8bU3daXHthY07HdiKgxeYRKq9B4MuxAz42nM42AX
 CVGrGKBWyn/sBq9wGhvYgBYbT0ucLvY=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ad4ab cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=FOIhp0Z3fCaOPVzacNEA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: Lz4hPdikalqpJr8sN5Ep2V4unfR91LaE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On 12/10/26 5:32 PM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The CS47L35's two SLIMbus DAIs carry no channel numbers of their own.
> Give them the numbers the DSP's SLIMbus ports are then given, the vendor
> kernel's: receive 144 and 145 and transmit 128 to 131 for the first DAI,
> receive 146 and 147 and transmit 132 and 133 for the second.

Are there any defines for that?

Konrad
