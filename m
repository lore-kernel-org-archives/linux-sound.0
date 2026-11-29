Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942682;
	b=i7Ahn5xc+ufOyUBjtZtKMqvmd3MXTh/O7/MN6lGtaoVszV3RYXli1K4GfRgF3e1/orrk
	 FEJ87Xsrk63hKVeto14HyLfnjIYLBLPjBPJSyee2dDkXnuFdynzr/wJHvegLHE2fMZWpV
	 XfGIfINV4x8nnWmSC7Ol4eC3EtZQjk6ze85HxG6vaob50LHkfG9UUP73TjOPDt/o/loLs
	 1TcCjh9UcjnvMQ+r4Jb91rkhpuS0MOlCx7f0Dfs6PCNRu73fDJoQkKAOJRRjz6jjs15U3
	 q9jFGdLP+AGoq+Jb4A8I5D2mKMBF9M3ruA3HibGIwbqN1EZCj/9hv5cnriAa22fSh+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942682;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dNvcZFtxiaX3ni35op0Q5lL7thMLJmWR1C34+l0SkQI=;
	b=UN4qJsWiPGAqmgh7ODptl+sr7va/DaJCGi2Q42PX4OLSSm1ghI1pBvOnGX25tH5jqLow
	 md189wyHLP5pL0WUYXDBTSbJPcCzFJw7Ua5d2xiJuc2Sf++0m8K5nMHlOzBsQzUJaEPoB
	 oE2p1rsIFVRmDRN11yQxcrw3SgzjIOQevp+XNNx03ziVk3/aJJsgehIlEu4tk2NZhPRHa
	 oJXlKdvcc2Baigsvr/Ma3txDibY4ovtkgUfbhCPCx/5nyBy8OgPe+mmdpyt0ALQRIeniP
	 Areg6/fBaa8EK6hAUEGouC490kOt9w3Xm+urUX+DoAvb1JLkqEeZdnVmDMTUsEDNYnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHTeZab4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CjvS5Y0M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C65606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 08:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C65606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHTeZab4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CjvS5Y0M
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT80b6H3403744
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 08:58:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dNvcZFtxiaX3ni35op0Q5lL7thMLJmWR1C34+l0SkQI=; b=LHTeZab4bm8Agehs
	G6ljoF/5zNpX+PdERsyRfYADBaw//VMeQFGvPxTmALOdBBbRDhw+8Oz6FfAI1Qbs
	WBhcfNY0To19JJ109r1kfssvN/ZyCVMK8IudKy8rlJkEDaVMw2k7mPv78oak5oip
	filO9IpkqFUZFj6RlQ35xlHrdl5ljJwec4rbSKnxyRQ/tOzUMTdpsEYR9ps85cZh
	nQ7ZgVS0qiGczGYOXiaLzf0Gup3/qQHZPzN78ZGKFsb/36p4wrfrniD5U/TLLHzF
	liqyTEiShlpizxt8Zev3lfolfLKce/jRgwN4Ch5GgENcr9uti8gmmiCrwdygU5k8
	bk25Og==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u2krg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 08:58:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386df943355so2240979eec.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 00:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795942680; x=1796547480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNvcZFtxiaX3ni35op0Q5lL7thMLJmWR1C34+l0SkQI=;
        b=CjvS5Y0MfU88ipnOLZjNlWQn7TiKA2NV8aS8V7iMT69oLYBJr88MXXpAZiaB40+dmY
         4NsETSmjwrj2hhO6NCZdnRqiZk+JGUMvMVBhKoP5sZKPFBy2zj3ddyV3f1upHj2jkHqU
         wgEGGvpPj2ZsbwsD9M6gfSSvp4xrG3kYGb2HYbVqt/5mDCbHZ7b8tFMrssXGUhTIaMhf
         iK0jiS848/O8U2qEqD0PoMzJO9sjCjpCqL9dSOUFxWYui+fi89kk8aEdNeLC16UFNQ2j
         XV+AW/NE63k1ft9d+yykF83aXHCIbWlnJJKFpOvTGAOQgVayBP2r8keYbBgWev601Kax
         H3oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942680; x=1796547480;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNvcZFtxiaX3ni35op0Q5lL7thMLJmWR1C34+l0SkQI=;
        b=FfBVO0zLhSIZD89xnE9oi4Nz0Yw8PYp4lMSB2SvsETBTsILjynkF2NF+BdXYVzOU31
         IYz+Pe0BxnsN7fTvRzzDgECl+LV6jJqyZTDDeXRcH+09FXHx7bVioaXZ5U/4Bq4eZF60
         PSHxt4u8NqLj4Iv+1m1UBhH+Nzn7xnBy0mmFwKqG2wIlNUnPshurRnDEfWe5QT4zhAqE
         80GhFc1UbMWREWpk5Lhvjle19a6qdXDcoFb/sEduPeYE9cCU2oBDLb4jjtpif4M8EuZu
         HQ0mO2p9xmpMtYx+HnMXMcRDBVCQqQj+ug87mfAfYDXaoMOCnCiM5eb2LSKXE9uIFx3c
         gZAw==
X-Gm-Message-State: APuU4Z9rJMXSRCe9Dx2BqEJzNuie0pvOhJGw2W/Y0CCDPzS5yBYhySfr
	sm1Z0y9OQxi1emLOqayKFBOXGu8NJHLAs2rLH0RaGAF8pWDDsOyVrZjC1+oZ7CUY9gzGiaSt8mH
	jQrNjiCfgqfM26OISHMq1cNzfJJTpQ0Bg1g2BXIe+bNUveDrMUpncK6VTDzdQBh+J3Q==
X-Gm-Gg: AZFdTZf3Zqp6JczrUv1UDBgwF+j5SETUQPOo1L+JlAdFxgRte3uosSg29czjy4EKqpi
	Q6tNtH+E8a6odWkmoH5/n6g/tIaFvbK2hcv++DhxfbLe8MyWzQJnMuY1fyJIuFd/Ar8R/gavCcF
	RLmQHnO0orqW9MEA9dm27X4f/+QyZ2AiwCIQL7VVYEbjvxNbI4LbkVU17f6An9U46OrABHFTZGC
	u7+zkXqyJ5RFdRqUURpSvBqHzviv88wmSoPKkT8vTiBbB874nNqC8zdaJ0pLnSxZebFL60u7Iqq
	EnbS98Sz6cDW3l6hp+A+BPidS4aeSZ9X6Ga7MEe2rDbLyPUutESKcN7NGrOq7qbIlw7wHZ4Yoqo
	w4IbwCzQw+TmyyZ4+T7Wko5tBD8YoUJcQw5yC5L32Mnq0R7F/hIS9tKPvS9TIiWu2oyFrbp6XDa
	Xt2w1h
X-Received: by 2002:a05:7022:3f0d:b0:1b5:32d6:6784 with SMTP id a92af1059eb24-1b5525f1012mr29791431c88.20.1795942679824;
        Sun, 29 Nov 2026 00:57:59 -0800 (PST)
X-Received: by 2002:a05:7022:3f0d:b0:1b5:32d6:6784 with SMTP id a92af1059eb24-1b5525f1012mr29791413c88.20.1795942679270;
        Sun, 29 Nov 2026 00:57:59 -0800 (PST)
Received: from [192.168.1.166] ([106.222.231.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm67679406c88.2.2026.11.29.00.57.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 00:57:58 -0800 (PST)
Message-ID: <614f25fb-ad21-4c2b-80e1-7c5f83b4ebbb@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 14:27:54 +0530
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
Subject: Re: [PATCH] soundwire: bus: detect SDCA cascade on peripherals
 reporting class_id 0
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: linux-sound@vger.kernel.org, ckeepax@opensource.cirrus.com,
        linux-kernel@vger.kernel.org
References: <20261128-sdw-sdca-cascade-v1-1-a97540779103@oss.qualcomm.com>
 <f2786136-80b1-47f8-97a0-66beb327f6ef@linux.dev>
Content-Language: en-US
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
In-Reply-To: <f2786136-80b1-47f8-97a0-66beb327f6ef@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzNSBTYWx0ZWRfX60zY/VB8c/mT
 jYDHHE3dVYgiV3RkFh9MlQthW9BrhMmudpvo8jL17SVvVue8xh6L03TSjlx6oHRQzMY/sfaivNu
 Hhy3mVra5eLvmF+vBw8zszWJm0MuhpnZ5GE0uMuaN6uxtYjm0T+MVJpyvySEA2GspXoiSwEV9K3
 i153ppfgLu/33Me34ayQxaPhxT7+r4vFo3DZo2U7ei3CQPGxSqdwV3FnHXsBumQqcVOxuOgvOZY
 Zoi8f18JG2N4GCU8qqFDF+ARuUgdhPDsU+A06/nZySnDy09xfq2kEJkQjGPMzI40FgBCuFeSVvq
 Op4Nrghjd3ZawhrkWTkjT01HI7/cza8/dK7qeLnI54FqGmsACcptxAaiHaZfDXpGIvPFQZVoobp
 pS9bHuwHd7k1CGSbHni+UTGELIpdIO75fidcv4RI0wXXUW2VUWreIgy/MKb8jQDPxKFRhYNlfji
 /pgEVb+o3c5fDPM72xA==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0be919 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZoHCIs2Qhxpyy06sOc1+0g==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=GRXm4R3AjzU_WkPqAgAA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzNSBTYWx0ZWRfX9n0nxfNU58CD
 tf7sOC1HhZAXrP3UzN8WRtTD94D5KGjl/SH+IgH+QWiXR4EDf9wN2uLqZ2KpbG1B+8O3SFt8yxc
 yBqIXgY4ZFFGPywYywkUfjph6B+hckU=
X-Proofpoint-GUID: jepPgUCTLNf0Gt3bHF_3oP5U_oEgzI0o
X-Proofpoint-ORIG-GUID: jepPgUCTLNf0Gt3bHF_3oP5U_oEgzI0o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290035



On 29-11-2026 00:41, Pierre-Louis Bossart wrote:
> On 11/28/26 09:03, Gopi Chandra Sekhar Reddy Kanala wrote:
>> sdw_handle_slave_alerts() only reads DP0_INT, and so can only ever see
>> SDCA_CASCADE, when the peripheral enumerates with a non-zero class_id.
>> That is what the SDCA amendment requires, and it holds for most SDCA
>> peripherals.
>>
>> A peripheral that enumerates with DevId_5 == 0 has its SDCA interrupts
>> left invisible to the bus driver: SDCA_CASCADE is never read, so
>> slave_notify is never set from it, and if the peripheral also masks
>> SCP_INT1.IMPL_DEF there is no other path to it either. Neither
>> handle_nested_irq() nor .interrupt_callback() is ever reached and the
>> SDCA regmap-irq handlers for its Functions never run, so interrupt
>> driven features such as jack detection silently do nothing. WCD9378 is
>> one such peripheral.
>>
>> Fall back to sdca_data.num_functions when class_id is zero. It is
>> already maintained for every SDCA peripheral: the ACPI path fills it in
>> from the DisCo tables, and a peripheral with no DisCo enumeration seeds
>> it from its own .probe, in both cases long before an SDCA interrupt can
>> be unmasked. No new property or quirk is needed, and nothing changes
>> for a peripheral that reports its class_id correctly.
> 
> This would work to cover this very odd corner case.
> 
> Just wondering if it could be improved to only deal with SDCA cascade
> *if* there are actually interrupts reported. the num_functions > 0
> criterion is rather broad, a device such as a simple amplifier could be
> built in such a way that no interrupts are reported, ever. With the
> suggested solution one would read a register for no good reason. It's
> not that bad, but it's not great either.

I don't think the additional check broadens things much in practice. 
Devices with a valid SDCA class_id already read DP0_INT on every alert 
today, regardless of whether any SDCA interrupts are ultimately 
reported. The added num_functions check only affects class_id == 0 
devices, so the corner case you're describing would need to both 
enumerate with class_id == 0 and have no SDCA interrupt sources.

-Gopi

>> Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
>> ---
>> A follow-up ASoC series enabling jack detection on the WCD9378 SDCA
>> codec depends on this at runtime; there is no build dependency and it
>> will be posted separately once this is applied.
>> ---
>>   drivers/soundwire/bus.c | 4 ++--
>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
>> index aeaae5a57c89..4a88b2af7447 100644
>> --- a/drivers/soundwire/bus.c
>> +++ b/drivers/soundwire/bus.c
>> @@ -1693,7 +1693,7 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
>>   		goto io_err;
>>   	}
>>   
>> -	if (slave->id.class_id) {
>> +	if (slave->id.class_id || slave->sdca_data.num_functions) {
>>   		ret = sdw_read_no_pm(slave, SDW_DP0_INT);
>>   		if (ret < 0) {
>>   			dev_err(&slave->dev,
>> @@ -1833,7 +1833,7 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
>>   			goto io_err;
>>   		}
>>   
>> -		if (slave->id.class_id) {
>> +		if (slave->id.class_id || slave->sdca_data.num_functions) {
>>   			ret = sdw_read_no_pm(slave, SDW_DP0_INT);
>>   			if (ret < 0) {
>>   				dev_err(&slave->dev,
>>
>> ---
>> base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
>> change-id: 20261128-sdw-sdca-cascade-8c6ab0089ffb
>>
>> Best regards,
>> --
>> Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
>>
> 

