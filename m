Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328212;
	b=h+Kv0udEVPD0t8ZHJVzC/Jk/TU2BCkCWbLL3HbM5Fuoc1GBI8aCI98BnUPNswCHrDf+X
	 hQ1C4t37GeKgLPlsb4dSz19Mq3FaRgX2mpZzz5zBeUhw2tzdUutZzFK7kYSU0rRAa20Ur
	 IUiacrfixZy/KNHku9qTtCRX++o4GP7x9ZALjKc6A8/s3yW5A0nguEpp0C/tKC9ydnBfh
	 wBNLU377jfFLkBxFvvlZu2GlbGNadfmYJSfQRC1jhSYkzzh2dC0K0K/+OJXAVS9YjQM0Z
	 yPSf4GwCJh1SlxZV1Xkf97aRpVlZmoffTb2VmBHegmVGXlxyg3c58KQshbHQVbfb7Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=beWQ6UqAl7w3RTGq66PgMDiuh9uY28dkSZtK0zZQwXQ=;
	b=w6BHxSJaaD949jgF6uMhmNXmyGQa/DnU5C/dgJXSDeCLR4opzqoxRJ5DCpqmp7jBRDKY
	 EfvyE4NCXSqb/6CJ5quilZJOG8RFtW+Yx81TS1OeU3WdpL9C+vaNpAj/6MNkNuj1BqCIZ
	 wLZ/sogAhegKe07EnSlTd8DblZ4vgrbUTCTXnbkCZFPfJHyOWlzewuYRGjlslKGZpJfxL
	 6cV5EOWeLowrT8UOESUDIa0YNmdKumQ9vHOp+0OC7xDOQc2yphTUjrve3qRMdOelwg8yu
	 e16Vc4nMVkBkFgurNh2jOwOnPWZsb85Wa1tZmqcrUHmW3kDokLzs2TF6vMBui7LaQmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="i/B+q50T";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EOto+Xcz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8D4606A689
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 09:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8D4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i/B+q50T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EOto+Xcz
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7ckex3917482
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 09:50:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	beWQ6UqAl7w3RTGq66PgMDiuh9uY28dkSZtK0zZQwXQ=; b=i/B+q50TTXjl33dH
	AEnx/7BkWe5pDSeHm4pDbbgP6SYSrIVUmMseMM2kmwaUZWHpLKeffeFTNtywD3Dt
	0RMAQh9/Hl+LS/UwVDTJInAv2P86Euio3R/lk5LK8IlrjyeKfE+7T/A7mpqbr7HE
	8451zF/vcrinfTlAZpNSuA9fElUnepLwkY5632IfRaocBAMZO8YddEZWhwYHVmqv
	Lq8KqoOoMvTnqKlAm/vAg4SAtLt9MHzRFHY02Erl/FrGx7vUdTGveZ3OoXOYoe+T
	iukdPMkcuQsx/3kN1ldNIcS7RN6GpZovhwt9Qae52lXE9FEeOnrTE39Zo1p/NvCT
	KkuGQQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrm1m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 09:50:10 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so736361cf.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 01:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328210; x=1797933010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=beWQ6UqAl7w3RTGq66PgMDiuh9uY28dkSZtK0zZQwXQ=;
        b=EOto+XczoBa6rF5GU8IM5OeR4CvNxl9/zWSIpZPB7nBR3j8ecWSWMdPm26M6K2pSk8
         maMLlx5AqcDafQ1eUqimviWeZ0I2Txlxe69etND/YHtqu9RlNb9KqLroyTc0tzTMK5Ih
         6eBgnHIvR0OGRgo4xSKp+/HLx8i9ljzEBE/Nral+rvBCSepcQeb6GKyZ0UThwNi2i65R
         JLkY8EvMfOrgQ3FlVeLS/Wt56YJLimdVQXQTv1nC0Ralv8aFVq0pI08D08Ix+w+RmsL0
         xxeduN9ga+iGixtVzIKKRVKCEFAiHaSsJ3Rbp2ecdNguxE/ryWQab8t1AzxLDV/OirAD
         qxWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328210; x=1797933010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=beWQ6UqAl7w3RTGq66PgMDiuh9uY28dkSZtK0zZQwXQ=;
        b=g17/GnbtIjn6CYXJrMOHAlYgSHNe325OBnDk6we34ldgHnyZXglI2p5pI5LRo9NSxK
         kFcIUQnKCZo0QtXpk7ndN6WoZj3idey3hmdCiUsgpdVi9anTQLtIHuY2bpBoiYAp996J
         RfI6KA1OJ1AWYltZm8zbl1235PelLW9cBOO5IbASCV12LZ+xjdqELvjYNKcyLD+ckXKS
         SkcFcKwww6kZI4hu+dtcrtJYAu+bzLTLmHZSQfS/WZ54/bEWp085Du3R39tO+1cegB7j
         PbK3Hoee+3Zy9odJC3gNrPPNjOnFl13fI0xhy3gz9DcOigRGRdxtN0opHHsvIBQUnZbM
         WzWA==
X-Forwarded-Encrypted: i=1; AL+hErFsfRHAvL/1r/WqYtLM8P0T2acALZx8iUiWdNYRZziVlustrnbSyHHWsbZYg7m7rlrmpFGhjU+Z3SuA7g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/h57uaOQNgJQfp/+eNIb6tf+QPrXeGhz/qK4ySRkWowZOebX2S
	z8D7JVpwS1OsW5H1fQUv6ua6pEjXyrMoFlA6ZY2Py0cJWNIbvPJ7EbeNiyiQZakKvSFtclTD8+a
	fyahUuyA5/k9s0Ci9OK99AITvuTqi1jcq/89sydc8nkjpbTYIwxezLugvTgoTpB0Wvg==
X-Gm-Gg: AZFdTZfw2zzyNGoSiv6a7xebrojgs1/posgb4Oj/co3nivu/bbF2S3Ao1fX7U1YbP26
	/qny33HtmEDKuuKvA++uu4KF8GGeVb+JaKq0il/2dw21jDQV4cT28GWjpu12b85W8/83j0t52E/
	UoFt8Ns9i2jnyeNngFnYmtiwzNtzCwwxfuRDYK6vguzg84I7Vp8yQVzsPZfyst/noVtlKGb3ik9
	dZ8DAPaJIohwELNV4496ulnMSSSGHM7zm7w5f+JAl8y5s98k8iQ4n5pJ02hVQ3pygdDtUc+UpOt
	IHeZQMM3wkNJrcUqDZUoQx1Ji3w99RKJxShcUFhOXwsUhV25NgoeyqaO5Bl9Bj9vMX/VhGv6baJ
	roLCPBtq898GonVVcGkJSkM7HMrpV3wP46c2OqySFkqnoB89azuWFreGpmxLTSsPns2r8oJo=
X-Received: by 2002:a05:622b:5a:20b0:55d:36b1:9291 with SMTP id d75a77b69052e-5602ffcfeb8mr29905311cf.0.1797328209612;
        Tue, 15 Dec 2026 01:50:09 -0800 (PST)
X-Received: by 2002:a05:622b:5a:20b0:55d:36b1:9291 with SMTP id d75a77b69052e-5602ffcfeb8mr29905011cf.0.1797328208926;
        Tue, 15 Dec 2026 01:50:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee14sm37831166b.34.2026.12.15.01.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:50:08 -0800 (PST)
Message-ID: <0e3610e3-7070-4ca9-a30d-9b767ccbf682@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:50:06 +0100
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
Subject: Re: [PATCH v2] soundwire: qcom: dispose IRQ mappings on controller
 unbind
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
References: <20261214-b4-sdw-qcom-irqmap-v2-1-e536d60c78db@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-b4-sdw-qcom-irqmap-v2-1-e536d60c78db@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YWWX3S_VFb-ONVoGzm-c8oc3NIRPZDac
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX+/Y3ZZYjDial
 hlaMwhXUhApZupZ4NZxMCnlJx8JelsV/annGCjOCJqy8IHAWwnwSPEk18Y6JKK965XotgBgRvui
 rJtuGceaSgw0uBY7FF5LgroBuGT76go=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b210d52 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=rLnBtw0eqGdoSu27Of0A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX8+KvUEQe6uvi
 0GityO+e+5Ko5zg/nXbxzfKCFpVKb6vqg4rwNT6OOZXduOuCg9StUJOkKmiD6EomiBaUMSEtOwN
 sBJGxEIKe03LSy/QawSxtxUKOMT31GWALxOBcE8woxHAVcUf9qbE4X4Y+ZJKI04wu7Ggy5TmE2K
 BoJ1ZMGWRnA/UjMDzNr0ZOEcdDKZkKEvnGQaKgbNapNBfv0uh1kXtgDErXO80ssSPRsk2GSCOe1
 dd5B4lhheulAqS5YgaKFlNNp4pKmPrrAa7EkRh1PdYr3uoLHSeGco/53/psE8L9XXnFaoNZqi1+
 dMO7avMpkwOIk29uPYtWqrX5adxIJIkaQnYmRBQZMkRwme97ox/n07raftDNydhvcnzt0M+z5al
 abY0OsI0RcEvth+3JXz6lfMT2GWwbhdMvqS/deCpY8mP6dFCizLPLFOWT7eQCkwytJ9Na5ifAsZ
 3mSNdHwhkpMQL+ttQ6Q==
X-Proofpoint-ORIG-GUID: YWWX3S_VFb-ONVoGzm-c8oc3NIRPZDac
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

On 12/14/26 12:27 PM, Ajay Kumar Nandam wrote:
> of_irq_get() creates an irqdomain mapping that persists until it is
> explicitly disposed; devm_request_threaded_irq() only manages the
> interrupt handler, not that mapping.
> 
> During an ADSP restart, repeated controller remove/probe cycles leave
> mappings from earlier controller instances behind, on both the
> primary and wake IRQs.
> 
> Add a devm_add_action_or_reset() disposal action right after each
> successful of_irq_get(), so a later probe failure or a normal
> remove() disposes the mapping exactly once. This mirrors how the
> SoundWire IRQ helper already releases a peripheral's mapping in
> sdw_irq_dispose_mapping().
> 
> Also reject a 0 return from the primary of_irq_get(): of_irq_get()
> returns irq_create_of_mapping(), which yields 0 when no mapping could
> be created, and the code was treating that as a valid IRQ.
> 
> Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
> Fixes: 04d46a7b3837 ("soundwire: qcom: add in-band wake up interrupt support")
> Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
> ---

Sashiko has concerns

https://sashiko.dev/#/patchset/20261214-b4-sdw-qcom-irqmap-v2-1-e536d60c78db%40oss.qualcomm.com

Konrad
