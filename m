Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027680;
	b=0VFjCzJ1QTYVLJuPiP4CsXTrjFUs4azhGofHDV0WgFMOCPp+I98A3qEdkDW8eLp7aX4+
	 lzJNmyjHvmNz4+WMlwJcLs4eEI+wheM0z4yH3XJPjZIS64RcRXl3YhLdMyKYwoDrDvp5O
	 wOuuSFTlb+vl3NkWdidk75W5Qw6c9Nd6Jd4EuLBBGOYHEkXxpSZAut2MVH8cI4ByqBshS
	 v/QfSRAYLmjRC65XBtcUl04WDp6+/LB7cWkBbhcaXk5OmuvQw68WarayysO0XO94IwiMl
	 9YZFOR7IXJxzykx465Rv2GSCj9WSpmj8pe8/biD2kIFTEfOZa3jQF6BsBEeDpFZHyiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4V48ah8iMzWqB7agejiV4psQEFvyu0a7kLzIuTe6ryY=;
	b=tJHudKzsnmx0XinhaWE3C8NGy9LxLIv+82/AainjxWKXyGhAAGzzUSdd/7Dh7d7mcb3O
	 DG5kK4X42RUdwVAuRUYi7aG020TE80Q6HkO+MLhQLHRLnXzMKwOkr+6JcXrasP2/uHpTA
	 SbwKHnTFOF4lEipNpsOgJqMb8Z5+5rHMrQ6cDdU5e+jBg9hiUDKxe+ZCmoJ9MbW9Pm8Gt
	 kaTfDYTvUY0nnu6WTlz4nthzQKcvwlqjbCJtcpAHrAirLEWBqQj6NT/BpBmwaC1zt5H+B
	 OrYP8DFHz6ja0LO5qfhxqFDTowkzg+giEfLG7M9n/7XWXhvOS1CFDVHYKyAmQvL7mtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVNrvsKf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Fpp/hbSr";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FAA606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FAA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVNrvsKf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fpp/hbSr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HIGY3367467
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:34:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4V48ah8iMzWqB7agejiV4psQEFvyu0a7kLzIuTe6ryY=; b=JVNrvsKfVwzqnX0a
	WEvmO0Grzdz+grCStR5f2OuMBbDPbMmHxffuFz+YKdo/+CrI7yarZ5niRJLidR7S
	TzCz6aMXqSfcHDcXr9rwl5kOJZggVshq4C1qURUHBws7Cf1MNTCUB/vzFo+UU28r
	OfD7E1aiKxeN+/Xan81Eq+oAmZbkFocPHB3jgMStexyGRW7XnATjyr++paUaqze4
	TG6ijGuSv9kDt4Kk7FaNAPPBgDS3w95cjzh0dRqWJY3Wm+QDcJB7gYH5TVetrtPu
	3ncaVcsgfVdJ+bmrfyVEBE/syRnsXaXyMe5aspiCD0jEWKOwmR/P7AZiXNkSfCHi
	kCZLDA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyhufx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:34:38 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94965dfec53so90793285a.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 00:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027678; x=1796632478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4V48ah8iMzWqB7agejiV4psQEFvyu0a7kLzIuTe6ryY=;
        b=Fpp/hbSr1a5mxeO7AKeBhieJEjRWpWaqoo5M91BWDhdluKIt6kT5H/jnXwoTZiC1t5
         K9Eic8QC4pNxn2Lzpi9VqqzwdlnnaXOBcrtyh2Z5Ct0rsG/tWRkmGKHmPv5elth53AS+
         rZcxwPpDe9S3Ig7BtkTp4EMNWxa60jPdE8vZHrjfZLNdbN0PpObOpDiqAW8dmsKJB7rC
         AarCGvBPRVPHNhWv6dfUqLetoi4ZbL9W5LBpUTOq+7cWi9ZkAyPhGmB/cy4NGqVmKytO
         Do9XyW8ZxJf1CoGknbA2jEp7/hbIYVVKOTUVcMyBCKySn5HG3mqgAOHPvs129OQufSTb
         peYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027678; x=1796632478;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4V48ah8iMzWqB7agejiV4psQEFvyu0a7kLzIuTe6ryY=;
        b=n0rYsLscQhb58/PACGU0lek0xBN7pIcxesmuKgRunOhpB3cc3ApDFBi3gxjs7uJ52q
         C0p/hQgowSZun/LJbuyIAgh0LFAcW42Zij5JpLPdZVbXSCjEVUxg1wa9AIk16IAcqPck
         twJHlW9eQf+9FOadD4RY6J7DqgoTCUJaRiVoES7MWZ9NGCBvqOKWXP1pNzraDxjrCe/w
         D5I6NOIYbt5GkBc3yNz88G4QDQINsN1V97RZb/jsPXwPVGXdUxlI/qSyrmPmEYn9ef3l
         fUYpZicGWe5tqTEiNlxvZLvi2rRc3cVw1yiyJm+fRpEIORJmcBHzR8SwqnD7fKDfwg6L
         xclA==
X-Gm-Message-State: APuU4Z8LikpESdGBm9Va1WDHI6hubdOQPPAJh+xfboCl6eJEMkYsaVDq
	eFTQrV9iT70p0kStugL2HqE4DvkKz3IdrM6EptPvDgX7LC9WWVRaH1Mj54ven53xQzwNLKlyOvx
	jYrzCAPMhIHnIWG5KSv1GhJG7KOULZVAtCC0LkY8QjWrqlSGg05eIPSuIsRM1CaaNDg==
X-Gm-Gg: AZFdTZchxtj5l+3a6Wt4I6Jfk/PcGJ0sIQgFue9VJL4CiQNcM8n275C4+IHPnBzoDzn
	T2OI+pDCATMAeYWEa3pf1cZUSali2Quj/frv0qQggJ5fUti0u17kiCOrdOHh6iv9XEDgdWLP7Ez
	MRlXwunIwLH2wymsjXm+ZK/rG3leqxufIE0LrcI3BZeNN6RVAc61OJ5hHD6GWvzPG4R8r+YqM66
	P6LaF6Vr33tyIuO73ktrtshLgM9rzrFAfFPK364o5QMbHM9ZXvBS43B4i84H2psWcnNj25bYojQ
	B48QRFfVqHdXrzSyzOzz/oZofbjzY1WB2vPLzie80TJLPh16RhgWE+jkf/HgLEk9d2Fh468CeKS
	agh2Ihvs/JATUMV0PKv2dvrsjlGe4PUub3jxnqXaIYsJiIo4ijr15Hx+6oDvW6BtOfMLdccY=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5511796685a.0.1796027677814;
        Mon, 30 Nov 2026 00:34:37 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5511793485a.0.1796027677372;
        Mon, 30 Nov 2026 00:34:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb07844211sm7817733a12.6.2026.11.30.00.34.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:34:36 -0800 (PST)
Message-ID: <d657a8e6-6929-429b-a112-4c7330dbdae6@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:34:33 +0100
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
Subject: Re: [PATCH v2 2/2] soundwire: qcom: force runtime suspend across
 system sleep
To: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
 <20261130-qcom-swr-system-sleep-v2-2-4f65a868813d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-qcom-swr-system-sleep-v2-2-4f65a868813d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX6BOQgnxui4iB
 WzYXjtQ3tqPkdumzLXDCP0rxZ966Wt/wb2dllRDL9PbjvFwuRmglBrncLAf7CDb4VdzH+L50zNR
 Jlm7Xq5u6Dukyj+t3s/qxmu8d+i/rTqgdQ+9WKEvdRC1SsOWMnKWqqpJ0UB73Qhwybk0LjNExiL
 PbbKMrYCgOdsu5R+SYhB4EM7Ymr5aXMm+nnY3LZLtRIPNgRK4JVJ4/g4B8UiLBj3tJ3/GvRwTzk
 xGLS8v8OTWQKolxTwzznLX0WjUt7cZNpTu7f+qsYGlLm9L2kGD9viqSdGOp5DDV2jNpMFIOoFeT
 vNhGkPtJQYb2oE2bDzckjaxlfPEi9z0nU5NV6PN3LF3J4Qrb44q1kOGjADHSfby6jA3VFJFPTBO
 RUVgePqvn6WQGWiq9EakHTZEJXLL0yyfdlwm2Mg0DAPL4aZFZavpIw+4+jiTLqRUu3lMsHYv6mf
 AUtPlP49IrT5ST0yeOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX9yGTNYQ+GYgx
 qz1pe58j7pbaf10mDeOojomVt8/owx4eZPnhDKhmGjaepoacMJipJ6F7vplCvf47Fl7s33nTl30
 Ur6l8mOSzyRvV9hvMFasuig3McBtlRg=
X-Proofpoint-ORIG-GUID: BBZF3G8sLSoeW24sdnEYbaI4X4j0hqVj
X-Proofpoint-GUID: BBZF3G8sLSoeW24sdnEYbaI4X4j0hqVj
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d351e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=XvTqUEmhFClUwQV5t9YA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033

On 11/30/26 8:10 AM, Gopi Chandra Sekhar Reddy Kanala wrote:
> The controller only implements runtime PM callbacks and relies on
> runtime suspend to stop the bus clock, gate hclk and arm the wake IRQ.
> That is not enough across system suspend: from the prepare phase until
> the complete phase the PM core holds a runtime PM usage count on every
> device, so a controller that is runtime active at that point stays
> active until the system resumes. This happens when suspend is entered
> within the 3 second autosuspend delay after bus activity, or when a
> peripheral driver resumes its device from its own system suspend
> callback, as the SDCA class function driver does to quiesce its
> interrupts.
> 
> The bus clock then keeps running and hclk stays enabled for the whole
> suspend. On Qualcomm platforms the LPASS clock votes behind it are held
> as well, which keeps CX and DDR from collapsing in s2idle.
> 
> Add system sleep callbacks that force the controller into runtime
> suspend and undo it on resume. Only do this when it is safe to run the
> runtime suspend path with the peripherals still attached:
> 
>  - The bus supports clock stop. Without it, runtime resume resets the
>    bus and only re-initializes the peripherals it saw detach, which
>    peripherals that were never runtime suspended have not done.
> 
>  - No stream is set up on the bus. A set up stream stays prepared and
>    enabled across system sleep, and nothing programs its ports again
>    on resume. Forcing the suspend during playback left the speakers
>    silent after resume on Glymur CRD.
> 
> A controller that is already runtime suspended is left alone, so runtime
> PM is not disabled for it any earlier than before.
> 
> Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
> ---

Sashiko has seemingly valid feedback

Konrad
