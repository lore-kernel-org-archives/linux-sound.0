Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422840;
	b=jZJLskColRzKWbifjvPIWcyQyLUaOqdlRv0/eGFRkBXd1D1Gm15oSNlEuVxSTAUIL8Qi
	 VAwwmm0tD8VNKMjhVAeYARfL3k+4l+2e6Swv10GdJFKqocabJ/St345ftE19c1neU+rgp
	 t1f6n0ToM/XKjvVt+L2uUWrRhycJ30AiQZFYnFW+2PmzZWtdlshf9B66M5N8wkvts9yj7
	 cECrbUGiZnMngyw5UbPr2g+Hadp61MYDsedNg3hfD2toSLVZqKM5W+W0qyX1EZF91xfhY
	 /j5WVSqsWVFfS48OGI7O6WLpWH2qGTREgDjboOe81TWVwXb6Jx2JWA66qIr/7m4uCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KPbEGKztRS6aLo25B/Ls9/67gc/IEAzRD3f+0Sy6XSg=;
	b=K8aLvkB5zWtEiRAKdW/fgC+f2YyK6psIk/U2WvpJKG/qotBc25BwC91QWtXG44p5GKP5
	 91pFAz0FnC0tM2s1lK8IEmh2MJM4mkqlRUC1tOamuR1A8z1W0bNbULgJCYCpQvzlI4AAv
	 46ZXZ4VKLK6yKYPMaGpOaMM+wVNFeBenU1t/RE+Deja2Gm33hKOE6c6m1UQss2LNzj8C1
	 fQfLSKhvPxOuPyAvWZP/jtwahTjA94tiJaH6FYkfycMqIiviyDvaW3yuF9ovUInFH2r7N
	 v8eSKH44KfSEgUQu/zT4Gf0iy6A1vJna3SG3Etuf2SlooTbAuVIRcz8S2SNpHpFBzfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK7oCupJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d66s4BNu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D8B606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D8B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK7oCupJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d66s4BNu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGr5258823
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:07:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KPbEGKztRS6aLo25B/Ls9/67gc/IEAzRD3f+0Sy6XSg=; b=FK7oCupJC3CMTf32
	32OyHX9QhhoZTwMPVR1vDoRB4hdTPX+yMeplz7dumLg5fzS/sskfTWe3eui65Q2m
	ZQJ0y3HikMalTb8zmtyvw5GsB4StFlfnyNPuwFno0VXg+sValuXBaeZEkmeAUKCC
	piVYF28b7PXR3xjG59ZLKUUNcZEBDF1qIl9uushwQ7e0iqkEg2+6ecAQkKjn7RO/
	4v0HRjm4ak89Rr9dPRK3aEqACHrufW0/YfM105dBuuAM76I67LHdiYI/KiN0Qatp
	FTu5q2pLCNV3q8oaAso84L6aOb8BY8TnIZWVyM3t/sEJCDhrNPbTKID6FH5l+6lD
	4CZvGg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gmek-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:07:18 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1210f6638so148257e0c.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422838; x=1798027638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KPbEGKztRS6aLo25B/Ls9/67gc/IEAzRD3f+0Sy6XSg=;
        b=d66s4BNulQZcqR42Pk8QQiuwApGViPKrXEOiRbUFkkY5TauoBN99O7bOIPt2qS1j3w
         Wdr/N3cDxl9wbz+tn/CrpIPOgKdUhKMZqro/mFIj2Mx+LQdYf/If6Xed9RCFAU30dy+y
         UnuJJHDozysqP24Dn12p08FgL78UgkZ+gzAIloO2rvH9L43Cud8ixmeXEBTjDbDxpME/
         1KuarctLokVCPlJRejtMCsl+e/I8PfKFbcJ+1YGYHnYFkYkjdblHTy+jkGDTZqqKB1e8
         maEXQDANUxdHM4guRbCJTs2E7LEjiRFjfi6R0rl2STKUkdp5+fwigLZJ3VL0Zf7pMJX6
         TpGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422838; x=1798027638;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPbEGKztRS6aLo25B/Ls9/67gc/IEAzRD3f+0Sy6XSg=;
        b=gudQAkuWcmk9k3cC2/32SWSQAiV2sigWB6eMdNcM0hwF8vTaTalv86jVAJySss9Aox
         lmXNf5oy9eH12IO0r4gYUeMVJE8xiPde1s6SgB3qTOiOxf73CBaLT9wz9Fp64Q8uNRZU
         Qcmu7AQEcEUuydPd+zmMBC1HU2SMDqQ2EK8MITwZ1MSCNOzq9d82Tqmh/DfaXXtLjTTt
         hLocCmZJ+pbneS01oIy1S4i54ajFfUK/BLHm1SrKdZz7u3HQHRmK1E7d8zu1mNaYMTYE
         ua2nqRKynNzQfh3k8ETPZIHK3MWyN8Le2pT9d1s0Jg/Y2d12/iJEvSN7f3nPcHt7QuoO
         wjHw==
X-Gm-Message-State: AB4q+uFNYaueA3b4lqP42nW9KhzpZFdTA6YpcJDY6T8RZo6LqkuYXQ2V
	VsE8nzLg5QKpVyFHuSbyf/kceqL+c/hB7N47VSbhgS58QO5SwPOAaDdXKI2NfmyNmJDV3T6LKCL
	vxSbN0d6v5y4+nkyTRejBxlPjgI9LLLFkaiibsniUSrAXC70k0tqfOO9mOopRql8tB5meKTu9zw
	==
X-Gm-Gg: AZFdTZfYZY7L18AHeY4aacron0l48UnGyOn4Qy6Pu9CN8cusnWRQ683HMKkVeYquC9W
	7dHuOe7e4GZEcdqQ/8BjMdRhuy0a9HSifIrjc2ERZBjmmtOs1feiXw+8QoviNvjfhrnFgI4YDym
	DTsfqh1eanecwBztuHwMcyIvkDC2tpMpjhKolHkESZhtSPAGtf4hhpAmOgpfvGLbS35R/vlczPI
	mPKkjlS6bPXsQQesHBQEtz5kzGuiZIhwruAwkN7BPnzVPTdpYqjjz2NBcfVSDaqE/hZtOI5xr2i
	XdVKx9fzkWozfwBY+tAYPvyjURzGX+vrPehBzNlSLj7FYNzcbuQsZERQHFDfcIjQtcPXhmnV+9T
	1T19vrxR0d/AY+Ec9l9KuEAf5kgrbPxG3i8hafSlGW5qMPCyShbCXw5vhUVl9nXMPa9gJyYnMyY
	6IO3X3XA==
X-Received: by 2002:a05:6102:a19b:20b0:7db:38e3:e019 with SMTP id ada2fe7eead31-7dbcfe72f8dmr908279137.1.1797422837826;
        Wed, 16 Dec 2026 04:07:17 -0800 (PST)
X-Received: by 2002:a05:6102:a19b:20b0:7db:38e3:e019 with SMTP id ada2fe7eead31-7dbcfe72f8dmr908256137.1.1797422837352;
        Wed, 16 Dec 2026 04:07:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm1727152a12.4.2026.12.16.04.07.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:07:16 -0800 (PST)
Message-ID: <058a833a-4fde-4299-9287-d8b2fbf688fc@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:07:13 +0100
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
Subject: Re: [PATCH 1/2] soundwire: qcom: serialize the accesses to the WCD
 AHB bridge
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
 <20261216-swr-qcom-clock-stop-v1-1-7ce09519540e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-swr-qcom-clock-stop-v1-1-7ce09519540e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 0_UecWF0rrAt51Hc61UsktWqoszPsE_b
X-Proofpoint-GUID: 0_UecWF0rrAt51Hc61UsktWqoszPsE_b
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b227ef6 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=2fRGzseHWAjggkbfr34A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfXz6EbVF01A9uG
 DC29GZyQAUEU66IyT340nBcBS7vCT93PV6ILD2YFLpu6eI46R8koIE1cJcUfQDX6kFdc3B1JvlA
 GwXS0VI4T8ubtLdGlRmTorVfJ34iOG4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX5QTEMxlos069
 IBsSX1A9/2mz+03DS0LXeYFDScwSoL1Mk0ullWFYXpcARM39fWh/UUHh+Qe2VrE6LNtghMhEtxM
 r1XttirsmFBiYGvayh3Kumz+c27TvoXOWaDAqz0hzZC57zHQq2alk1hbgRoMgSNcEPZ5r5iE+m5
 fg5hVxS1GTkAYWXwl+No3ZIC4AVppgmGBOzLwL4QB/l2yn4rHMuFE3RzZ2ZLuu3gPpAIox1Kaze
 jxHyTOeLgSDUW6wx15cBKcJXZeIUktnImm/Ovq8IXkv8mvu/OABkk5+U/9bUX0+/v9FFfTYFswG
 FYrdsCagSE7P9/Re91QsxfSispXE7+dFP5w46Z0xcpC+fPVPmKkWEPjV47iqFeOpBGRhzVEgavY
 kX5s6F64cyVk/YYDZli1j3ECbuEE5mWjaNBhHC8al4CO1l5E5qWefQdtiCB21Nzg1JmCsx3UF1R
 qeNlPukv+yVXNut2HWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On 12/16/26 12:56 PM, Dmitry Baryshkov wrote:
> On RB3 the enumeration of the WCD934x SoundWire bus at times reads a
> device ID with half of it zeroed, such as 0x120217200000 instead of
> 0x120217201000, and adds a device that doesn't exist.
> 
> The registers of a controller in a WCD codec are reached through the
> codec's AHB bridge: a read writes the address of the register and then
> reads the data, and a write sets the data and then the address. The
> interrupt thread and SoundWire transfers from other threads use the
> bridge at the same time, so another access can come between the two
> steps, and the read returns the data of another register or the write
> goes to the wrong one.
> 
> Hold a lock over each access to the bridge.
> 
> Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

frankenbugs..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
