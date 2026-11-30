Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025005;
	b=43n1kgY4aPUeQ4XUGMzhm4A9UfSiN8gBnWtoy4n3zxSA9jmJ6+Hqnnt3wrywEq2wLj6Y
	 kOBWQ7cHWwSHP64PD4pP2LvEWw8r2Vi6Wk3kWq/jSqTUdNQRBZTIan/zJuN3kbGhS1eXI
	 M08EEWzf2flNIyCUI35t5phAPKDmnnxeWEz/LWWmD1Qwlbu0jtneu/AsTENEYAemdFfa3
	 pPwoKPEUNMxNc2utexc+6mbAHVYVOwYpIt5vFeSbPXSFhJW7moSqgUx3lIVENLZ5h+/dr
	 DRDsY9gjrugFhAoW/NGO4jxySQEnyv8lXgamvRtRmDaq0MhuVAjVC0WsTSo6EEzK8cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=;
	b=LUHq09hqhuzRx30FZD+TDFvxnhSmtZSXdGXCskJdMyGF2u8xSpfl6U7zEpa1QrRailIS
	 51s6mB2G9ujfGMeUC2qbi/Gg4riw5oRI6WGiP8zfz+SDY4km+/ni8k3Noa96XX34fzAc9
	 FxF2wZw6H0c/RXf2jjzH4zFdc2gfXD6JBiXyT9t0POa9uRKz0+5hWbQK4I3jUVNtbxYun
	 CyGD/Xvey3a7DrYBEzHpLCPw2j2/XUiJBsD+O/F2lZG8litjCmYGcPyToqEGZrUkwwWG5
	 EQM+SFo3Lzvlzgq5ehfNyVsOEgyPWwTFMfjvTeCdPMIM2ESJbHur98qrf+tLkxeFrLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QFwiFVw2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YGcmxeB6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D81606A325
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D81606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QFwiFVw2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YGcmxeB6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Gvbk787724
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=; b=QFwiFVw27RgxfbIi
	9LxU+y8TfgRazcv5Dh30I0x5AqnlJPiCWcvj6vV1R/x32li8rut9AvBpD53tOjiF
	SfQrboOQ6O5gVoGleSnGX/+21SWYsI+JLZ85KHBWoc7vxfpxgI0dFTP0/CUxaaie
	LXtzy1hGGmMuJQo6ryEUn1R8ONKTarRy7OIJb3ddGR0xWnHJQ24EYo4b5ZgZ3TJL
	QCzbuI20JS3pTDG2/iABHv5QOY5AwL9jU5Aw2hpB6W6iw/JpvkN8xGbwy1CDioKq
	hIHKTkyvs9wICfhcPirM4w7IWh0JkbmCG7l2JVzfVJqwOjc1fZV1ri31fhDwoEQV
	YOY+DA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89d32c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:50:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94965dfec53so89524185a.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 23:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796025002; x=1796629802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=;
        b=YGcmxeB64nCOwvliKUHjfRIq/8g5gOZ26+uJpluu7vyT/0Qkw9HyDJzc3UXDZ26AtR
         j6cTG0lMxNJKQtdsU7HiKHA7AngzYEegMKa3VE/DY8/Fg3Q11lUgf4E0u+/qfh2pE9d6
         GDVv/2SEyVYhULpePx8rAQKvdnLuWsntw53IKS3FUAyIXtHUmDH2jXYIAEoed0idXwJg
         2W3l8/VyY4DcwV5vTER01pkc05XiiLXMCvlT8EdBVz+lFTASpcNjLzzd1sSwrgYK5diM
         2HuxP0L9usTV3qX2xm4H2h5TeAevC+gYzx7lXEWzg5H3C8p7rJ+020jQC49ZMfrEgtPJ
         YFlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025002; x=1796629802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=;
        b=ek0iyFCaaj15iAxnZYm/BC+/EwaBgs4CnWuvhn/EzRv1gme3pnyiwpbhKtQ4Pg+vdG
         O4PP4fMnFwfsMObxT4UNpLcyS7nVTidCvArZNeMPIHiwjWezoysAScBKIZWhs2jmojN3
         Ougiw96WSxfcPj8llw5+AgcAtL5YcmBOGRxx2LvJGYEge4SZzaeH6UFeonleFeVZw2Nu
         1KRuddWQBjs9s+oI5lSSmJjcapgUVsd2xCpbGLsCodSjadHWkTB1ImMk9tdXZmyYjLXA
         RbCCFCVylYvyQc1GUogOxcSpqgJyURafBffXhp6F7+ufwyoXa3espUon5v18cMU+j8I4
         DipQ==
X-Forwarded-Encrypted: i=1; AL+hErGAlsTK8V8UXdbhJaX+AWJIZu+CRxAJ6LYnYPHUEyRvvE22cnzcD0pHNwr6AhalD6m7j7UgkFeFUhk4FA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/v8upjx22NmJFSy520R0l8g4QiA86KocSjNlCfkj9hvk6ZgdQt
	9XsOURoWFtraRRx1FMuqcYMPbzqtKc44HPAaN9+brHno7bZyySSF50lX8ZIdh/QLyrNKRMTFaKF
	/9FLPpVoRX8jf9Q4h8nh4+rkCFJnB8LEWJ1nbx9J/nupvfn+pLJ8PsBhcLweslY7INQ==
X-Gm-Gg: AZFdTZccjtfZtKwYWyFPf5iDKgYu+b1Ld3Toqcf+tmXJi/3He+dsCEBUq6k9cWxzAkA
	iVHBUftp1MZ2OxA3X2GTShrlPEKO+vA43tF1YfZd37NaxP89tTsHIBEqxyNYO44i/QMoboRPD8I
	PyorUDeYv9aaG3BuWrYdFHTsG358Dmk5xc94b9bBShiLSpp1jqq32MW+MWxTelIQeztxhxKdJwA
	nffDgt60e400wUs16+X/NR4SGxPjfeCSAwx4Tg39keKw3iPfkPNl4hgy45xfiPHHOwGFQhDPSKk
	tIFIfHsCYLIft/MQs8I2c11lPC3kA6eW3ljtu7H0Aa502soXvUNe6xGqh91xSPzSBIPXm6w65fK
	TGd86veHU6eABVmcPdBFdxTfDPdDQnMcFMdhmDzNDVRUsTUkprlIoxXYZCWUW3Sr/1MUlrhQ=
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr5962260185a.4.1796025002520;
        Sun, 29 Nov 2026 23:50:02 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr5962256885a.4.1796025001984;
        Sun, 29 Nov 2026 23:50:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1116011166b.62.2026.11.29.23.49.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:50:01 -0800 (PST)
Message-ID: <161e50e1-64f2-4af4-a24a-32df539e0908@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 08:49:59 +0100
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
Subject: Re: [PATCH v3 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in
 q6asm playback
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129011802.1025539-1-vlwwwwww@gmail.com>
 <20261129092028.239529-1-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129092028.239529-1-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Wpt2Ct35nOX3_Gm8kbfosRd3zsXtJJoe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfX7K1NPFU9Mxn6
 nWcOQRXc8IdM1ntC2xO8gsMBjmU9JnEqZfbMkPus2yB8mXipk9latS3Ys5N8UJq2yjlfKwvJnGc
 E51TNlvIFgZyjJhcpjAHJHVxeaFsQOo=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d2aab cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Lc5amvE8v9ijWei5-IEA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfX7xRHFxHscNyT
 XnG3LA7EqDBN5LSik94/pImNMhKHcigcCtD9KQIMxDEFTAFpDo1G++wEqt9n4443JYFL2V8UB9f
 hTI7XVFKlqF42x0b+gBa6VFhvvn6I/LOqkVu3gXFo70qArIMN063J4wf3mBWiR0e7yHgbcYk0uG
 jMXpnMOONo7mvv+HZq/oNxKF9vXME1NGEQaQKNQNKCXH4rU7jGEzgY9NVRIEQA1tzeW+BP0b060
 chrfHSK5b0weVEUs1PPYXx8nIMKtDABDVcM6XYrSeCgGD4bux+fA/bId28UcG750FV4XEHZiORC
 hELsk7c53pnLhklxD+QjZncGU4vbyTsg4jxclrcEfxSKMCbh8CA3FYl0D7I4cu1f/YSAreOB7RG
 AMEzkOIZmiFxkjdTi4LmwUgUY365SffgyEqha52kovFMorWAC6r8EbkrYHAgcaxPFQtUMLV4PVG
 zRe6t4xvKB8hyI3/Pkg==
X-Proofpoint-GUID: Wpt2Ct35nOX3_Gm8kbfosRd3zsXtJJoe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300030

On 11/29/26 10:20 AM, Vladimir Bely wrote:
> On SoCs with a small SMD FIFO (such as MSM8916), a playback burst in
> q6asm_dai_ack() can fill the FIFO so rpmsg_trysend() returns -EAGAIN.
> Today q6asm_write_async() still advances port->dsp_buf on that failed
> send, and q6asm_dai_ack() fails the write with -EAGAIN.
> 
> Patch 1 keeps port->dsp_buf unchanged when apr_send_pkt() fails and
> protects port->buf teardown under ac->lock.  Patch 2 defers queuing
> until trigger start, stops cleanly on -EAGAIN, and retries on
> CMD_RUN_DONE and DATA_WRITE_DONE under the PCM stream lock while the
> stream is running.
> 
> Changes in v3 (addressing Sashiko AI review):
> - Patch 1: fix Fixes: trailer subjects and add Fixes: fdbb53d318aa.
> - Patch 2:
>   - Defer playback queuing in q6asm_dai_ack() until
>     snd_pcm_running(substream) and queue after q6asm_run_nowait() in
>     q6asm_dai_trigger() (with CMD_RUN_DONE retry) so a full SMD FIFO
>     before start cannot fail SNDRV_PCM_TRIGGER_START with -EAGAIN.
>   - Combine snd_pcm_period_elapsed_under_stream_lock() and
>     q6asm_dai_queue_playback() under a single pcm_stream_lock_irqsave.
>   - Fix the Fixes: trailer subject.

Friendly note: Please don't send new versions of a patchset in reply
to the previous ones, that confuses people and tooling. Please also
limit the frequency (1 a day is a good rule of thumb), as all the
maintainers are under a flurry of emails anyway

Konrad
