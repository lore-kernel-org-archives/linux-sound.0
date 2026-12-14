Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268337;
	b=sUgd95LAr0ZGsovV+VtiVocrgLaJhVw8Z3qAFxYqYlOukiqJtdzQLZrBRrrO254pCmK9
	 QnNW+uFNXtSylrH0ognGjQn9LGtXtfjgag7mMCa0ce9FG6nEzF3aIPxuKs4iI+MCHGKza
	 wHslgvr+BUANbb8saaEnyKKke8KM0teSXQdYjcLg1ac/9DGmE2P+s2PAwGnrm0rY00/rL
	 lFkz4G31LLirDfxbEhpZu4gSSyWpvgYpaVF0N8j6XVAGgBea4fe7KycBK+RWVVQPFV1j7
	 pxRmcYG/kCx95F6uHA6ZZxv52kqnvCrHoHF2HabM+/0U7XzEY+DFoEELSN5YrJeXWwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WVAPvlKAiZqhHXZDwQEdzPrGYA/G++OJ65xnHxMBRuo=;
	b=yDh73TYBZRIWK54G8RBRf172jAj9j/FxkfVQ/Cdr8BrzIVmxlIf1NnjKDgdQB6u2r26n
	 3eqvyTxqGzu1qVXDNSWKiSjbtqgoEH6eFx+Ba6hJBHjGz56+YQ0iN1WVi565v8wiQkTla
	 lRZTBI7I2cA3zqq8fZMt1no8tbyvu4+9NmpuTUJvYQbML+LCQ92tWMF7l3GVzLNVCIaR7
	 TYCvQQSBWgtXrlnobEHghhMPvUznzApKEuMAlNVBnCvW53LCmlgBmpE9CgO1+n2Yzfagt
	 u4tCoTXzy50Ycnj7n/3ha4KUZYrF8fkUDfrIGpNBe7OjGHx5jju6kaq9C8M5ORySPWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROWLJtyz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bXae0Woe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94640606A329
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 17:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94640606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROWLJtyz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bXae0Woe
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB91I396756
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 17:12:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WVAPvlKAiZqhHXZDwQEdzPrGYA/G++OJ65xnHxMBRuo=; b=ROWLJtyzgvCeb0vI
	0ZcVENuawzh14nHYBLVHo6d9ghs31xwv934VVLlengzy7PJtGdA2xsptQoSwv5JW
	0GZQ83/ak1LRz6ontmM2wGIZKD9LUiwYFU5oGOAx8vHF7O++b3iDWBrZvz7TZUpP
	9kXxntzgs3RUj5k+h9k0EK3yUado6LcY4H6I+dqeq5t8NuDs/s43/slTegef7knr
	T8QcpDGJBEgeXJWmN//HOL9dN+V7Unc0uVmDpLsXBrZWMoZODeDdHtZ6khwOxszW
	MU+HKPfWMYaRPv5NodFFlwwrH3KEIWzYVr24NvgYE+6q4qeYuB4ixsP1e2Zrx1JU
	J1/Qgg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegchn5k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 17:12:15 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso37744225ad.2
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 09:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797268335; x=1797873135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WVAPvlKAiZqhHXZDwQEdzPrGYA/G++OJ65xnHxMBRuo=;
        b=bXae0WoefJRg1a2hpl04RiU32kFxMnmibrcrJkbX3yK3VFZguMAmLqehdecf+lZstZ
         cGoRzmD9f0VGr3c8zo2JDKTyIxkuSLWePTH7cA+pRjkw8/DdcFXJBcPFqIuTcGi53tB2
         P0bHrifdZPZ6mkMKDJLO9eRSvcAW1UjU9smiGT7zSd2sElbU+HzSK5LHkZJDfK3kjuFR
         MN3L6ZtYet5SU8tck+ldE9PIDN8JM5KdTwgH2hDxXgyVtIOVL3I+98S/1XePzt8cxh4h
         pF4J5Rwb8UeFQwtjXzLOgzDfN9P79vVDBe4Sgl7LlcKVUbSBJiosvbFdhU8jPEIpr7Bv
         5cKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268335; x=1797873135;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVAPvlKAiZqhHXZDwQEdzPrGYA/G++OJ65xnHxMBRuo=;
        b=Sr0naMzJ0CPwEBnDmx0lErSsWrtBA8t4PS36LHqAyz82OAoseiWDMvj68DKNaQNyM7
         sl7S7Vy+5xuL+F23fHiRJaPzDEAA8mRSPab3yyVyonIISKrk3LO4UjkwV62DrOlzXMbT
         uqqZDSlghi1Mlh/d0/pQejn57mDsm7ceNkGcsrvI7EUt0ynCxHmeNo6Zrru+hy2Ct7DK
         TFY7iFp39R05OZZFgG73826jrjz8FRWzwjjIAAfeIhXgEO5rN9JKVXlsO0/HtMVXsk2J
         FR8Rg6FOqmH5mnqq8qnntviyGaCC5sAmDMrFRIe0FS67rXgdLbdPHZdk8VGQd/3+7gJk
         OpMg==
X-Forwarded-Encrypted: i=1; AL+hErEcOQ5OO+UOjCLujKSuE2OJBZcSuIoF6NRds1qDnpSqnCpnsTXD3r+d3/ydksIyP7hbd4owkxfOhnneSA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbft2DXH7jRBDJAhlAWiaOLY/wUulHjzrhMs1X0jr1kak2v1uU
	a9WuIJRZdoruAIEKb4558EuTb2J/DlsdLMXrfMWkrn9uGaETydAB5C4fVBgSt5C+dRIjcUOz1L1
	ywJ0tq+Tk4MeMZCVOW5F8swkgkIObum/JtCvT56b+sub+jDnCHAKuUVLTGHJk7Bv6wA==
X-Gm-Gg: AZFdTZcWVsyvkFecmgfoOxAlHm/8YJVdSqS9c2IR93aPC2WryBr1MU9GdY47HI/ZPzu
	QY2SXDC3g1cirel4v6wG415TRu8l0Di7totBsm4Gw8DQ2BFTxtmx+MioHeRBWsOvgqfASCVCurR
	R7KY0Pp/vAv8+BA1pk89iX82sH3FV/05ZxqLxA+DDXVZWE5OWZs0LBlG9uVrMuv1OGc3i/mh1+f
	VNgCpgm4+iMwEG+E1CJK4BxzbTEnHqqA8jMKpPGsThvVKcopja4j096Fe+pEVROT09rkA6MjudS
	tRgfrXYwGCseKzpSlU516SqjOgrQ+8chjP2qQEJG32Z2xajomwAHfKVKNvvu6sAFH9B9mIAojX8
	AX8KaNAsJ8H9/784kBXTzumrbyfM3gcMcyC/e+h9SgLKWmOhY9CScYTvvF1vi+binwHIs47c+bS
	qfpnLe3AR50R+n
X-Received: by 2002:a17:903:1b4f:b0:2f4:2c5b:81bb with SMTP id d9443c01a7336-2f49f544434mr55152235ad.30.1797268334788;
        Mon, 14 Dec 2026 09:12:14 -0800 (PST)
X-Received: by 2002:a17:903:1b4f:b0:2f4:2c5b:81bb with SMTP id d9443c01a7336-2f49f544434mr55152085ad.30.1797268334287;
        Mon, 14 Dec 2026 09:12:14 -0800 (PST)
Received: from [192.168.1.8] ([106.203.207.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b73asm49831875ad.15.2026.12.14.09.12.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:12:13 -0800 (PST)
Message-ID: <a4cabeda-fd02-4ada-9fee-7a3c6383539e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:42:08 +0530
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
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <52d7d6ab-bb67-48b3-ae13-8805f7ad7442@oss.qualcomm.com>
Content-Language: en-US
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
In-Reply-To: <52d7d6ab-bb67-48b3-ae13-8805f7ad7442@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -1_tuy6_3u5BZZ1xCLQshLTO9fAVjnhf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX1HtVd+fNRosI
 YBPyztQuFFldQQo6zFrP91mnNj/ZkhmVYn9XdVaa+PGoZqhU/P68W7jxH+3Ue63xvByNsdUIRv0
 EZXpCzHPKEWSdbaForjKKH9IUieAxPNFrgPkrUBYCoFvMiYkbgd7HannIgWkoXW436hJwK7+JIj
 1lttjqNaJEa+/VAhN3V/XT93ppiXJp9V9/C9IUJsjaH/IWmeQJZz84eZa3OX+xRBOuT95fKWpzu
 GEygNQ4G2xaUtBTWVB6GcgMNGsntaaXjrkhzjqJPnYN+O5fOZkMKs+HESa9xPFxnp8dAbYgvCIh
 mTvoBnkuu8i9af9NZNdS8MuJK6JitN3Lk7jrgM2zpZey7DiAA0CTxIbmNYjY1g+2jpcwkWgj2kc
 IZ4LQkvlu1Ln3aTMUnK1PzQPtqNjxyBDo5NBIaGZGVmaWtEX8K3VQN7j4fnHsq/9co++PekAOrJ
 S19cuxkOxuU7otaYazg==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20236f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fKaJmuHPCQaIh0XIkxCUpg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QwiPgxN6HhJuff9hbYgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: -1_tuy6_3u5BZZ1xCLQshLTO9fAVjnhf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX+iRz/Kp3ah5f
 3Q8JBvjUKvpgaOZdYRCw7WJgRnX3o7k0Mmw76VTFoMe5tsV9URXuaAdV1P1/jZABRz3DJc3wXcn
 MpIb48v40Ei6FRT8KJ4ZMx478kqw84k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140068



On 12/1/2026 11:04 PM, Srinivas Kandagatla wrote:
> On 11/30/26 7:53 AM, Shawn Guo wrote:
>> On Qualcomm Nord, audio does not come back after an ADSP restart
>> (echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
>> two separate problems:
>>
> Thanks Shawn for the patchset,
> 
> I tried it on my Glymur CRD, i get errors, are you not hitting similar
> errors? Are you using any other patches along with this series?

Hi Srini,

I saw similar issues when testing Shawn's v2 series on Glymur CRD.

The clock-controller device survives the ADSP restart, but the SoundWire 
controller loses its hardware state. I observed link failed to connect, 
followed by -ENODATA during post-SSR playback.

I worked on the additional SoundWire recovery changes and posted them here:

https://lore.kernel.org/all/20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com/

I also used Mohit's GPR callback-registration fix (2/2) to address a 
separate probe-ordering race.

With Shawn's three patches, Mohit's fix and the SoundWire recovery 
series, I validated four consecutive ADSP restarts on Glymur CRD using 
next-20261209. Playback passed 20/20 attempts, and capture worked after 
recovery.


Thanks
Ajay Kumar Nandam

> 
> root@qemuarm64:/sys/class/remoteproc/remoteproc1# echo stop>state
> [   71.732839] qcom-sm8650-lpass-lpi-pinctrl 7760000.pinctrl:
> __pm_clk_enable: failed to enable clk 0000000050f780eb, error -5
> [   71.732862] wcd9378 sdw:3:0:0217:0110:00:3: IRQ sync failed to
> resume: -16
> [   71.732872] qcom-sm8650-lpass-lpi-pinctrl 7760000.pinctrl:
> __pm_clk_enable: failed to enable clk 0000000050f780eb, error -5
> [   71.732881] wcd9378 sdw:3:0:0217:0110:00:3: IRQ sync failed to
> resume: -16
> [   71.845564] remoteproc remoteproc1: stopped remote processor adsp
> root@qemuarm64:/sys/class/remoteproc/remoteproc1#
> root@qemuarm64:/sys/class/remoteproc/remoteproc1#
> root@qemuarm64:/sys/class/remoteproc/remoteproc1# echo start>state
> [   78.314896] remoteproc remoteproc1: powering up adsp
> [   78.317251] remoteproc remoteproc1: Booting fw image
> qcom/glymur/adsp.mbn, size 19781592
> root@qemuarm64:/sys/class/remoteproc/remoteproc1# [   78.736970]
> remoteproc remoteproc1: remote processor adsp is now up
> [   78.737837] failed to announce new service
> [   78.737843] failed while handling packet from 5:-2
> [   78.758165] qcom,fastrpc
> 6800000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: reserved
> memory is beyond device's set DMA address range
> [   78.758218] qcom,fastrpc
> 6800000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: assigned
> reserved memory node adsp-rpc-remote-heap
> [   78.758405] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@3: Adding to iommu group 36
> [   78.759481] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@4: Adding to iommu group 37
> [   78.760363] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@5: Adding to iommu group 38
> [   78.761047] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@6: Adding to iommu group 39
> [   78.761748] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@7: Adding to iommu group 40
> [   78.762390] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@8: Adding to iommu group 41
> [   78.772502] PDR: Indication received from msm/adsp/audio_pd, state:
> 0x1fffffff, trans-id: 1
> [   78.772557] qcom,apr 6800000.remoteproc:glink-edge.adsp_apps.-1.-1:
> Adding APR/GPR dev: gprsvc:service:2:1
> 
> root@qemuarm64:/sys/class/remoteproc/remoteproc1#
> 
> 
> 
> 
>>   - The sound card takes 5 seconds to come back. The q6apm GPR service
>>     probes about 0.5 ms after remoteproc reports the DSP up, which is
>>     too early for SPF. SPF drops the command without replying, and
>>     apm_probe() waits out the 5 second command timeout before the card
>>     can bind. If the card binds earlier than that, its shared memory map
>>     times out and the card fails to come up.
>>
>>   - Once the card is back, playback fails:
>>
>>       pcm1681 0-004c: Failed to enable sck: -6
>>
>>     The q6prm clock controller is a child of the q6prm GPR device, so it
>>     is unregistered when the DSP stops. Its consumers stay bound, and
>>     their clk handles are left pointing at clk_nodrv_ops. In addition,
>>     the DSP forgets every clock request and vote when it stops, so
>>     clocks that consumers held prepared across the restart are no
>>     longer running.
>>
>> Patch 1 polls SPF with a short per-command timeout before q6apm
>> registers its component.
>>
>> Patch 2 makes q6dsp-lpass-clocks track prepared clocks, and adds
>> q6dsp_clock_dsp_down()/q6dsp_clock_dsp_up() so the DSP service driver
>> can mark them lost and request them again. On its own, it does not
>> change behaviour.
>>
>> Patch 3 makes q6prm keep the clock controller device across DSP
>> restarts, parented to the remoteproc platform device, and calls the
>> new helpers from its probe and remove functions. No DT or binding
>> changes are needed.
>>
>> Changes for v2:
>> - Rebase on next-20261127
>> - Patch 3: Explain in the commit message why correcting the fw_devlink
>>    supplier of the clock consumers does not help (Srini)
>> - Link to v1: https://lore.kernel.org/all/20261115032027.414953-1-shengchao.guo@oss.qualcomm.com/
>>
>> Shawn Guo (3):
>>    ASoC: qcom: q6apm: Wait for SPF to be ready before registering
>>    ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
>>    ASoC: qcom: q6prm: Keep the clock controller across DSP restarts
>>
>>   sound/soc/qcom/Kconfig                    |   1 +
>>   sound/soc/qcom/qdsp6/q6apm.c              |  50 +++++-
>>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++---
>>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
>>   sound/soc/qcom/qdsp6/q6prm.c              | 190 ++++++++++++++++++++--
>>   5 files changed, 350 insertions(+), 40 deletions(-)
>>
> 

