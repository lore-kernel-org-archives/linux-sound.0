Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422223;
	b=rTCl4pQOop95ymdKAdz8GnPO550d/en2c267vveNOokl/MJD2TmWlmGe3l3g/pGYQS2Y
	 b4uLuE2wSkkNGKaNnOTC1DluQ8kCHtB5iAhczzyGcW/9HgqmTHpam2TFOhg57+LXvL01j
	 Wt6uC3UfUH3jtFTw+u/E/vFlk7Ym6i+CxZo0wXyGrh2yb8AKQdS7ItzJL3YDxejhxcp6y
	 tdbCVy1xuXfg2a0ZFNJ5Ipj6UKijyvinYMHUN+ufffIFk7QjQ4v7pPXfAzZvqb3FJu2s7
	 bFfVVJvwzdD8ByHtFZE2bkCx/G1K7ul6nNOxnO9WNIKTMjji60wXpklc8H1fWZ1egVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
	b=SeQ+c7JcIwu0vinQ+WGxF8vjzkXWYN02vu7N+wXv0BdpOVeGQ2Rmr3IrUODwe7HIKACl
	 Bvku7UxWGuLsIlJ8kynOQAdgwZIlbOOQUyaIttHt498wWYvUjX1FBHVn7yh+9cV4ceOnS
	 f8PZ3pQRtxM9tgANsdvuY9P9siTiaBLcSoKiRVYQCMGkKkidGfXTce5nPbIQXXvkBvc79
	 Txoe4/WhE6UxVkfT6jArj88bVzIuz4fLJTguXDEkSivrgve4DfLUNJHzEYsDCB/zaQ2kb
	 20F/STTgZ6Mco5WxasceSzQ0dxusBixhgKujk2X+M1EV1ZatKxde78s5fXgM0COXsCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EybGNdTI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQT2yWH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A613606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A613606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EybGNdTI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQT2yWH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBavfU102036
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:57:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=j1zD4icXl4ZScW561tMJ7fsF
	03LKBkTDUlaGEPrgHOk=; b=EybGNdTIcMaybZNbY+SP1ryb1PnNQ72IAuDKVIKO
	ckIuNyoGwtU2DMoNdVNh0YcpLCqaswdGgI+ejfDHdvW3KMfuzjlRVB518EuL6Ksx
	9trdUMh1K/33GsfVlTaLHPOlBgIFPJnrdZS7rOgfeAauajn39LvGtio9Os+eq312
	xCwikvOX+YIEuPIKEcVG5ZRg12gsCbqgQQ2PO4Ob45I8yEi1s7Pm7ua3gArdQP61
	osL61N8Lu6+6JnUh/o/rlj+1km0J8dis1vtji12imAKOsknes4QkEdT3aMnJsZiT
	drlsx0Os72pVd8rGlnEghh5uXwr9DTj2INxHtv+RdqYY9w==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr7ex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:57:01 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87a66so4605251c88.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422221; x=1798027021; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
        b=QQQT2yWHQDXQ3pRiqnPmn6HyGRmp4+w4C9OG+wLwHV6knFHFMTnzMSJUWSMrMO9bjt
         ljjXCSDkSTZw0YzKWj+D0AZ6RdwMLLsWxbDWYdaP9VpRkK3/rzNK2wrv5YTPPcYwszGc
         6to/+PikqPSJVfYArq4PHc1cd/69E5JfjAyzSBtwUvh8iR6wwF5NsRGCMBa1vt7xHCMM
         ZFBPGU4z4jTeD+Mr8TPJbNhs1GVp3FaQAly7iaN/0TV9vWRFoE6w/XjBduK27GkWFT3k
         xEbjjwUwzjefs4guCOx7Qsoj3jUM02eMOrMKYlK6vecKcVEcBygaVzEupTYqZ8IhCdRK
         eL3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422221; x=1798027021;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
        b=vwlooj7YuQ2JnWaVcUeimS3nPzgPfcS0YXGDihi0TA4uY+UQlSPsNvpzA5y6eAbhu6
         M+28Mofm3+t7Y2V/kWKkULgKd3BmF2/zVyQlKKsRS7tWfTwuexkbuVeL6JiRVqj+XciG
         Zdk71/bBSY6yMNjdfTv2CvdmORKJz/nllS9PjQOxPBIbaifwukBPaFUwTDi6m0KMUNfz
         HFYCxdEb2dMxNyN0nDHb1sKJ6BSlGJhVXwkWcl22ZsTFI2dGd4+O6NO+lwS+FEW9rYa5
         0prUsmteljiqLIJByVYcRIutwqwGZXBp5e+6rTo3U9giM/dq02cID2wxZ8pVAr+N/cP3
         5D1Q==
X-Forwarded-Encrypted: i=1; AL+hErHvKXH1W2rGMJemjCEgMUSdqzxgEzBc66yfrfvt1GHtBJHD4gIxbHjBn5XlmDfoue7OJsMoNDfb4qm+oA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGl1uFLZzD9rEaCa2upBzBW69Pn2PLr73tDSe2xSEkuMVORiP9W
	6SW9rQiJ0J0y+cbu4A7crR9I/NF20GtVPcDjAxsJxt/zvm6MBo7ouahHst2UJoNE6V9mGiYzdFs
	Q+TtSN1zSvpjiSfYbW4nDJeykmZtBxHQ3fjAjYo+AGJjaqxAwbC1F9SzWH+uMJe1i4Q==
X-Gm-Gg: AZFdTZfK7zKaIAa+E8BIWkl64Z62azOTx5ivIkl7QPSFrlQaov6kvPvs6YDXc1CNb7d
	RPCYGJ2voa6bgrY6rt7MkG2llbGl0VpDm3OcBwAUcpTQO7qjT/19wXN78id987BL8jUgAWddUnr
	jVLR8EIbiiQyE7D2XNbdibR7VEy7CQPo3we0JTp6EfYv2Q7HivcyN8Su+tKodSBPmlU8XtCyxrT
	CjPfd7Ib6jkwVIQPTvXp0wO0C4y0Lecak9dnmYvWdYSebVTSqtziDnpX1lvys0FNXM4UXIv/xPI
	Kc9uEy26ezWKUa+4Zn7JaLoTWjpGhPpVDwQL2fdMY3o+HZtp8TCh2zMOzJ0k0FdUYe1+iOeQV1n
	6aPYi+tQJHf32P2VhSe1JX6Idf5n9zXLnOfPUsQmmZKdgi2lLHzpVJEGFuFBdPfvMJXto3wZmdN
	YFQKIq19sHmIteYsLr8PrkCr59LA==
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr2575908eec.32.1797422221174;
        Wed, 16 Dec 2026 03:57:01 -0800 (PST)
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr2575869eec.32.1797422220471;
        Wed, 16 Dec 2026 03:57:00 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm1109163eec.2.2026.12.16.03.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:57:00 -0800 (PST)
Date: Wed, 16 Dec 2026 19:56:54 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
Message-ID: <ayJ8hhKCP9bh-hI5@QCOM-aGQu4IUr3Y>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
 <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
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
In-Reply-To: <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b227c8e cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=yg_oRzpb5iRVfaXmZjEA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: 63pPxD8QC4WyqTAYaTeXlQrTP3s2MaCm
X-Proofpoint-ORIG-GUID: 63pPxD8QC4WyqTAYaTeXlQrTP3s2MaCm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX7Xyq76RUIoMA
 5pV4oBj/ZmtW1NpHDMYnWktuq2z55vC1TYl6xdfksud6vYRDY3N969Hmn82EADFWZCyAmXa+7ok
 vxHKCk4GvAcEyCHWJgSNyEZKhUFY5wYgP8faDcjovHrNNN0GLtDul3jxIhmSJxYtZJsxbAHQqpm
 vrFB//m7rVGWLfNn6cdikNoJWYbPoCZNf0mmg6AxzXuXjMRis2H9SLXoudcsu0lfkpZcdwsOYGl
 3FfSpTkHa1ys9ThLMJJrlmQfHY+3E/dlkVOVXviCSpEykTm1PoV2tp4ZuYMxNGuNsF66wlfqZ3p
 RsnAoGjmJ4ggf5PK/FCOHzdX/Lfh7urnQeHOrk/08F77cYNA3Qz36aODmPloUnIqbsRWufihqPn
 nRSTinUIxsBngURlkXb98ELXheD7dUD4lb61rSbMP2cTSvp4kBfkJ/GoQqtJk6BUv+tvjPdjYe2
 JZwSfSAmgSvSUG75V5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXxk4QtX4zkWcj
 rvbPDruSWmxBu3wMJ1oZODcekCJlbfIgQ3fE1o/me2h/AUMSd6+Cdlp0MFJkkAXAaDCqwF+ylfg
 cQss1lKgUkbl02waamabZtlhhmfR4cM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Tue, Dec 15, 2026 at 01:01:12PM +0100, Konrad Dybcio wrote:
> On 12/14/26 2:17 PM, Shawn Guo wrote:
> > The LPASS LPI pin controller loses its register contents when the LPASS
> > is power collapsed, which happens when the ADSP restarts while the audio
> > blocks are idle. The driver never programs the pins again, so after an
> > ADSP restart every pin is left in its reset state: an input with a pull
> > down, muxed to function 0. On the Lenovo Yoga Slim 7x, this disconnects
> > the clock and data pins of both speaker SoundWire buses and drives the
> > SD_N lines of the four WSA884x amplifiers low. The amplifiers never
> > attach again and playback stays silent.
> > 
> > Keep a copy of the values written to the pin configuration, pin value
> > and slew rate registers. On runtime resume, compare the configuration
> > registers of the programmed pins with the copy and, if they no longer
> > match, write all saved values back. Write the value registers before
> > the configuration registers, as lpi_config_set() does, so that outputs
> > don't glitch.
> > 
> > The consumers of the pin controller resume it through their device
> > links before they resume themselves, so the pins are restored before
> > the SoundWire controllers restart their links. Pins are not restored if
> > the LPASS is power collapsed while the pin controller is runtime active.
> > 
> > Initialize the lock before enabling runtime PM, since the resume
> > callback now takes it.
> > 
> > Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> > through the remoteproc sysfs interface while audio was idle.
> > 
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
> > +{
> > +	unsigned int pin;
> > +	u32 val;
> > +
> > +	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
> > +		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
> > +		if ((val ^ pctrl->cfg_shadow[pin]) & LPI_GPIO_CFG_MASK)
> > +			return true;
> > +	}
> 
> Hmm, this is a bit of a nuclear option.. But I suppose it should only
> take a couple dozen ns..

It's one read per programmed pin, 10 on the Slim 7x, and it stops at
the first mismatch, so shouldn't be a huge problem.

Shawn
