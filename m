Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430948;
	b=veH0hTfDPh62VgYa6BMPGybUL4rwcDtJWSHzHX5zceI7Cx+BKsOwzzVe/Oy0Mu270SX1
	 Paf43zW/q/yLjF6ZGDcS7EaA67WmFoX95qlJIHDsX1TArUV+wn3RFhgbgkiDBqoe6Z8fP
	 3dHQGe1y+ElViAmCXC3PM4kC8tgXzTTKHogMwpSSZyXeROqYbHxuV/nctv5Bybr/td6Mn
	 AVTLS9hjuW18yLzxYnaQQwdRPyIfp9mnpHHLsEkWGCb+Vl04PwlvMsGwrLu7p/Xe/ulOR
	 fkGIyy2L6RVl8wORrx8fI+njzCsKSaSULQp8lBD3hxbeeovQyK2eG54RfDH/hrUsq2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
	b=CjCkzqo9hrkMwPpkPSnyk2moasG6VnhpBYSA9be5sH73pfkvUD4KVeegOyWh61PSi8fP
	 tO4R4d9Ak1gm81FZtmn6l5DRIyKSg0IJZdo+iHnJawKPGtsjxBisFURa2VMN2Z7nK0ZLe
	 QHzkIj/hBWGz5J7Xgoglf6v6K4/X0uvg3cSr4LqEiGCuDJzsnv8SplDRfxnH5UaFB4NNH
	 ++KzDnA1qshIlbC7P/5nvZ1bBprzyDVdSMBxmqUV3hEjfhdKxSEqZS94cGcgcEH4vnlHx
	 ZYI65PCVvW29hC9fOrKQ6ulE/A43UxijdaCWvmBW3b0ZHWuUoUyLeQ+ZK4lrt4FSqkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ALMmgZ6g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd0nKk3E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99DC606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B99DC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ALMmgZ6g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd0nKk3E
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBav1i102055
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:22:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=; b=ALMmgZ6g1tJjBI4s
	U1I7bO+YJ5odaaUwhT57SEjomm+kQ7WpSymGiuWJ/rkQGcNoeYP8BenMrc4D0dUC
	Nuu8YUKXQJ9dR7vsuISfzXDnPKrT/CEZqW9RsJlt/csf1OCpasME6l4UFNqrC8MB
	TxQ+7fJEwA3hhhuU4TF8kwK3RY9xYuR4Rg645aSHGrwNOoft+/knLwSrVVVJVvMg
	clfQzac4vqYDhbIxUtfiIWMib69nvpTTmpfLjMc6qI5vfcgsAyloxefy9yGxPJMt
	PDujzJoW2JNsuVadbwZnp/Jxk8in7L7UbTcIPDEm7ve4WYxWQ1ii9hsBtN9GVYj+
	8EHIKw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrsmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:22:27 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0282786c5so144905e0c.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430946; x=1798035746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
        b=gd0nKk3E7j3dZe5p5Cs8hsyPLWEoEhwGuSkpGpVsIo6j16fRYSLpgJgAggjT+hQ31n
         Vum/89RDqZthFsuqHa0DpkpPtBr00Ws4Ys73VF/RjUyXF/FMAB7WVYJ7oXZdNugoK+zA
         3/XBf9PFUJSAFfic9UzPDTWOTUPek4ifRLB9iktrY6pHjDF1HT35amDYEWJ/Z7KLaIGw
         EQUdbza2tXETd96JyxOgZQDaQPWcp+5flhtIle+KJTg04PwOfF/9CjWLBdj+FEgGb7SZ
         HbS733zMFO+o9plNXc70CvSbwGNqurSYUHAzV+v0onpY2JQy+KvJQjUgLHwBLXxWKqji
         8XzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430946; x=1798035746;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
        b=xor58eaEaeC/kgCZrle6vz1aY0y6Ez9oFK5aYDuZm4FtrdTyHvvNWKHxnClNdMjeNB
         JtCVjtij7e27LyO+CMatnai13cGrc13qXzETMetqESYKFKu5uiR06gTmN09pfkAiBGSB
         wpHSPUoX7NKYpnEEC/tAO7fQM7eMjwPlvbLwlFN1LeOCovYfCiRghMSckSPn8CWqlnuC
         VGlNcowYgLThgnsNCVwlLVqeo44SniJnTeuN34tDmW8/tDqV9WXQSYzxj0avTZG4L9Gr
         V0tBHQguMMgIVQqISmqtDJ0XHCgAe5+gt49ttrpSmBzNhx14GWTCPDtzL8k+RdsVUkL1
         ba5A==
X-Forwarded-Encrypted: i=1; AL+hErEx4AnmLjNbFqTZ7Xj/7d4dJ/LjN6hGtMsNqonS8vsnp36va2sOAwm3I3SkfWQTp25kpYKy2TcQ8YZtqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4wmEWEpO2XfTjWB6tr0Tq396KtpqO9SkR+8L1NY2S1q2XOt+/
	jlgFY6Qbg7quRQEtLFmgzJVL+Uyygw5yg/eZClXsLCepto7uQ3o1cDzmTr+TPRsabMFboOHKqNN
	FFiWmWOio2rE4Yz9o25PkVHyZznIsMd1LvPtFKSqswoFdtyVC71KCW2Nzxz52Xr6wE+QRm0A6Eg
	==
X-Gm-Gg: AZFdTZf+LPHYoLxPdj7PHNaVGcYbnHF6XevTTSxefvpwhq1E/bFqnLcU+G31ExPAHGf
	9yBYNGgbY+Z9PCq/9p8TzPBZzJKTy8eT7K/7rvSSQMKwnWS7Ou7ShE2UcVDgylwJh9lDrFbJ142
	txXbu75E2zCywzq/sdg41Bp5qoxVkzpHPjcqTCG5+eT3B1bB/5NodAAzklVtslTameFnNfurLL+
	jCsRMnbX7HS8cI/ZkPp/4MjmHIdzgP70hrkvE6CqhaDnHT/PnDR6+gZSckDdrQErGhL3hLBG2RI
	EE/Y5acmUg30U1uANs9j84bquyML2RSuJlfSnkU29gYe2w9Gf5251Ljbyf/546SSv7S1yqnRJZi
	WQ8O6bWJXotosu5m0qqlj57oi7cSyN4EyOEuIQDElaYC0+zv5gt+riq2c5B+hBNkgvy8qB82BBX
	iKCAtfZw==
X-Received: by 2002:a05:6122:8705:b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1ab2f84d2mr1671843e0c.0.1797430945920;
        Wed, 16 Dec 2026 06:22:25 -0800 (PST)
X-Received: by 2002:a05:6122:8705:b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1ab2f84d2mr1671780e0c.0.1797430945388;
        Wed, 16 Dec 2026 06:22:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1201sm82701266b.31.2026.12.16.06.22.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:22:24 -0800 (PST)
Message-ID: <5e00601c-6075-4e48-ad31-0bb0d7ef66f2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:22:20 +0100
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
Subject: Re: [PATCH 6/7] arm64: dts: qcom: sm8350: Add SoundWire and LPASS
To: me@fromdisposition.org, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org
References: <20261104-b4-sm8350-sound-v1-0-4c872df294fa@fromdisposition.org>
 <20261104-b4-sm8350-sound-v1-6-4c872df294fa@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261104-b4-sm8350-sound-v1-6-4c872df294fa@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b229ea3 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Tt5JBQAfAAAA:8 a=WrP8Flc5p2rWmA_N4ncA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-GUID: LZFZJVCmTUpd6Y_Uv2IOd_zV_c5JxWhW
X-Proofpoint-ORIG-GUID: LZFZJVCmTUpd6Y_Uv2IOd_zV_c5JxWhW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX8EwZAQBoKEf+
 Yhozm6vagAEY6dkLthX3iq0gaJDRphIXEtpO1fdLhsW/JQ7P7Id4JFcI5r//7o9XMdNC5kj9UxS
 FB+9RRRir7skioR+slRVReXdjIdEVn6jLVLyCWaOTXMmUCcxj2rsP/lIu1RnR7Gz6MSL5Io8Fiu
 wTEMs5mex2z7iiDQfneFNeORfgWRijmDtJ7dlaQVCmeSQ3Rom+SKupwhADjUkXSOdHU2oTlHK54
 v4PGn3v/hWaWHNYzoCAvG3ctSdJGUTdG6vQW6uYF2UMDTaOyYa4QIqOl9JqDxWJIVfWWX/Oti6f
 +gsh1uYoPKhtLkU1j1mtQnGFsvdH0b14VwkPM9qnSn/DG16ZXV2NjZFzu1XKe8kUl7nFZ0mIbs1
 c+GzzukVtygmHBHmeDMb/jgjRHfP3kSlvGwfxQbPyasUndC8OGSOdtboLDh6tKQz9m+70jzsyEh
 Wqa4od13QGWzdqfEzdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX0q5yM80nJ1mw
 QpZuuDrs8af2XHLVQIUiqzhX/Jc1xcDRM0sItpLaJV1vyYyhdIHbB1XAwa8oU1N54rDcPCcjAgb
 HJdAFAvnWOYr4JLSosH2BxQ+xkq6/FM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On 11/4/26 7:07 PM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> Add the LPASS RX, TX and VA macros, the RX and TX SoundWire controllers
> with their audio CSR resets, and the LPI pin states for SoundWire and
> the DMICs.

[...]


> +		rxmacro: codec@3200000 {
> +			compatible = "qcom,sm8350-lpass-rx-macro",
> +				     "qcom,sm8250-lpass-rx-macro";
> +			reg = <0 0x03200000 0 0x1000>;
> +
> +			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&vamacro>;
> +			clock-names = "mclk", "npl", "macro", "dcodec", "fsgen";

Please keep 1 a line

For the sashiko concern, it smells like both pin 70 and 130 can
be muxed to the same GPIO.. downstream chooses 130 so perhaps
we should do the same.

I think it looks good in general otherwise.

Konrad
