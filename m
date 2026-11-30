Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015832;
	b=X+ywuF+NIik2oMKnbK62n5y73u5DOI6WXguJNG5XcWRErZdXO2wcj27CAs/FRLsk7ICv
	 /hBiRrMK0hQ0JN4Fe1Eb1FUYQEndLLS7Fua5squ4DkkKM/TWxEhdUYFtK1t29wZ4b77fK
	 a+aH8t+ciqYL16hMPSzrt+HuVxGgkcG36kTa52Bt8Au/rRrSUvUSi5KLJ6uXqoHvRHOwP
	 WXDzPePWZJ3moQHc9sjFIDx3nX/7B2e8pRA75TtJI2SeJZwp+GVsjkBSRZGqLomppkYgV
	 FD0iDSRbsR75tvRoe3YKymrKnlQ9hZCUXwEBHM91C9z/n8pgFsYI55UBahL9kVWetgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BdRuGl8etGN+UsBG6j2SFnJWmfkzRUGZQ3MMX0I3QD4=;
	b=iLRh0qXNj3gdiTYqj52L5VAdXjY08q/jBcPZTdh3Pl3E5n6LLIy4Alk4DB/DNN3gQ5aF
	 rCO4a2+LvrDtZKdWQKtlZXT9IF9JUC3GqCSjE80Lu78YL8+XLYO3ZLo1VEgxVg05+P04N
	 UGkeEeCYmvQQo4jaA6jMnhh90ilV3nXdqygo/20eTdmgaRqJnHedRUCZK21D7Llqy3pYY
	 nG1oKq7hEZLdJjbP5lxbyYikeMgqZDaMI5HMCwnls7jqCLVRmFzX4b61r8WHFAvfnLdeD
	 jC5EkY/SOxPH4FQ+twzrfhrjmXyCVStMDlhdbVWuYorwMhwj0CaUU55e4fnX+knzI2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nmpbs0Hv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iRs5goqr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2BE606A32D
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 05:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nmpbs0Hv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iRs5goqr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GHPq2653263
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 05:17:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=BdRuGl8etGN+UsBG6j2SFnJW
	mfkzRUGZQ3MMX0I3QD4=; b=nmpbs0HvKiUlPjsb5Fg+8HtoR4efAt1Ci/rTKeKz
	eXeWLBWcZzKcewZ3mlCg5fVIKElGCsLjuzK9pH1SwIt0nqjTbLmdTMRNbLjpvyly
	Vxi3APAAxlIygvMVuekcEUvDiBFAuuCQjPvv4OVTXyjTGRInsTbZYbunxzVU3sn/
	24OASqVPVF1RlnfeV/mUAhXM580fHeBys+gUQNVMRxk5HUS8DCaH2UH+aXWxaQ8t
	0Hr/vkJbRRLdKeRDpEgk1wd04k8f9X+bGFlDIV3U/L+f9ZNk7ewfCOC3wWa6w1tR
	mC9/AeQIi9ljv0SAeZboKLbQqyjTyw/BEyeGALZw9hPzNw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnen1kj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 05:17:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so11207910eec.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 21:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796015830; x=1796620630; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdRuGl8etGN+UsBG6j2SFnJWmfkzRUGZQ3MMX0I3QD4=;
        b=iRs5goqr4jSsr1PUS0m7B6dMr1/fzR5rG5g1c2bVNXO/88htMZ0672CDqNm4D0GeFB
         0xIl4jiORHShKWmp3+RZooNd362JT2nsAdsldR94nTpNHlbdbdQmh2vNVPwE9p/WpZVy
         lOiuPFwi0VDVlqm2CfO4GDLM+1MYHTKRSsukeqkB6TvN9jRp7jMS9pZrdyUlpmp8fKwm
         sRln41uTcPeZDaNGnCviUolcDEdlKpRmopY9UVrq9S+Z1cZAxcA3vAi2peCDuVmYsT1K
         kO+3Tf84KUG9KlO0H85JNiRE2hOpEfn7ldM27TfCPw4renbBvlnqUVbEX/MXz0OCCuKb
         aq2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015830; x=1796620630;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdRuGl8etGN+UsBG6j2SFnJWmfkzRUGZQ3MMX0I3QD4=;
        b=zoi8pKN3LzsW29lWiLCKKMfBOfiIt0EVgCa9DTayE5wKOoY2uTprFa1Dxr1noza11Q
         jfe7bTcr81hfqzzI4fr3e8ZHgMcgV4c3UcW7qCydrdMfI+ytd9cCBMGhxnYHodaWUXhV
         jAE+MUsU6TtqaOQFsfLD2u/SJEQPL+hWi8+as9ulSOn/P6bGOE9tn4TfghBB0HJKg04Q
         tIEuusH8EBaCYLge9HeX9T/05zbYR8GFAPyJyLpchKtpE186b3x+jO41uhiuRyBWFvHO
         YBMDAvbXgQ4y3See1eQymBJHnlbQ0jebUDU+n3wAGcy1ANRM0+VFiymcjR4JRPWH4Ix7
         PXdA==
X-Forwarded-Encrypted: i=1; AL+hErG1cIFIkJ4cOWllYb62QmGezkMri5LNFo9kuS37hWgaV+122jJhVKrEDzLqcNnYM+gpe6Y5z/9YGc9gXg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/m6mljjwhS7nKUPBqqpq8GF+rIANJ21G22btimuR5sNXZ8klFD
	M0yEoWQGwFIeBHsZKtKoB4iy0+xBfAQJfLvChI8GXeL/mFggIwVH1S5BfAoRYmsF0Bo8+yPnB5Z
	WM90KCVIQPMSFv1X32YZTSEbJRjQGi5eNkRgmqIu/ZUjvTEVSz5nO+VOAhOXfrJdGpA==
X-Gm-Gg: AZFdTZewvzFB/1Mf/54mYHIJF89Y7q8XjWr0Ftb2VRspwtdzsXVPKcrNQN+ovgFnLCC
	+94Q586xmhWpba7Dix2QbL66omSP3+VIXHjGYVcpaDWBEUpWHzyFK5rOSDpZ6OwhDeYzm1XddSk
	YMXY9cFjhLYvy4cZYMfvNQfX40FhuqUXsy7j7MWQy0xsZXvHqZbzz1ehJiGjrOZuwE1aQqeqyTY
	1Q3UBmxwhCHe5KtV3FajrZ8xBkEgzCzf7dItWow48zxu8oHn2+Km5IN/WSRr3HZ/pMGKRzAf84B
	A8RuYyAKddie3iJ7zEAiJ0lfu4FoLiiL7aymFy+WvQuNlI/EFQwgdRTBXLkTpYDIs8Uz9C35EYC
	lYhQ9NSrkogawfyJdyxYeD/c8QaV/PF3Zkkswrasc9uackDhwWffSPPU3Ea4J7SjsvVwCcMVnf5
	FyEQG3VG9ES8l9JeKw
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr30924535eec.4.1796015830114;
        Sun, 29 Nov 2026 21:17:10 -0800 (PST)
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr30924516eec.4.1796015829643;
        Sun, 29 Nov 2026 21:17:09 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm83461007eec.19.2026.11.29.21.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:17:09 -0800 (PST)
Date: Mon, 30 Nov 2026 13:17:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after
 a DSP restart
Message-ID: <aw0G0EFUuE8D0Xtj@QCOM-aGQu4IUr3Y>
References: <20261115032027.414953-1-shengchao.guo@oss.qualcomm.com>
 <20261115032027.414953-3-shengchao.guo@oss.qualcomm.com>
 <179570543630.142532.4469079087447157143.b4-review@b4>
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
In-Reply-To: <179570543630.142532.4469079087447157143.b4-review@b4>
X-Proofpoint-ORIG-GUID: P58pqu9pcMsIXlVYOXQV4EXtwI3FUprF
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d06d7 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=4Zr6LbBPiZVBqX2TGIMA:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX6upLhI6hcIIE
 euglRu+gaWJwskTCfIDzgeqnG37oPCqKitTLPU2rQiUYDcM+MKmdnzfYK1gCnPr6W2hsqpgwC1K
 F4dTKsdQZ/3sG9S5hXvv82l7ktht0Pt+VeFw9JsvALrPHUsh/qg3Z29TNICgIe4lUFepvV7z7qz
 UwPo9mCxeY5HHWVsbZS/iVNkISuClK/vWmFtAHmQcs5DVrA1uJDnfvmErOS/teItdKhrv2Vfg8D
 h/6Iul+4wHl0IH9xJ38BzJtj36vTLbD4BF23eH1swwdwfkU8D7kmURMiBOq3TBS7x2WniXst41x
 0r5O4Yvw7W7YGBgwXNJlB/MUrBCbl7ztKvfCkTb1qGPcxNWOjhx6HMAyWNyNqx4GAgWvprqbk7v
 A27Q9ZSlAH2Vm6LqWWyg01fW+KlMb7Ratf73IwCdjg4wW1BKAIiybt78nZMPT2Gz9K1h//qSb3A
 7/MwdRtVW4eOT9Vi1pw==
X-Proofpoint-GUID: P58pqu9pcMsIXlVYOXQV4EXtwI3FUprF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX2u9tBWuPSafr
 WTssB8+VSH7sTdUQEpKud/YU5xfzFI4JG0eUH3bBef0kFg0NRhwvXopij/khvQ0nlzXxg5rCbFH
 YQsHgQ4RpXudJPmlpCMydl5KGeizFaA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300020

On Thu, Nov 26, 2026 at 03:03:56PM +0000, Mark Brown wrote:
> > The DSP forgets all clock requests and votes when it stops. A consumer
> > that still holds a clock prepared across a DSP restart then holds a
> > clock that the DSP no longer provides, and its later unprepare releases
> > a request the DSP never saw.
> 
> This doesn't apply against current code, please check and resend.

Thanks for the reminder, Mark! I will send v2 with a rebasing.

Shawn
