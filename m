Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202249;
	b=NgiQayCd8xmP2Si2oab1EmJeTYuBfD//lj58QmFuojNfgWQbH5f73CLPMw5hmHzcsrdt
	 67ozDsw7kOVq+UHG/CyU1+X9nLB1G9ifdaHT6l4lckvhcFmZatePv7vThiecMsFjVV2mF
	 B+BO49RLq4NH/EIvs9/w/O/GfQ6QUhjLeoisnf8gNakDiJmGI5cEBxDoiJEQZYCCiGCqz
	 DYsgCxPL1EDFDqe6mq5YWIrcSh1i64iY6fPPRs20bSMq05Fk02/jk31jguoF45WFboK6a
	 Pxs6IhZlSgQegC5/Oa8vkf9DT9+aGqMJCvhDkymICqueZG2mmgotFk+gayyt8OzpHdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202249;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jNyXLLt34iTG9cr52fSwoZ/8hGzwbC1pefoKIoTa9s=;
	b=lKXKulrLS931tFgeG9Q3eedfCgLJepwWUf3cpSrt+ye2brl96ajOoomSDHRPKVzud21E
	 ur9UnFTUIwCNMpRfwWZ7T1kNzzuGtyjarlN/Jm13r5jCRQykTDrOdN2ku8O56fXKN5KeR
	 7FqtczoC1TnTQlWePpPq+G4b+x/8rxpMVqJwS6ldRrvMXegJsss0MBRx/zdZfg9sFC/mX
	 HFP5HVk0i0gv4A4MnhI/7qw+lxV5iKFI6rZW+bTv48sb8KeZD6m1zYnA5PHaMtX0rpZOm
	 70xQeC1u28ZtpmUmgGyf58xe6aUzasDHmC/Hi173kTj72vwgQHmTTyqh4ql30qLtj7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A95oXTtX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="G/YTimxZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2628606A329
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 09:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2628606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A95oXTtX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G/YTimxZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3jc854729
	for <linux-sound@vger.kernel.org>; Wed, 2 Dec 2026 09:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1jNyXLLt34iTG9cr52fSwoZ/8hGzwbC1pefoKIoTa9s=; b=A95oXTtX6FtzvPqx
	XSK+4Z9ervJGmwwWpRmciY+G7IIRzzbYZ+nx2QjVgfpmmM1+BElBSRl3tu3Xlp8o
	Gx/zYJVsiPafpOgkbnewQ1x0MG/2p1c2Z2NdSkea4/suP9cU6a4E1XM4xt2lC2VU
	nqfkXZLj5EsIAXdSCKp715ZcblxKJHcLoyJxh7RcG6jxX22cFpg+VG5ol8P6AsMn
	y7rnA228bcnU6dYdvc8kFw/rONttjUuSIVq5SwVNokIme2Pgx7NSuygvUGt2zokK
	5TKGyDPmN2a2AL+9VMUMQfi03f5rn1ImoVtw68OerxVFCyWBJC2e1Af6EuNPvNAh
	+PfHxw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyasfv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 09:04:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9496156f74fso155836285a.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 01:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202247; x=1796807047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jNyXLLt34iTG9cr52fSwoZ/8hGzwbC1pefoKIoTa9s=;
        b=G/YTimxZHVyuNwHqT/6PKhG2PU6wkmzQcCeuqEcdkNz9N3kdtfYQwjfUvIqDo8+4El
         ho8wlLZm6azFoX5Q2tNqiUgh4bCdNOicyCvdkI5BFNr+ggHn2e3oBwElAFZZPxd0nDZv
         /T6BRyWo4FDqzr2qShPaqx1f/Mrs1z2xxyL6XRHNKmmV+h/9altPPb6hBLNDzUvQN5ZH
         lfmD/okHs37Z3GGrK8bgjb3sgJ9vZr2V78sA3WoPXAIP2wORHbHpZmMiaM918B5olvMM
         3Ms7mo/7x0TO958kZ/uZ+7lkKcTkkA1JT6AShOO4MmF1INt+Nrc/9VV34h8F6QpP5uR6
         0CMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202247; x=1796807047;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jNyXLLt34iTG9cr52fSwoZ/8hGzwbC1pefoKIoTa9s=;
        b=AUlkOV/C5uKXqVyr1fKJaj/IC9prVl/QwHClWMTuovRdVfay4LoMciWDk2NjZToUSw
         RVSxYzMZMtxS9D6Xs5Jp8aHyHUNw7p4fPGeVIknYlfsPvnATJT8CJS/6T2XyeNsboLrw
         A9B244KH8NRtX+BKyNvGCZ2qe/3mw6o7VL850FZZPm/NLHt5k28oyhhCMIHa7WOQuSfE
         e5kSD8RN/fshvjnLswaRcoA2ZoSJqh5YpyHHZ4/0fEas8wJgmi4+a1Y7nPKu2ked5Ihj
         czfNjUtqRNk0Q080mUs2Z6WshvskaIc99ijclGk8/Fzl0Ldsx7pNFpBoWzje4O3eaa1y
         AjEw==
X-Gm-Message-State: APuU4Z/i708C7ig4Tj309w3xeWhP6gGCWvyHiP2HugMyJ888RhisMrHr
	8+lMGH2BxfiKvQ50fEwNKGqB0rBVnO1mQeBaWFoYuJN5yKJOxf4mvxjmGLeJJBWUJSB458bl4v0
	kTkfKAqrTgR+9epTGAHJZsDfcrBhXd2L35Ap/pC1hsOegrnJEp1zBBdLchXX5NnsEQw==
X-Gm-Gg: AZFdTZfU5hk7kB2ReyE7A7J6P/tpLPD/z40Q5GOECc5yHn5vdnOC/wc6OdlKGBXHVb+
	UomYBLSyOA2dwhheTbDk5YFC6mZ1LoU/1C6psaJotA46Ymdk4/dBzi9/5fHz0dam3H1StD5+w3D
	04eiXHmxXEONZ8fUDeRkJhdzXi9+sMIAvaX8hTm/vCNyYYZ63iVqnHVU1/z7ucTuo68gvd1v6m3
	SkMvg1xksvxuP+3VdWCRaCNybdjYcgHbPre/twfxlNUrCCTYvZWLXY/RKHN1IpyZayZi9zUtQlB
	qwNEth3p/VSm0mJuwfKIvuSbkSRyDS+geelAF3JMugYis4z740nGQGuA/uV4MF+TuYd6EGUCNzR
	dst3FngT/xd29XtvX0ExsJGfehEN0g6BXWulEZkSctBmb5rxX3j1LnwIBgXnI3jlP0d8wBg==
X-Received: by 2002:a05:620a:8807:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a410cbdd8mr2230504985a.6.1796202247337;
        Wed, 02 Dec 2026 01:04:07 -0800 (PST)
X-Received: by 2002:a05:620a:8807:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a410cbdd8mr2230500285a.6.1796202246843;
        Wed, 02 Dec 2026 01:04:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1aca67c8sm9748447a12.0.2026.12.02.01.04.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:04:06 -0800 (PST)
Message-ID: <02f50d90-7faf-4eee-8ef7-57856a031731@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:04:02 +0100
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
Subject: Re: [PATCH 5/6] ASoC: codecs: rtq9128: Drop runtime PM reference on
 probe errors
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
 <20261201-s2p-asoc-rpm-v1-5-477189293ad4@mbzuai.ac.ae>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-s2p-asoc-rpm-v1-5-477189293ad4@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fdf08 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=CFl0P7-STyqBSabzplcA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX0uLyIWzLSgAv
 Qvnt0lwuagbitHAngS2QX0NcuXdcbI+HyZ816ZTz4JJLiL73SEMjrvdT2gn0t4AE3wrpSWzQGZs
 jDxrh+cnBoGytTq9QwlYZbIUV0/qKF0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX85keNAs/jLLr
 jzrkWweTPwP9KaECauxuLrGtkjdhNrcuep1Jb7202Rit/qiZg0TYT30xelnlGi/7y+U92rShKHw
 sBcNo/mhf2OMSIiNstpYcvly0JCZARQcHDw70rWXk8kyVQfj0SQEN5usrQGwcKIyK1odJWJbcsc
 /JB1izklGkUGrL//gQ/SLNBTjN++iDABBv2pERLTVZO1RhYNLBDVMbfaIKnKc+VeZxC3zKhZsvv
 w/D1UBDrUAzLVJIDA4PXIOetB2p0/Hwa43pJDhhebQUZrFnk2K60yhTEp1LbR/QoJpIQUhTr8tY
 T4jDOi+Men5/YN/2686gfVAft/8W01L8hWiIC57BldWFAq1ZnlEnMKpoH22mY2mUuvoi2PEQXQO
 GdzF1cTqayIe0F2TsugKDFHGMbPvj6b1Os8lY0ktsgxbbVBKpBgdoUk/Awq0c6HF2o54rGnTR0q
 2k3+T9pQWAl9C4XVi7g==
X-Proofpoint-ORIG-GUID: rRaynBVuXL1LJ_Lrm7sZ03k0IoDO-Sr9
X-Proofpoint-GUID: rRaynBVuXL1LJ_Lrm7sZ03k0IoDO-Sr9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020035

On 12/1/26 8:07 PM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> rtq9128_component_probe() takes a runtime PM reference with
> pm_runtime_resume_and_get() and then writes the init table and, for
> RTQ9154, the AUTO ULQM register. If one of these
> snd_soc_component_write() calls fails, the function returns without
> calling pm_runtime_put(). The usage count stays raised and the device
> cannot runtime suspend.

This is a good candidate for PM_RUNTIME_ACQUIRE_IF_ENABLED()

Konrad
