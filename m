Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168213;
	b=AqGhoqjREv7lYR6bDvyoRGhxZzj0vSA75apZIkBb7cL+2WcvQN9mR+YMIx+LC75kilFR
	 IbIt4V5DXGSp7Amk/8yIuKThNU3A8sUbBHDCLmIECvEWLgm5N12Srg8hkU0U/1cAo2k5B
	 x6lWsJfcvJQJXzjn/6OEnTUU+gqKe818mEBqCIkxfbfSNQj+GyGWOOEC5yto2wdRTXcOw
	 b4nmAONBOlLz2eR5At4vpJgP6Q+SdIjt6Xnf2ieOKLv4ZD9x6qV4c90577q/mKzrmkG57
	 XiPGpFlCP8RrQ43eS86wFNrBv55UE8B+bNdG2Shl3AQyjloozfwunBpdBOIiSYr3bwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aXFedIOowDrC9LajYV37sgSIKjojOD1AZ/uOdUDUv1w=;
	b=zbUGE3I8pZca4FQDxDUzHvnpVaFJHs2yAVXFEIZLMgXjxEEuo1CR91lb05SvF/EU/bvg
	 JBLgQ5B1qsXe+ZtR2HgcNgdPBSQ5dqxlhk6ZJRUYsbLgfHw9zFuJxRTqwGRYQk/yT85Y7
	 PeD9h6kK/AV0U+AxIBfC5GOlze/EKX1VbovzN4tNjoOXdyJm6Qrh6BUBMZ5CXLvasKOgv
	 jOv26uZYueYi1peULJFLVexhC+diWHxAlZN9lXOFts7dCeW3nlEzTEcJ7XMpBay/SWplD
	 /rgcgY/Q0aFI3BGE7w7aU39Ag8h7qI80IMfpyjfB5jnnW5ZB/XvJ4eOco0YJLAJu/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGHOmIQr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OiUy8uvn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D5F606A323
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 23:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D5F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGHOmIQr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OiUy8uvn
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NV04V3134971
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 23:36:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aXFedIOowDrC9LajYV37sgSIKjojOD1AZ/uOdUDUv1w=; b=bGHOmIQrSqjZ9lot
	5NPh/4hO4R8i+EgqZ8UUjlYwBJJUIZiTrbD0QckNEHADaVwqEYYGcjzwV9HuTA9q
	lFw1D8nPFGSkmrvCXmhAYPUDwW1V73zhDct++6pfq5DdtxDo1+8SqOemgv1rodMy
	AUWEWARTdSWFL9zM9dptoJC9VpH1Oom/nQULouwxkNObOtMlNPx/HQB4lfGYrCsi
	i7az6j5eIR6XqiFmS7+jKfHAUXsuxvPBOxAA3MIdUDPPzaFEbmQmha/fhb+Q0wEE
	2XfTXkXsU6jFkhrjHW7TF3G2Upk+RzpGPHRZuFncfVCwBNDnVDwmSCbdBk4kEBbF
	1YDjJw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vhf92-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 23:36:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so2046710485a.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 15:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796168211; x=1796773011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aXFedIOowDrC9LajYV37sgSIKjojOD1AZ/uOdUDUv1w=;
        b=OiUy8uvn1QFQl6MkGGeFKo4U2Z/2naQHznlbYO7QAuKyUcepcTRvlpMK1YJn0qDG6v
         Ch5x/uRrFWjKsM9dEBmoockOA12a2KI2pPKR1zkdbOqUCIY+RQZgfC9jnoCl1dzJ+doQ
         n+oE8sMsnWH/Xl8umo2OrWMflwyQeZ0Qo5p96ZtSX1Ja4nG0s4lMd7ACpVCXFHqD3HHf
         yD+CQFRHkKAWxck3+IBeiQDvrHF9doyhw8JLXTFjenKf9cZrcgE6Xsu8b3Rr5OtbZ0lz
         zPfTyAfsSb+T04PdcbH9GxEQ62TrQEPg4toZtBbqLq4l3oH24zXdV3ryg52WxLgI50d9
         q+EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168211; x=1796773011;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aXFedIOowDrC9LajYV37sgSIKjojOD1AZ/uOdUDUv1w=;
        b=PUXRaCQJ6B10PRdbTEuSZxrdEsW36fTxphr1Qf84BPjKMt2c9DuuYw/aiFVUAVPW7d
         SPBgrA/0jKkfK5Uvd7FOnkmV4bReoB2+2bL7Uh2QMSf/7HM7ew24NF4CvKYZ0jxCFBPN
         WlsS8n6Ad3AGel40v1I4PleyiqqaNZh39EODjNfUkajpfYcZrFNGWya/OqiO3miADNXr
         1KrfaQFwOYWWBn6I+NcqFedlHXFrWtVjcjMBQj9/wd6z71SS3wVAemlPfSdKMnCFNPPV
         8Ak4xSDkUJvY407kDmvGEYDcxsJn6SsuxelFGonEw3/ShgfosldNnEHfZubKxlxnWEoD
         dAoA==
X-Forwarded-Encrypted: i=1; AL+hErH4FMpdqcmpm81eFyvwAtTRV3Uh6MsronbyDoWb2fkEfzUjg0XPWYH3+Hl6tQVAbgi4S4WEFrnL1cDDlw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9+6xO3h5zhw10M5rHCYJgeX+KIqmOQAN73/RHpAYYpwAZnQ7KQ
	OWORoa3Wt9MFKQiMGN7bUoQsItuZEO0dCQBYwBNdaYVEn6Z+meFdd8bnhbXnE2i8qTrl0aX9xI0
	fLqUHeH2KzFqiQP7innGkpkwaxawyY29KpbP2iDmMB1qWkEyAQ6limd962QIaej/O8+bzneg1cw
	==
X-Gm-Gg: AZFdTZdivRg39bSqm8KT1gd/a0VE2j40lSFpNyrcoTwNW5QrklKPpwWjcfVn6PPM4Tn
	Ma6us9tiRxGideXFlDOK6bnp5cArFhX2Znz3voTyZL2hZ1GWRFQSSLjjcbdig36otQ2/KDF575S
	A9VuUL5vOHypY6oHizamkeOIj3oCZ60tLmBaTs8KYRGh7RkvNJiwsnzdvUxeEFoMEosBiZsK8Ra
	MzWRIom9HK8sQ0TMTJMt1+/LngCSTUAKGxPz+Qk66XX8nBTF4HuZo47AIbnxV6eJT7DNiwI/pF9
	HsusyI4Dj+jzz/Xd9wx/OVKb9dqGYDJUIFUKJeIGJXXGc+sg+70P9NNFS1WRr5nSqWmQfmLG+RZ
	ImKXYXj+sAzhXzMm6v/FBMuHblLmFlDcKxX0tJ02bS2kJcMmSAdItDewkYzvw+Re3S4o7YoSmsZ
	By
X-Received: by 2002:a05:620a:2956:b0:949:70ec:7e76 with SMTP id af79cd13be357-949ba80f78dmr6731887485a.1.1796168210497;
        Tue, 01 Dec 2026 15:36:50 -0800 (PST)
X-Received: by 2002:a05:620a:2956:b0:949:70ec:7e76 with SMTP id af79cd13be357-949ba80f78dmr6731882685a.1.1796168209929;
        Tue, 01 Dec 2026 15:36:49 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1926932275e9.4.2026.12.01.15.36.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 15:36:49 -0800 (PST)
Message-ID: <1dbe1208-dd21-42be-a005-f2cf4744e12f@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 23:36:48 +0000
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
Subject: Re: [RFC PATCH 0/2] soundwire: multi-direction stream API
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Sanyog Kale <sanyog.r.kale@intel.com>, Mark Brown <broonie@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
 <15407490-13c6-432a-80f6-ceb8acf5112f@linux.dev>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <15407490-13c6-432a-80f6-ceb8acf5112f@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5NCBTYWx0ZWRfX1zZF9Ic7enDb
 9H8fPbW+k2v6nMSlvRXaeZ5X5sbQKmPgIWmtOt71bz0hGD0G0K+lndUx4neVPX4F5LL74SzsJLf
 c1em2LPAb4nm2uW/MXGZL1o9pnFJv9AYGK39cE0ilg08IG8sgYqsI0eXAGrmsE5FMBKRnn9ZnFm
 5hNFCmzMJVXoHsMWJcWTApU0O14tgdZnudWhNW2pg7TgkkTbezdwQ73AL9Xg8vTOxzuFRiRb1rU
 ZE6/1YMqtOR/jn1q/X/EwgiWScN1WMZMb7hQxm8xxOdPaPqtoJ2d3Fya0y5ggPrXtPDzWhf1YBl
 g5gFh69zKV3vbjFVYeVmM8speZdxU+0yyekwe3yYPF/cV/FowQUruc/jhzT7T0QMrLwmbzKbbKM
 3ATFEndfu2lKbOs5Kn1AgTXoQ+XXhwDk3VSV17YpnuChF9Dc4NNRTnXZMow82NH0NVuC9Gqq+Qx
 0uQsi7KKQ9g+ghGD1Rg==
X-Proofpoint-ORIG-GUID: Npg_Exc3Qns7rZpDZhFC5TQIAAAqiEPL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5NCBTYWx0ZWRfX9zVbInF7Ox0m
 w/gOwPfcBs6z2PZFew88FuIV7k4Z5FsRvwmuUGSvggNn/NWsVH4QIc+fmLP9zCXKyCu18YNdRtC
 qctEzstuykz239gbOm78SKvQRF4D6uw=
X-Proofpoint-GUID: Npg_Exc3Qns7rZpDZhFC5TQIAAAqiEPL
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0f5a13 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=FRUnuQ5PnN9o9O2sSL4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010094

On 12/1/26 4:44 PM, Pierre-Louis Bossart wrote:
> 
> 
> On 11/30/26 11:40 PM, Srinivas Kandagatla wrote:
>> During Speaker Protection patches for Qualcomm SoCs, Pierre suggested
>> that we should add support to multi-direction in sdw_stream.
>>
>> This patchset is to start that discussion on how these apis should look
>> like.
> 
> Thanks for starting this!
> 
>> Some SoundWire codec-codec links drive more than one direction on the
>> same BE and the two directions are coupled on the bus: they share a
>> bring-up sequence and want to fail or succeed together. The first
>> in-tree case is WSA playback plus V/I-sense feedback on the same BE
>> (DSP speaker protection and thermal/excursion feedback).
> 
> Humm, maybe before we start looking further, can you clarify if the
> feedback has the same format as the playback PCM? I vaguely recall that
> some amplifiers use custom formats, e.g. 10bits, for IV sense. The
> resolution doesn't need to be as precise as for PCM, does it?

For dai links with multi-direction flag there is a fixup callback where
we set the format constriants for VI in our speaker protection dai-link.

> 
> I initially thought that we could combine all ports for all
> 'constituents', but if they transport different data formats we do have
> to stick with the rule 'one stream - one data format'.
Not necessarly because the format for codec-to-codec like in this case
is not necessarily same, VI module only supports fixed format.

> 
> The second question is whether the goal is to only deal with the
> direction problem, or if we want a way to 'link' or 'bind' data streams
> that need to be prepared together and later activated together. In that
> case you could simplify the API to 'sdw_multi_stream' and forget about
> the direction?

Its both. That is good idea.

> 
> The feedback in your example does flow in the opposite direction, but
> for companion amps the data comes from the main amp. SDCA also has a
> concept of a DSP-generated 'enhancement' stream that would flow in
> parallel to the main playback stream.
> 
That should not matter I guess, in that case codec-codec without any
multi-direction flag should work.

> One important point is also that the concept of multiple streams is
> 'hidden' below the ASoC dailink level, where I don't think we can work-
> around the direction. This API would only be for low-level data that is
> not exposed to userspace, ever. 
correct.

IOW the Linux drivers would provide
> configuration capability but no PCM devices/DMA support for those
> auxiliary streams.
true.
> 

>> Today callers like sound/soc/qcom/sdw.c hand-roll that: call
>> sdw_prepare_stream() / sdw_enable_stream() per direction, open-code
>> rollback when the second direction fails. The branching lives in
>> every driver that wants a multi-direction codec-codec link.
>>
>> -- DO NOT APPLY THIS PATCH ---
>>
>> This RFC proposes a small first-class object for the concept, so the
>> coupling is expressed in the type rather than left to caller
>> discipline:
>>
>>    struct sdw_multi_direction_stream;
>>
>>    void sdw_multi_direction_stream_init   (struct
>> sdw_multi_direction_stream *md,
>>                                            const char *name);
>>    struct sdw_multi_direction_stream *
>>         sdw_multi_direction_stream_alloc  (const char *name);
>>    void sdw_multi_direction_stream_release(struct
>> sdw_multi_direction_stream *md);
>>    int  sdw_multi_direction_stream_add    (struct
>> sdw_multi_direction_stream *md,
>>                                            struct sdw_stream_runtime
>> *stream);
>>
>>    int sdw_prepare_multi_direction_stream  (struct
>> sdw_multi_direction_stream *md);
>>    int sdw_enable_multi_direction_stream   (struct
>> sdw_multi_direction_stream *md);
>>    int sdw_disable_multi_direction_stream  (struct
>> sdw_multi_direction_stream *md);
>>    int sdw_deprepare_multi_direction_stream(struct
>> sdw_multi_direction_stream *md);
>>
>> A group with one constituent behaves exactly like calling the matching
>> sdw_prepare_stream() / ... directly, so callers can use this
>> unconditionally instead of branching on dai_link->multi_direction_codecs.
>>
>> prepare/enable do all-or-nothing rollback: on failure at step N the
>> earlier streams are torn down in reverse order. disable/deprepare are
>> best-effort (first error returned, all entries walked) so the bus
>> always ends up quiesced.
> 
> sorry, I am confused by the prepare/enable notation. Did you mean that
this notion is exactly same as what we have with single stream.

> all streams are prepared in all-or-nothing manner, and separately that
> the enable is also all-or-nothing? we're not combining prepare and
> enable, are we?
> 
> edit: the patch2 does suggest combining prepare and enable in the same
> routine, that's how I understand
that is how qcom side is implemented i guess, that does not mean that it
has to be done together.

> qcom_snd_sdw_build_multi_direction_stream()
> This isn't how the Intel/AMD implementations work, see sound/soc/
> sdw_utils/soc_sdw_utils.c. There are different callbacks for prepare and
> trigger, not sure how they could ever be combined.
>> sdw_multi_direction_stream_init() exists for callers that want to
>> embed the handle in their own state (dai_link drvdata) and avoid any
>> allocation on the PCM hot path; _alloc() is kept for callers that
>> prefer a heap handle. Both expose the same lifecycle entry points.
>>
>> Patch 2 illustrates the shape at the call site by converting
>> sound/soc/qcom/sdw.c. qcom_snd_sdw_prepare() and _hw_free() lose their
>> hand-rolled rollback and funnel single-direction and multi-direction
>> links through the same code. Patch 2 depends on the WSA
>> speaker-protection series for the multi_direction_codecs dai_link
>> flag; it is included here to validate the API shape and is not
>> intended to land through the SoundWire tree.
>>
>> Open questions
>> --------------
>>
>> 1. Future: coalescing the bank switch.
> 
> I think you mean that all 'constituents' of a multi_stream would start
> at the same time on the same frame boundary?
Yes.
> 
> I wonder how difficult that would be - in theory it's a broadcast write
> command that doesn't depend on the number of ports, directions or
> configuration.
> 
> One could push-back and argue that a single bank switch isn't really
> needed, given the internal delays inside the peripherals and the lower
> resolution of those additional data streams. Another point is that no
> one will have a test rig to check if the synchronous start is actually
> happening.
> 
> Ironically I think the prepare case is more complicated. One could have
> a first pass to configure the bandwidth needs for the regular stream,
> then a second pass for the next constituent. If that requires a clock
> scaling or the use of another data lane this could be interesting to
> unroll.
> 
> At any rate, this is a very interesting extension indeed, thanks again
> for starting this thread.
> 

