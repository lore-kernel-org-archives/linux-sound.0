Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416211;
	b=ZBqqCfhlcNVNSPQ33bJzNFisH6sqQVknUh2gr4Xkf+5uWsgGcSQixwtufXzXbBYxQ2ds
	 hgUhF/aE2rXsogIZMP87Lb9rGEyCK/fCzgLPg527WrQs0/7lqk4uPs0BxJwMQZuX46POP
	 QxnoscAdvYr1yLerG0MPy3zveQoA1RGFbkRm03TV/d2jX3hCMrdSlgeMbguSXWq4NOG82
	 d4jXY9dh9dgrETaM9IHFNIX2G1cCyMI/bXJjPoksWA846x70+KPtYV8MqrBpaz/N06gq5
	 arm7n6DX7faW+T2c5LyCUqMldGo1vJbtFw7bu+tn0VtXZTwa1AzNaVtrvCQ2lw1kbtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KHSEOnVl05Ux133EoagDzUtZZh32NqpTJwtc+kOpHKQ=;
	b=47Qq9Tfzdrk2J5CSAXahHj8Meve3RaJWN2hJ5p4NZvjSchqWhsNbBI+ELLQ7tlBvuXUo
	 7udV5+MPUFXPkgiqAufyKH1LC5S8o0OD232HIzv8BcnX4XIoShVb3Dfxy4JOq7ZPvADkR
	 GI7E/XpmVYMQKHi/4RH/+cCS4jjn1TbRE1bwcd5hZexLpuc/MnnDnSGAZ/B5QKe9pPzfF
	 kB/Y4hw7Y+006ImR+f01xs2cwx4xl4Qr3qA0BD3g2bLc7Dhcl/z3+XGbTBdz6SkTnFKyS
	 CqdmLJ7WL1f5aZSYAo592DL6hpw2BkToGD2X3gugdaH5id3zKdxjDSR/QgNVo7HdQRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q9eJsSdQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G96aR3Va;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FF4606A326
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FF4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q9eJsSdQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G96aR3Va
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBMD1558702
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:16:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=KHSEOnVl05Ux133EoagDzUtZ
	Zh32NqpTJwtc+kOpHKQ=; b=Q9eJsSdQhOqFgHkpjjQic1mPifd0wYpjj5jRCD4i
	k/TZDTMm2vEdewIZiBCFhLhvOTVwLv+/HT93+UNPjCnMYeO+S5u3DeuPmOwMEPm/
	+VfrSMaLgDr3cMBfqC2g2XliRsgG8CWLCiUnF/61t4x9BVQJLM3D9cAUzhgy6Rjj
	LsDCAR2Oi6/As27BD3QJ+Kb7krWQLLaRLkPqMQtDTDauQ1/dct8w3SHbT4oGvCRT
	2PZyNFCjbaTniL7EfRalvBt7i9Mpvr3EVAuSA2mJ1/b1sp/EOxQDkWP6VenpLMFc
	fuLhneqk6B+denUe2e3a65Nsrv9snduaoQG05O/HbWyjYA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhvhv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:16:50 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso2476674eec.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 02:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416209; x=1798021009; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KHSEOnVl05Ux133EoagDzUtZZh32NqpTJwtc+kOpHKQ=;
        b=G96aR3VaUKSjAWrq6jxpOPFDE3K+w52kwp2KQEhNAAnJN6qU5d2GdteiWaxXvLdHTt
         eJqVW65V58Fe1sg9fJVhTgTlyCSY2Ul52SnLfCIiVHcEBwwCdwNzsMitlOyfqns6M3wC
         YJ/leWr5tmAj14xMSR0wquIED8g9KwVasewB1nVSeiARawyxgio5y3FyOHh25q0dm0M3
         ew+UmoSXzTTsgAdgWkrvp3idF22neGi+OeBPHOoi/WARnt5gvD01yD0NsrIa8tcC7NcU
         Z86zN/JpqLsgl3gc2KSsMZbny4X555jX0N1hn15t/0TYUkhrDKT4Hs15o7VybIWobIeo
         p3uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416209; x=1798021009;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KHSEOnVl05Ux133EoagDzUtZZh32NqpTJwtc+kOpHKQ=;
        b=tfELm6WEjwidpKKsdUiudw+nRaMHs8eU+Cd767eRuL5Q7fj2G+GFaFl5S2ON7zRFTB
         gWg4W3PnzggwxcZRH/8coxSnQFqpl0TYFaiKzxGt3PIOiLn/d8Wh6xI9tGh6BuewR03M
         rUASS+FNArvki1Eg+W3Fy+obMIyMgtRPrb8irAtgZgktZJiq0jD0Gl1KhrEKLfS9N1md
         DxTKCyu01vUFfjAE88vBIbksa7rVmB4QQ12j/PwmhLjvjYCNNYQJzPbUzL/oEBxx6qXh
         3AnkohqOVMw2gdBO2p+B4kyv6nERKVJfFjLyqniDEuvsZAILEmmZw2CJ4wMRoIGOGo92
         W24A==
X-Forwarded-Encrypted: i=1; AL+hErGr6gV1zaazE86155fe76cS+DBe7i528nBkk6UqmIOrvdTFMMssa3XbBFIGgVdLMiGxSulAn+a0Ezgc1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwo61+S46I5Mi/j7qphv52dEWClbcaMb+B1DEE6XYpjIc8VUiP
	STp+t7PGGTsUBBVef73DtZliC5ztG9KgIgKWieEiyTFdAB072i9zsiaZdUZVLbyC7Ok1mPUVhbo
	62WVU56mKY9jN3+ZsSzqUuiWCkJuV5015IoKR2LmpW2KiE7/3oyspKr7zJTKFkAMUGA==
X-Gm-Gg: AZFdTZfmN8dXKsyDVCfAqTlFAssJxJv5g2CFPVxfsZ8k0jaaqWlaSwHJg6XZ5iCBZl2
	VuoiLxnpSa10iKJ+Daxp5byHZUX+fjxsx62QnwQqpLxYcUEpy711XNOrcMVw1q2pucQTS5KoO3P
	aWyinCwaoyp0g/89je7Yezfj8qw6GLVovYG7i4udG/xk11JhDyngpFzL5HYjObTK5zj/K9iUMA+
	4a3fP3a6ZR2YsAQ0zsedLEJO6Lg3R96yU0zQHipVA9FjglKDP54TnQWiIpcL/wDmXUZbdY2SsLR
	8vCiWUN/v0iBAbldwya1ZSE5PDoaVip6XHtZsnCpsXibI2f2EkjBDJDgjGoqJ8tg6RJRPL6+ZRr
	qnpBU+09snl/lYvcEPA903m/Yv0yX4meH/n/nwqQa3Xovlsr759UabM3JZlDrwl8M4BqPoH6JlA
	LnL/Hq0VroeI2BJFD62zZ7cmse6A==
X-Received: by 2002:a05:7022:7f1a:b0:18d:5ef2:1644 with SMTP id a92af1059eb24-1b85a76225fmr2247868c88.30.1797416209496;
        Wed, 16 Dec 2026 02:16:49 -0800 (PST)
X-Received: by 2002:a05:7022:7f1a:b0:18d:5ef2:1644 with SMTP id a92af1059eb24-1b85a76225fmr2247849c88.30.1797416208923;
        Wed, 16 Dec 2026 02:16:48 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm10019407c88.5.2026.12.16.02.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:16:48 -0800 (PST)
Date: Wed, 16 Dec 2026 18:16:43 +0800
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
Message-ID: <ayJlC3v7SH6pLgn1@QCOM-aGQu4IUr3Y>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
 <009c242c-d108-472e-8cd3-1007fd88d522@oss.qualcomm.com>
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
In-Reply-To: <009c242c-d108-472e-8cd3-1007fd88d522@oss.qualcomm.com>
X-Proofpoint-GUID: Nu-4IKzMqHvKmm04dIG47WPuo_C-PjIS
X-Proofpoint-ORIG-GUID: Nu-4IKzMqHvKmm04dIG47WPuo_C-PjIS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX7sOnFeLPsM8S
 8hzCWU5dbAS741rlNHwT+1+aihGJbWj71Mq9FY9wBtpDeKnyuuVcCXH+iKt49H+Kjjph6YD/x60
 YyA3HRf8YXiQSA10+81TdSbSaKg02rU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX7twA+HnCy55z
 eaMk0ah9ynR/hCumn7XvdY8lrvMybhy5HzOSUS69uOBULJ9SjlmxquB3m6cvbDXD01XvfPyU5sr
 PVB1LmZcgslu0cZ5d/rQWteCnJzpNL259cE+vRc6i4wy3CTAWB6euL6IxmQlVq70WRGIZ9WDdBC
 a3/UqugKESybFm6PT3a+bZvIMOvSkBvZ3BoZQX9QR6D74xV+VRmGf5vUFU3YzK0M6izoKRI6Nyw
 aOskc7cEYz99Fi0VVkEGjM/GXjHBh9HpcYtucdpp3/GJUfVL6Wf1WBwlO/k7oDa7AkUApAP/RjH
 Pt0xQBrwqm8eB2SNnKlw48fWPdfM1XzFbWS+fAizPqKIIccITTeBeDidVZLnxA9Z9ZEOLyNybZp
 gh5EriZB4J1BhM885rfIwDRblkbF1fzEvvn0Nz9mvmLZlf5PJGq2N3PZlK7iCK4ck5ciCDjS8/U
 3e8UYAtwXskvU7t4sxw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b226512 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=m7ewLvJQ0EmuEuJ9F80A:9 a=CjuIK1q_8ugA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On Tue, Dec 15, 2026 at 12:57:23PM +0100, Konrad Dybcio wrote:
> On 12/14/26 2:17 PM, Shawn Guo wrote:
> > The LPASS LPI pin controller loses its register contents when the LPASS
> > is power collapsed, which happens when the ADSP restarts while the audio
> > blocks are idle.
> 
> This is *very* specific - does it not happen if the ADSP restarts
> while audio is playing?

I just tested. It does happen too. With the ADSP stopped during playback,
all LPI pins read back in their reset state:

  gpio10..gpio16: in low func0 2mA pull down

But the pin controller stays runtime active across the restart then,
since its consumers keep it busy. It is never resumed, so this patch
never restores the pins, and the amplifiers stay unattached after the
ADSP is back.

I will send v2 that registers for the LPASS SSR notifications, check
and restore the pins of an active pin controller once the DSP is back.
Will drop the "while audio is idle" part from commit message.

Shawn
