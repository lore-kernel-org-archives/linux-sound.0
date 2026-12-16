Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412483;
	b=u/sad9sR7z3mo6qTyvvwdg3R5+ih79RAEs9ltYJvOLhoRFk1axPZy/Q/2/1lD4Z2ySaQ
	 +6nY/2RTkCx1UuUxSM36sEgnmGpn+0dDikmHcrnl7oHAt0Mm/Atv4/pf5N8Blm0dow9J8
	 5VevjP+otxBPBftmeatNe035vJDy0bPfVgXloQ21YWNjb5dCmodAaKrX6CaDxX1cmRcBQ
	 iRWBl9X0nSo/sBEbZ0qDWGEn9clN8Rud2InUjFoWKFBzj2odWZasfwX7FT/LH3LdX2g6u
	 WLbljFDqxc4QJQxiKlHlfMYGtuV8GZ4Xawp432Qf6waCzJSyf2UcvtBeYZvZPqt32Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=;
	b=KkPApEgNb+KVBVPwvbFkMh/xJHu0uuEEAzlq+7/2qdn6hsWmrSp4ZzPNTfNeszYdsI2f
	 1NU8njnombYhYZmLGyS9NMjdjlqSnYk/b29G98pzJiU5HsxHpuc3S42rtEBYeMfurUfv8
	 kXKDsHyyo3qGXUMUhbgxVDk0X26MCXHDG5rgxHrP8OLHPugWJMR8PzHKGFMNRTZXFN7zA
	 TPMKXhXy0Awt8M99h7emGNpPYkHeXPg0YZ8Voc1fPcsXwmFNVV/b98hUFziQFspGir6yy
	 /ZGIjwuXvEcQp7uB7/g8a+LaCNDGa6MmpWTm3L/IHTjmJu3MPPDJJgUUdNvO/1Fp2JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I3zDqYZe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZIDKb49r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E78606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 09:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E78606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I3zDqYZe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZIDKb49r
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BEwV2459281
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 09:14:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=; b=I3zDqYZeoq5kpzn0
	rBFt1HBWwlp8FwIig9gQbFfpDc6+fAwdYkcJB2PetQtl6TDs2KjppUIH3LnQKv4Q
	885CnAHrNwwMaUF2yyQEkjudK2jQF5TgY3Lf/KWPDIooW45P17SUK7S9SyJ3UwkI
	kVHyt19HPckIzizCq3B8NlzySfc5izFrFVKj18mrMHNClwY/Ph+E5SvXz8AdxKPn
	FdjbRxrH7f1YlMfEoESLfiwzD8FbctSr5+8quUp2WwCuieshywcYhtEEnAV/s4N7
	ZuD1b+XnTXOTJ8ougoI3W0EAl40wsOwmGQru4Qhy0M5SKXD0lQXXt605Lnv2Nvov
	4Bn2cw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8v0um-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 09:14:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f3fd180b58so26146845ad.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 01:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797412480; x=1798017280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=;
        b=ZIDKb49r9wxrQVnhO8lhNnfCgTz0CQMPGigioOp9O1Hvtwe/MQbP9pXdAw7uppNRNy
         0X5Fezntw36NVEEt/qpYTIcl/GQJtncatfF//nfZtmLrKpnhw60ZLcY6LdiVobmMlgf0
         BdMh5aAow/JbVeyVVPnfTIQJHTEWoEwTqhOg1gziqwQCbHMmMxHHMnXvyapHN0G/BRN9
         WHzH1chCKuHNtZnrhJPH5165878X+cayMLDpQuapqa+cMOaJlecBdPbiqKSA/4KEx3qJ
         uKG7ZEmHCRCOCWSr4G7YTqB0PAdjsHnv1/SoeBUusnYUYtYWzQoejfBmul40X3In3x5c
         4YJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412480; x=1798017280;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=;
        b=1jiIcfxrDtjW6MGt8nvhUa58vgFLN2sPVolcVDeTuazf2Q89w6YvR0JYpsHybb6yHC
         osJhyMXkWKK8l1VWGanNN8rC/CR4s/iNtvzFOqhO4FuFRKyj31xw+YVaXLpeVpiAzpR2
         QH9x3JDpBVwVjd0TZkvtXyDLcmgciNVQPVWUm6piVb+qt3JP+HXUzBv02sCpb7fSMQfN
         Gtht/QIZuN4nm07mlJUTApH5TDYO1xPMm8ZSsiiJFfWIIxknogvBdyIBv828u03bJxtJ
         b4oO9RzcQrdT0Fk6JYbVUUbne3rdQLnzJ5eGmduM3EZigEXR0/CL4AMGfwCRnsNTP07j
         OUCg==
X-Forwarded-Encrypted: i=1; AL+hErERiuepPOSN22/Crzvbl1EwbrbmL+UfaaSLnHOVOwJEXksAYgvWvVvpy0z9RdA39CZ8tCoL4leYlF8sXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6qUg2CqAYzyv+3D4MxVwCPUZs+tREJktPrS7hHfiie8zwSq+E
	lXf9exqCh3QPJom68Iqw+/y9IsBoBNm0MtsgeLNVZHwLxFa7LsGt0WhyNaBU/4718PMSURxh6rj
	W1HaGMTmERon3rpFYWpz6osatI9PXa6Y3pJA925q/5DjePN0GdcH7y3P/Z7Qm3qedSg==
X-Gm-Gg: AZFdTZdtUtHKqe90jvfnW9fFCNA4naQc9uRJ5BRl9cU5zyUyXCRlt2xnKOHNMwE455g
	VMS0pmFepSU3jrS2aTn47wbIVc9jye7XK9gDlSn1+gvSOZqPCudbHbf54WLXaZsy6zyALrJf0TX
	tV6jEXZBkSqtIRAzGGYj4l8Vuo8+iygovu0oDRU77Ou8JMD7/c0tgvFxaBcjfcLiF9MW9r2goTw
	czRNXc9Gc5gi/Q4Y9fC9meXdbOSblm+WwPhsnOg6CAK31VRQczyM9GiY8fGIyRNV3d0GsX9Gd38
	+Cq+OdppG9Txfx5Fidd6U//TOVKDRrhtmYyvTqknBGqmEhd0/K5dVEFnRaIfW1I3MEPvDhl+Cpl
	tDEShcp57PpEZZk8dWM2d6M8c4WbwyUz2HtgiHwMdS2QNhvgdekBIuKKy6qQgoY3FlbSemY2G37
	jxjWA6G3Dsfhzr
X-Received: by 2002:a17:902:e951:b0:2e9:4175:3077 with SMTP id d9443c01a7336-2f52122d730mr16974845ad.15.1797412480504;
        Wed, 16 Dec 2026 01:14:40 -0800 (PST)
X-Received: by 2002:a17:902:e951:b0:2e9:4175:3077 with SMTP id d9443c01a7336-2f52122d730mr16974555ad.15.1797412479937;
        Wed, 16 Dec 2026 01:14:39 -0800 (PST)
Received: from [10.218.21.189] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm44393205ad.47.2026.12.16.01.14.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:14:39 -0800 (PST)
Message-ID: <41a09053-3409-4cf2-a17e-e5713cdf7afd@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:44:34 +0530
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
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, ajay.nandam@oss.qualcomm.com
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
In-Reply-To: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b225681 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zDu52E-jlhwVyFZf42IA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: _qeSs8e4HU94CK9RDdaQkKF9jw-4zug3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfX9iY7yTqMrctN
 KjnDnPcgwIC1UbNYksqBIfQnP7BrS5VLlcbQuY7qKef+kJ9uUqunBdxh4RJIpBTmCEqYsdD6G8/
 tKjPBcGt+TF/In0OUbb5ZtyImlCCbVY=
X-Proofpoint-ORIG-GUID: _qeSs8e4HU94CK9RDdaQkKF9jw-4zug3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfXyDr2ysTjxyVG
 9xAQ56kz7RO5duOD2DCUvO0Dny5rLnngsy/T8+NnfsyWUW3QohSCqnjyMlpyzW+++wCc6AS8X3H
 RqoQJbp042qnrN3gGWQvlbzzv7djqZhshM80qPClYTH3yJyv3e5WV2A1ONdfPiOG/lJQaLFRgt7
 WaQy7hjL0QSt9iW9JDFodTbHE5nvco9abK7sN5he5BMPozvkLWRrKpJYT6MlWxYkcsUB/urBXFb
 jAbLx8TwWEhJ1L1jR5ZAbg7A/JgiKjDQ17UrnQbAlaWhT185LwwX1CUvx0AoCc+vDPR0TeANlLR
 MxN5wpvU0YoQUATdwPuGvZvmuVUCZ5pFZuaIw7aASshwXZ3srgumTmyUDXIn9LhF/ZP+Xmb3C3i
 X+4SCMXjYbDpYDVaw9HiKlXhl3VAfKkP63JzBsYOLEv+0CNUncxoRtU8hVIA84bifg9RPCTDN4T
 Y3Dv0BYFWc2jY416b+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160036



On 11/30/2026 1:23 PM, Shawn Guo wrote:
> On Qualcomm Nord, audio does not come back after an ADSP restart
> (echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
> two separate problems:
> 
>   - The sound card takes 5 seconds to come back. The q6apm GPR service
>     probes about 0.5 ms after remoteproc reports the DSP up, which is
>     too early for SPF. SPF drops the command without replying, and
>     apm_probe() waits out the 5 second command timeout before the card
>     can bind. If the card binds earlier than that, its shared memory map
>     times out and the card fails to come up.
> 
>   - Once the card is back, playback fails:
> 
>       pcm1681 0-004c: Failed to enable sck: -6
> 
>     The q6prm clock controller is a child of the q6prm GPR device, so it
>     is unregistered when the DSP stops. Its consumers stay bound, and
>     their clk handles are left pointing at clk_nodrv_ops. In addition,
>     the DSP forgets every clock request and vote when it stops, so
>     clocks that consumers held prepared across the restart are no
>     longer running.
> 
> Patch 1 polls SPF with a short per-command timeout before q6apm
> registers its component.
> 
> Patch 2 makes q6dsp-lpass-clocks track prepared clocks, and adds
> q6dsp_clock_dsp_down()/q6dsp_clock_dsp_up() so the DSP service driver
> can mark them lost and request them again. On its own, it does not
> change behaviour.
> 
> Patch 3 makes q6prm keep the clock controller device across DSP
> restarts, parented to the remoteproc platform device, and calls the
> new helpers from its probe and remove functions. No DT or binding
> changes are needed.
> 

Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Validated ADSP restarts on Glymur CRD with the additional SoundWire 
recovery patches and Mohit's GPR callback fix. Playback and capture 
worked after recovery.

SoundWire Recovery Patch : 
https://lore.kernel.org/all/20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com/

Mohit patch has got merged so not mentioning the link here

Thanks
Ajay Kumar Nandam


> Changes for v2:
> - Rebase on next-20261127
> - Patch 3: Explain in the commit message why correcting the fw_devlink
>    supplier of the clock consumers does not help (Srini)
> - Link to v1: https://lore.kernel.org/all/20261115032027.414953-1-shengchao.guo@oss.qualcomm.com/
> 
> Shawn Guo (3):
>    ASoC: qcom: q6apm: Wait for SPF to be ready before registering
>    ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
>    ASoC: qcom: q6prm: Keep the clock controller across DSP restarts
> 
>   sound/soc/qcom/Kconfig                    |   1 +
>   sound/soc/qcom/qdsp6/q6apm.c              |  50 +++++-
>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++---
>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
>   sound/soc/qcom/qdsp6/q6prm.c              | 190 ++++++++++++++++++++--
>   5 files changed, 350 insertions(+), 40 deletions(-)
> 

