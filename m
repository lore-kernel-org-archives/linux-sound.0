Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028241;
	b=j+dmAhETPoUoMlTcLijHzAd45TFudXS2Aj/1vpivtwSSrmnsY+aOgNQNuOUlHaaFp0kD
	 ZxEYa/LqPIGARw+ChSaIhvA3tTqD3iV/Txr1Op32rOcBIe/bk6B0NjGUIXWJRkPEXyGcV
	 HqQ82/LvHNAGMDrvtn6UokHxTAUtFMj8p6Cm07pStd9UJSC52aO7lkrC8q/y0F1YDFp2I
	 x8Ve47vLxhbv6WSz4s2z5/sv8NlMRQIM1eZC5Rds1RH914223aNCAb3bBtGGVDq+4Sy9a
	 mIVTF5Ckcb5xwaodrHjl92PnUXa+ILN0hCnM1xyK7t7egoM+089OqO0Bd2GOjA14B+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FARC3ItaaBTrFgnSgCcNdQ8d9CEDAoyI0GS3PPjbLGo=;
	b=VzzS09hImzPAiLkPu7acwRemdvzqN6eZCoPZsLoDf8KzIHWesmC/Yy/VnHDIYYMRbs1z
	 YQOCmNnX2PYt2rdM6M65jm0GPbNSVDkKLC9UFchX0cxPwi4SQrivosBDOAYUZFifN/vvG
	 vHr+oEi6WkTw2wHAPquhogh9WXyDWcP/b7V0rYeIXS9gjAyjsmAMZ3ukDXm6gT2nzyHwP
	 PLV21Sx1RKadqaYl0W+oGiQKWEonDejIyeAZzqvEJOvwpvvtBCnET4OkXfUkrLtw0H28u
	 SlBCNtUrD0DS2eO4UXnCtRiwi7rDtOoXi3IZerh1MJTSq3jvZb5xOGbt/+3kwnUv0Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfBN9Orp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brrfVzUs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB5A606A69E
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB5A606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfBN9Orp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brrfVzUs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7ahiT1461852
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:43:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FARC3ItaaBTrFgnSgCcNdQ8d
	9CEDAoyI0GS3PPjbLGo=; b=YfBN9OrpAGh0hglBQ8C4+xsTkYRN3sS3tQfl8+oX
	MBPi81+aBlzQfp+fAwiwVVnj2ltMf9RHwwTZxVpucHwAOQSxBH3dFW8kC/PfV6eX
	evBpQW2A/cJHSVTgopzDJk7RkVtMPxEhDgqgvvR8Ek/YsSlh7KSrK4ECZg/ws219
	M3lvRxU2LAqzIg3bYUwnMsx6m3CMOciz0+j04qEU0LyQGdnZxbw7g81jjKiN3Oyj
	BwoSDvaDCi3aD+fHUZExBCMjj62dQpBBt2VPjowMinQgmN3Gp6ajKgTufvEB8HBz
	eAgg2sav7p6SvL8CjsEu/WsjvZk4xxa1BVv7k54b3CryPg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfr8h6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:43:58 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386ad819860so3629845eec.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 00:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028238; x=1796633038; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FARC3ItaaBTrFgnSgCcNdQ8d9CEDAoyI0GS3PPjbLGo=;
        b=brrfVzUstGNey4J7jQNRxx0IwR/XyurEJCloO+O/edAzotAHkGfxrKNc5WA2DGA7Sl
         5Wc9JJQ0fKSgceF46mL5vKL45NHkppp02bhIeWNrCnzFbQMZsCHedanMNDbKGfuegVst
         OdmpaMfALE5RvkB8CftR9NGyXWXx2/sDPj4ylxUiGuCtHy4ZQ+NR+KYWxFwZ2f9/viiD
         lrdCVTXSaYE5QCJrAR60rbRZ33Wsy8QzbJXITuW6s81gH5iZV2bgdJN7XpRYhRP1l2mL
         J+C6ZjAoiFUMv7z8NJGZ950LcoZRFawcIQlZ2Yv4tGZGF0ncImgVY142zJDG8pa87vHu
         P3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028238; x=1796633038;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FARC3ItaaBTrFgnSgCcNdQ8d9CEDAoyI0GS3PPjbLGo=;
        b=g1YTt7b/VLRP5tWfX0MeIG7PBLK8GkvLfZpoPjzxdVIwsSH/BhZbiejAhhhcjNXcfo
         gJtsbHT/vUttB17J6koPvxLo0y0+WAsk7Sc7rH2NzshOY6b2Yd8xEQQMFA9lm+N7OTAJ
         F8L3cg5z123ctgB82FLwhiLT6KjCD6CKbixUK/AFa3FR7inpV1Di8A7faf17Tdvq+u9m
         rUbMK1X+M0N8FWx7Scx2DRSX/zrN0tPI5ObqMLITMqRjoa1x7MLzXy8Zkx1b3WpcQV/u
         /awIZ5QbOneK6Z7MG9rTW+sE7kNu8rFgOQV5DyJlLqT6TYua1hu7nRywlci9GraebJYI
         2y1Q==
X-Forwarded-Encrypted: i=1; AL+hErGWqeJtOqsxKB7oNcPidWWh+xdFjcO7nCRL5gzMG29bO5a5l3DqxT/bx+yZ13tRFklF2qQ4WB8bWt5A9Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Zab4kMSjz+LfSaVjguWhoEE5YqlSUW/8qf63rcPZzZ9qsH7ze
	1Cxh1DrzqxXHV3bDGQkemByuH5sqUSSc282M30CYD74kRogbxQQ0yayW0dOqgdB94LbpZUgicMZ
	MbRtTNVXwGCiRZ51sDikthqBpVN8vwRMaWJMSBOv8H1J8EhdaOkstVIFdnmFUjsdA+A==
X-Gm-Gg: AZFdTZc+zG7U7cMdEww4EiPHDkpO3jxX3lC4LY+G7yo/YMJa6Kh7VbtkOmkxbhswiV8
	RZr/J0HItsaUf8XXogzsyAI4OECeKaYm5wTb8I0UPAH3FKq8P9dsLkcfU+j+HYBxpi6/IDcBobL
	nsoMuwF30tkR0mpunHFoQH0Ra0vl9mejZVN8dG9Y7DeihPAUQAt7WlSdzwwlA029o8yTw1jqV/S
	PSsaPXZqBI5pX55TM6jP0/PWoBdccN9FTlXD+7DLwdh+T3w5OwDnWa08Tbp0iyxc/GTxRU8q8Ge
	UAFmPZxFMwapwyW/ryAqCi3KiBa81cp51pPiP3cohwXOLGeINd+qyQzz8c/6+hkZa6yoe2PokqP
	nFcrb1FB5aftZKakxFD8XnEB4MVBXXJprrFdlD6Y98LIvziciClDIbNmO5AC25ld19kaCONqimF
	syHCOLq8gGgd2C0q89
X-Received: by 2002:a05:7300:2290:b0:379:24d9:cb98 with SMTP id 5a478bee46e88-3856925c033mr35980788eec.0.1796028237767;
        Mon, 30 Nov 2026 00:43:57 -0800 (PST)
X-Received: by 2002:a05:7300:2290:b0:379:24d9:cb98 with SMTP id 5a478bee46e88-3856925c033mr35980763eec.0.1796028237272;
        Mon, 30 Nov 2026 00:43:57 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122322024eec.11.2026.11.30.00.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:43:56 -0800 (PST)
Date: Mon, 30 Nov 2026 16:43:51 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        mohammad.rafi.shaik@oss.qualcomm.com,
        bartosz.golaszewski@oss.qualcomm.com,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] ASoC: qcom: audioreach: support multichannel PCM
 formats
Message-ID: <aw03Rzw8n36kNFtQ@QCOM-aGQu4IUr3Y>
References: <20261118151847.2702711-1-zhangfei.gao@oss.qualcomm.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261118151847.2702711-1-zhangfei.gao@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXz2mwJ0Hzdv8h
 upPMgiBtta8zLE16QeKVlHPL9Y+FJJbCXTHw+BzUcTbTYCYWSpWzvCYe6RNND+0fxVBPBqxpCIV
 KJNchojDkNrEVBMD1PG7JNEeu7t0kT4=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d374e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Wirq7ww_2wIBFH4XvEAA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: _a-6vI8WVbL12I4KavUZgOtyIUwZm6om
X-Proofpoint-GUID: _a-6vI8WVbL12I4KavUZgOtyIUwZm6om
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXzHha8MFqQfup
 ZsAjVC8/9J28l9WMntszGqSoJpA4yeAsdBJ060ZLEXdFlEX3tRE7jWFi85AOC+DTstIYjTxRDls
 pmFSEhQGIIDgpsV5O/ThZenCdlTM0mbo1rbL092hTk0Ux3ALRmoWZkhYrTxMVcetzFsuGsSgLto
 6zfEWYVjkgz48Ts7ZRvh5mwTTX8LbZXRtJiDWINfNIiJbvx1nw/06NGuuWHdkKoipsfVJDI3b9b
 KhqTUTXXFgWt/PXOnVVVP4dlJazlazTgUEnvMWisx4BqqvgYHp/T+DyNaMENiD2dHswEb8+vFPp
 oR6LoMNQ35BOP2AiSs5XlfzJ2eO97bUAZEj3R5xjWfLpK6+PTShVD597S0E38ojdyUyiBhFRcYO
 PHxvTm8FMvlNLXOD2LzawPQRjHfO+HvtwYRSQHBMlYot5ai7NMyNp1ZYaayWcclV5SDSHsDLXE6
 LIHQE9iMmz4FXuR+HkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034

On Wed, Nov 18, 2026 at 11:18:47PM +0800, Zhangfei Gao wrote:
> AudioReach currently rejects PCM streams with more than four channels in
> the PCM and shared-memory media format paths.
> 
> This prevents TDM links that expose more channels, such as the 6-channel
> playback path used on SA8797P Ride, from being configured.
> 
> Reuse q6dsp_map_channels() to support multichannel PCM formats and use
> the common PCM channel limit definition.
> 
> Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
> Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
> ---
> 
> v5: Rebased onto sound.git/for-next at fcfcd6db32adbd and resolved the
>     conflict with commit 347e02073b08 ("ASoC: qcom: q6apm-lpass-dais:
>     Reset the codec DMA channel map in hw_params").

It doesn't apply to next-20261127. You might need another rebasing.

Shawn
