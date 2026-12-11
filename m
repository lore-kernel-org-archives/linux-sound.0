Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988114;
	b=MZMJYaIp3glZf/i9sODMRybXXhSi4FfQTLNtHYV8/k4yqCJ0RnuhaKUnPcXYQH0JM2rA
	 Uw31OPBpXcmV3AoH7oAINbB0pK26OK0n32j+JuAnR5F5r0CLTH+tE12Qlcnr3nEhgFsTC
	 0IumkA3Acsmm3qSCLfIfS2F4Ow6RqgAHorrWvPYcFnKyhAagNlp8x+BEFYNJsFQjy+ldb
	 1eYmWCJQMeLBKsR1Cocz/XG60/C+vTED1+8hZESy26iMJkhSKSCkWp0CbtreMYjuP34c4
	 RfQsJbNUWq2DfUh79IKRO6UFqpN5q7uauFIDRPLDdLR4e6/lXwjnC7LsxTz+VynWvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
	b=NeNBhpcK3BZAxvAtbKDi9cNZcujEI+GKWQQrw/7fxwQiUW0tE/yrBoxFZ6zTH/YuUIZz
	 MUgEZxrKL2cVKRtBlPpYJiO0dZvc1eV+vzfpZhwJgf8uH000tEJXgbRHuZn9Na3WUb7zX
	 IXC4hGrglYGh+bi9UpZ3aIogY5AiwS788SfWy//hA+E9aGzo669nq7frbhrQ7Pg81VG/o
	 sSiCeNjPA0zlOOWcDWNtWYwzz/Y1x4jZvhPTmpqWhw1jnE4rN/WOynGsEoLmd7d6DrzYr
	 wi6diFE2ITh9H+PnOVt0MpnJjI9kSSQ4QxSIcesrEUTKwejXVjECvqpjkALzWiX6Tyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouwchxum;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F13606A329
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F13606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouwchxum
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qG6k3115560
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=; b=ecLCgC7cF58s2qCq
	s1NfWDb2AF2VHa5p63iBX8NWEamSKlGG33MYEupnqNLv736LzUjEDhaag0e3u8nA
	uYqLeCjrOAaohY2lQdjuRFfYp5yykmwZWtbaPKaGhtakk0FrkOWulJBNI5T/PYuj
	1E1sR7fXWmxR6AtjGsMRxXkM7RR/SF+bWIqlGapawDKoDzX4lM34vVjJqkn0bEww
	0bwf0+7UNSV6iif83lEmKRvzHlfSzEwdBKfX8VUB940RmeNhsVonN4iI9X4LyJNt
	IGJ/R6vPp9fAUH39ZQ61sDlN8J0BLKIrjyhnSJyDm/3wHKzbUe76qmx3VH6HX4hF
	+Uklyg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjsue-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:21:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso8709641cf.1
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 03:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988112; x=1797592912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=Ouwchxum3GQHcxN1UC6NH1d8IKY521B7yygUgwUONskQp/AhGnKopRCFWiiw5VrnlQ
         sIz1KMbCaxGGA+qwdjGIBCyO0iNu6++DrGCYg0nqSWu2fy2tEiARTvvEoLHiaPmCdgBW
         bJm2UpCeVfXY5q/j/5v2jVvhcALuGf2lVyqJc0ioxeVOTh0u9OIGvJMT4zsqC/w8k2Nq
         AezGfBb7WXtdG8Wuh4pTu+ncAKqnCYvdbFxfvYe3R3P58JNa9EdWxOcvI+2J1avy2G8w
         FdVEBGecq76X0eNP6fCX1CsJnTfwqBCdb9olZaWnuNUHfTysn48aQV1dGmVzUpVNU+g0
         Ucvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988112; x=1797592912;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=WB3IDZWBkhLKbFI642qPl48XrRpwr+DggKdztdTXNM9Wwl/j29kihGvYRe55ynhIt4
         p7h7+96kuBo9L/XK/hiD7Wt5B7wHSSR1GwNd3ez8ZN8ATzgUVexah9Gp5zw8I/TrOAiZ
         Tavzd++wOjKo/O12FQRRn2hhMM65Zo9PrmmPGA8L2ctax0vQkwt7O4c9mQxoYPo6OLgr
         qk7b5p7qr6b7GqsHFSv7LPEMAMbfXPriEzWGum7ai8sukBUPW91RqAhZEI4xf4kVe2BK
         Zs3cC+bf1FH5FjmnqaL0vUVPYIVgXM2JraFTWW5i5eNDxZB628osDZsbgU2uyTNGXebq
         EkgQ==
X-Forwarded-Encrypted: i=1; AL+hErFYMOVGM0D9j7DUNeSWZjYrsZ9Rjkr/FMjOzpRe0R1ITHAL5ETma+mXNZKZAfvc1+eA+6apP6KwKv9NdA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+yWlIybSy87Zbhb7Qtu0s41fsyPNrMqksQ4Gif6DpzUoYv84Pe
	+iwdAXWYIXHcKWck2FQvFzSPwzfPnBU52F2rLIlilcsHBG+xPjMS5HroHll7utVPcKa6n340kis
	OlYXtwbqRPuRQT4BrG2seI7oN+WwLrRRc+/5ObsVGb5CIOqhSd8NzNDMc2nY4cihwXLN4EWrWew
	==
X-Gm-Gg: AZFdTZcmy2A/wQfKi9qTa3Owt27LiMMJYehdW30Mn45zY+zG1Dzpzp23zi3zTzfwi5I
	ZeM33JvhZOtGAd5KER5KGl3/tmCt9P8PyOJUQ+YB+CqLiYEIjl0dZAb/AV2sIOkErHLpjdAyoyJ
	nF7TP3uXH6wvSQeRSBf2K46mHub6OXVvKR/ZmEuZ3XIhe0xL8BuP2wnNKg9vuO+Vbuau/HRbJtf
	34VqEx8qUmk6byMoQ9iw/mk+P849zgfDvF92yup4j/NnjZZGwEGNL2VgljmgxA5EW97e7vatjW1
	xhjGgBuvjbadtoNTUFw8a0DkDUrDgFe+jyvVrBgMMgdsXEWl6OUgX4ZEQ3MsruBK6AOEFmcAa5Q
	gcGmj7MNmlhiCB+S6s07CmhvcR/WYjAk/st5J5fWhL1Qdt3uShsOv7U4HLpM5Dx1nJwSlPpo2PD
	GbZw==
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id d75a77b69052e-55e9d4f3132mr16511481cf.5.1796988112172;
        Fri, 11 Dec 2026 03:21:52 -0800 (PST)
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id d75a77b69052e-55e9d4f3132mr16511251cf.5.1796988111781;
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm5292129f8f.55.2026.12.11.03.21.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Message-ID: <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:21:50 +0000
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
Subject: Re: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
To: William Mantly <william@mantly.vip>
Cc: abelvesa@kernel.org, alsa-devel@alsa-project.org, andersson@kernel.org,
        broonie@kernel.org, conor+dt@kernel.org, corbet@lwn.net,
        devicetree@vger.kernel.org, konradybcio@kernel.org, krzk+dt@kernel.org,
        kuninori.morimoto.gx@renesas.com, lgirdwood@gmail.com,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
        perex@perex.cz, pierre-louis.bossart@linux.dev, rdunlap@infradead.org,
        robh@kernel.org, skhan@linuxfoundation.org, tiwai@suse.com
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261210181618.29458-1-william@mantly.vip>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210181618.29458-1-william@mantly.vip>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfXzDa+xPTt5SZX
 jL3ll1ax/0lAnZqKnVvhIQ3suIpMgeTzLL0vO3dWbbZgU7qpdtdZ2J6+badw24ouu63pgwvG707
 1612q1B1kLwRvMRm3kMqsOibvFCAsRMGfVllIYPu3g/iRE83blyAlX7w874u8EHNY3NYg2f+OlS
 ajBZbqA2v1Ao/KS/JV3rs2BObuT+Jvq6klZDNmMc2qPV4tWozdB1QcVlkvKD6TIW5r/8/YD811O
 A24eCQ7v1hbvUqZsxwrjnie7mXNL9Cdk2oa+LhuuPuFcC+UoKv9O+nRmo+1bKFl68IL6Wp/fc9q
 i3aYgjOkY0n7l84yHmhhrXSlgfj5/ycLbzaamw4MQRlAxM8R2mouhvA0AyqYuPQW4a06RxunZJ0
 8Y0THtTFpOpTjRVKeQdow0gR7V4Rc7S5lp6JKdHqnD1+PYpxNed/zuhN1RRag4IEteB1Ol+zcDZ
 787BvCMeCRtQmkImFcw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX+6DwmmhOfxfp
 /+uj1e6B2GxC9t68oLMme0anlx1f/H7pH0Bqb6PiuA4SxlyXprQlG6NqenrTt2YPTrYPFR8yopi
 Bx0Rcqr9qWcoHZwXnvI104/3STRMjVI=
X-Proofpoint-ORIG-GUID: GoTbtXUH5QmCRVlZo21slhexy3OxGBHt
X-Proofpoint-GUID: GoTbtXUH5QmCRVlZo21slhexy3OxGBHt
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bdcd0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=hoNXsKQCc_rKPoSDKJIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045

On 12/10/26 6:16 PM, William Mantly wrote:
> Hi Srinivas,
> 
Thanks William for reaching out.
> A data point from a retail Glymur machine: ASUS Zenbook A16 (UX3607OA),
> 4x WSA8845 (woofer + tweeter per side), x1e80100 machine driver.
> 
> Without SP, the speaker digital volume limit of 81 (-3 dB) in the machine
> driver is the loudness ceiling. Even with a host-side port of the Windows
> Dolby tuning, the output stays well short of Windows. Raising
> platform_max to 87 gets roughly to Windows level, but needs a software
> bass limiter to avoid low-frequency over-excursion. That's exactly what
> SP should handle properly.
> 
Exactly, I will be spinning a new v6 series hopefully today or early
next week I can test full end-to-end on A16 including the full tplg
changes and share it the details.

--srini
> I'm happy to test the series on this machine, including calibration. Is
> the glymur branch of your linux / audioreach-topology / alsa-ucm-conf
> trees the right base, and does a 4-speaker Glymur retail board need
> anything beyond the CRD DT changes?
> 
> Notes and configs: https://github.com/wmantly/asus-zenbook-a16
> 
> Thanks,
> William

