Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336080;
	b=LsDX6kbg4E802uxP/htsk4unT6MW1WbMrfdS/uVS5m9Qd9rA5pn7/TF7giSWxMAl4068
	 A+nAlBy7qAPwIedP2F+bNdlbdsB+2Y517rZA2W43GK/aEl+5HsMD0pVIfiblC3ZOBMkDa
	 LN99yP9K1HFTmxQXFQB+NYcAlnyM1QOJghkV6nVbXIU+o1jEx8THuKOaW2I24i2sNB6GH
	 scRuB2fh6rqeF8K2AFwRsfSi7xHq9E2njQFOMBSAIb1ZFKeMdP6yv48hpfP3V9qVOwcuT
	 wCsAX6783jSjmZeNdnsQeIc7fxKdKCzQTr/n3fqDq8wNZEPq7L0lFOz+zUad8H1pdiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
	b=dj6aCrxayY+UQrkolPhKWqjdtai2X3dcbTlGltqPnqYHMqut7eEfWQqutkHtcbDQ2Ibo
	 SKsn+7LZxfrVgOa0mMmGVSXor/JkHkjzXwVCAa1DqoX5/I14Y1E/z8RlaEPVTMVVzE9gk
	 nqvdRtBEWZhM9s/ZfTSTbuD9AMXCsPo5PPFImYmGa2zfyrn+pk2vBMc9j1/kqO4yBzkZg
	 6ZGOjKCh5TzZjYeKpq2K1bLlZZ3LiHpYXD9FWQGJaRacTmi0Eng7Ox6sOu4Kj0LUOBt3D
	 G+vEXpyHEI1lYhSSSxUn4iVIyKZ6CJOBEMMFBUC4heyGUABcLieCfWqzMngTCj9kCTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gSBMbBNd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YvqV/uXy";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69322606A322
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69322606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gSBMbBNd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YvqV/uXy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFACa3i145788
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:01:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=; b=gSBMbBNdDyZEOgyP
	KI8Gpz7vM2ySt8+0xH22/sCw4NgjE5DMVmB0Zi3Z8pAvzVwwvqhtZkBU1gTvBp7t
	uq5utyb2ifIRO1JtHfo/WXmEi/u0BHQD8I/VK6Iyk1FvRR1yYzjMCRnYSB54OibE
	nJI/5Ni4P0j6e8n6uFPGxM7vCPa1cyGjVlxTWxV+TL14gswrHA3ayavbTJP8+G+k
	05ia6VYuoq9FWKiHBpW3eLxORTv5qRO7GoTxxDN+RTWXObzmPU08jobaSQEqHa+7
	yWN0Mb3IpUiOfq5I1c6V664L9Idl39aLP5HRaRtbP2uXv/HULpZ/WWroELStOIK7
	Bzaqcg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhsrg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:01:19 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1210f6638so29318e0c.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 04:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336078; x=1797940878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
        b=YvqV/uXyNz1BtY4wD7sR/LfanLTvvV1xhYEsYs7CMgeTwsgAoeKFKbcZ+D2RTTbLJY
         ziEh17nrvmzmwPbSqUkMODyVOA1hPd/a9QA95Vh2noQrQz0kdt8IBmm4Hpfe6ydm711Q
         IRafKXVxOH/0tfmUGhRQQz7AFl1woX48t1myaKICj464mKyeOi/jMEzAOYARXQsZnedv
         tlNO5uGwMrPGWze8ktp8IeOmhp8FtEHRHmU41KBV/WA8r5m2qyYcrYTmvpUZEpGQ0r20
         XJpk3wxZqQ7ApDCZyIuRmoKhCaCT3ihkP6DUmXnwSWywu03OBbXxSdWXmzN/aqblax72
         YWFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336078; x=1797940878;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
        b=jxfcyu9WUD4+Py/g6yUnc/TsGRGrrqHCD4/V4LI84lnePLjac476Fw/rzET5o+iJHD
         +rY2AAdem7Wt4U01CA17B3Za6EGzQ49Ih+YdviA/ZwIZnrUOE6p5zCzbJ9jFS16o5qEA
         Trwdxsxt8rVkf4ZUAyGRnb3+G+asDV/NuZRln8Emz0RnnGiMQ58T0hIKfZiB1ywNIFoD
         cjHjqDakqAduhTY/ojAZtLqD3D2nAZTQigzA4h2UTuEIcO0oLL5mZ5VZSLuCEfXDjMnJ
         u9f7bvJgmtYntgrpHfqP6dsG05010p/CcgsDC6TNFBKk/jnvMRdAGQXcKQktTucSi4Uf
         LuCg==
X-Forwarded-Encrypted: i=1; AL+hErEMgmIZnkiNKUte/8YZnEkpnFQTY8TC0pRw8fjsF2oY3YCDnOf01blQly65J3992CK46GSrIA1MjOBJQw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEl1TDki/ffBrVQDNNyujaOBjRxtdV5EZprYgXM7U6psFlRZfhl
	W+Su68cq7CuHBo7YJQDOPImrtZ2oXWAnDU0IX/ujQjemdkx9+YN3JqCjzzWr0IK2NW+9Ls4PZtV
	3bnLIJz5gWvE3PHVrQsdwvxwePnoF5qRamCqZpotm5jOzVcbfWDv2dVKSUD/gZDBAPw==
X-Gm-Gg: AZFdTZftbXMg5ylosGnVuz+jYN+bPUrE6B7EC6xINDcHzyH8Vu4f+HdADB2CXPQLDfX
	b5pGTGWHJn1ZBNUmu2tZ4d6Q77yUAK8/uOvk83BecJrrwAqSukR8p+8hgbYwNFYYfLLAlIBkCnw
	GwlfsyTJVi3fC60zfEG7exKCyQaJqM00kPm7T0hOk4r8b1Hqgy0dQUDjSwoHm5wD6vR7rJ6QFCH
	S+4dwv+BfIL04guJlIEZ2H3n1XhlYpTgiO2mQ9LwGHJr6wIv9i4RZpSw8Dn/ehWyQrV0BQjARWU
	M9yrsLYSH8j6cUGaqIAWmnUGe45ymIJqTiFBvrO9la810q1QTKobWjMvpJQOKdb3KwlwOg5Qmaa
	TY0sUf/ObbzxYgrcddbaAZy9eBCeAeJxH/HxCqzH0vwuTVTw8Pt0l3Ze1rROWUKg6o9UPNwo=
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr6260174e0c.3.1797336078196;
        Tue, 15 Dec 2026 04:01:18 -0800 (PST)
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr6260107e0c.3.1797336076961;
        Tue, 15 Dec 2026 04:01:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578919fasm51735666b.51.2026.12.15.04.01.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:01:15 -0800 (PST)
Message-ID: <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:01:12 +0100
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
Subject: Re: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij
 <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YxfwWPtyluTDhJ931CVxunyohp5NfelC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX7M9i5FqAekgy
 qbBlsmWE6Y73uGjoYby+ZJ+dgAx7rAq40NSg/3NNdirTXWzRnbGFA75fFG/EDvoA4wysz5SEkdn
 d7noKqNLlRXz3U/lKgayusTqatBBnuH+y3UUO0AJmY3Ux/By6A33uQr4t0BDgdihekXd4pu/Quu
 M0QQIyT8fzMVukisu+xPNA0U4E7SS7zsCBZCk+SwHcLzp+5a8W+ZQoY6mQNbaxTyyKmvK0PspS4
 v7Xt9KRufj78UTnoQbxPGnEjfWVuLNk9TbSumNvLYp00gXXPcQ2BUELKqAUKegu+XU5H/9Xo/5j
 WrGyzdtCR5x3sbSCDvW3IVb87f338a1nb7B4q/nF6gbkLZOe8rB/WeJ2YQCa/sKtocHfPQDx9EL
 cylTx1yqmSB1opqi2GX8nQiuk2v/Nr/WS7e8/dzuLzNYBr7jMdbHLZZHAO/CeGosgRqzOm/f9tH
 CzsWomgdMBMqYJmEPrg==
X-Proofpoint-ORIG-GUID: YxfwWPtyluTDhJ931CVxunyohp5NfelC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXxlYubx1fgcWT
 TTqEXD1S3cwG8GfIgYcBDtP8bY45RQjxfUxktA+FDhDbg1GQ7jqb7Xx66dE/G/PGUvNe6XvqS6I
 BhXZwLtaIibU1YIEIULX1oPrYboHBD4=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b212c0f cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Oip5T-LCDctqVLc9nEwA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

On 12/14/26 2:17 PM, Shawn Guo wrote:
> The LPASS LPI pin controller loses its register contents when the LPASS
> is power collapsed, which happens when the ADSP restarts while the audio
> blocks are idle. The driver never programs the pins again, so after an
> ADSP restart every pin is left in its reset state: an input with a pull
> down, muxed to function 0. On the Lenovo Yoga Slim 7x, this disconnects
> the clock and data pins of both speaker SoundWire buses and drives the
> SD_N lines of the four WSA884x amplifiers low. The amplifiers never
> attach again and playback stays silent.
> 
> Keep a copy of the values written to the pin configuration, pin value
> and slew rate registers. On runtime resume, compare the configuration
> registers of the programmed pins with the copy and, if they no longer
> match, write all saved values back. Write the value registers before
> the configuration registers, as lpi_config_set() does, so that outputs
> don't glitch.
> 
> The consumers of the pin controller resume it through their device
> links before they resume themselves, so the pins are restored before
> the SoundWire controllers restart their links. Pins are not restored if
> the LPASS is power collapsed while the pin controller is runtime active.
> 
> Initialize the lock before enabling runtime PM, since the resume
> callback now takes it.
> 
> Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> through the remoteproc sysfs interface while audio was idle.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

[...]

> +static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
> +{
> +	unsigned int pin;
> +	u32 val;
> +
> +	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
> +		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
> +		if ((val ^ pctrl->cfg_shadow[pin]) & LPI_GPIO_CFG_MASK)
> +			return true;
> +	}

Hmm, this is a bit of a nuclear option.. But I suppose it should only
take a couple dozen ns..

Konrad
