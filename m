Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335849;
	b=ksnJgOxnZHFBSTICMfKH80IF4ggTOXOxp1eIfQW1gjIUEr4HsvngueJeWYIDsM4HiVOg
	 p/0w4LsM5f8KjXjp+VH8tAk19KEL/dZ0w7WzCbNXPWdxkzB4GZJgDLNZRA6XVtMagSp9A
	 zEib35leFBJ7x00kmo9x/A1RLY5OTVcDB+cmKIbCjgcrJ6dCXU5RHEOGaYMfEB9VYNiK1
	 x8DiiASjaZVwN37cUh9e1ZcLpLRWnBxkyeIxbn6WPj9CZiwcZwzlfIeY1URlA3F1n4lCM
	 cvdA1w29avmLVX8OFmcA+mq+x9LIChjoZ1XGxLqPHqgJ59F1nlMcVFbR0MrNheS9T2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=;
	b=VGkUNdnaH+l/EOjw7TXHcsDTD5aV7Swkkdii0xylB/hCArGGRSSnaETK8kJME2VGXdv7
	 NmAJSsuIUwHm98vBwVPdIsGNGbnHvcAsVCd3r8xwZ4qLkX+pBeIYgFBvU1oPwLc4Q36XS
	 R5akUm3yTOJeV2P4J7admMFAENo8dtefCkB5nn8BAgoepUiLyzNTuEPMuwXXtaYx4yx/u
	 q3KdMEbaxEXkUWhWQ0ytH5vP21d+Joh/ns72PERqiawQu8r94lRxNeXfwAGloSddy2NXi
	 LIYAl/JGuJCkjPVk5UA9asmbXuGfumMkGiPR30pjQyawEesPZ22Zb+p7Rw54aAwdTFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dmiz9C8l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A2C2tcS8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAA7606A321
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 11:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAA7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dmiz9C8l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A2C2tcS8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nHCh1748840
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 11:57:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=; b=Dmiz9C8lYXZkzZ+c
	+vM26fZ7cpIfxbnL+ZiLPj8dGbB7Y+z2NmJTQvwIH1Ns8a8iJumOqawHSLBR4L74
	WUTGCm19s+2ZSXK8rBUxUHE18/CzTEdtuYwKWWj3zneKwnKWtvsbFtdOruJ3IEbX
	XtRR1WARskH6FyW3kJ4Da/8voIRAe0xN/n5vJEn7v//KixqnRjNcXo8zkuAtvdQL
	C4FAXSEuFJccJugsjf1ldaU6Mu7i6Xk1+nXc99G3C2w/RQFtQltjIMfAVeuJa1GX
	b05/I8b6/lXAC16PrtcaPBDloEmhIxzTLj4ZhFgRWHGpXS2PmQl2EFCMDPvhBc6Z
	9HZKnw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1cu9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 11:57:28 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-550b1b21674so922101cf.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 03:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335847; x=1797940647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=;
        b=A2C2tcS8wRNnF4k9Xw2PNULwRDhXsRsLZYOAj1jwsUwsa5+iluGEJTduOfNPzGwv2u
         zoKqJDNjpjJwG43sABFKsFEc/X4Rc0dDreflsrUtsMYSvNDBDgaMIgiEeoFobivF5nZY
         w9NDLUIKHx/fXtq+N0E/HkKaGif82pEKSatVAvMPTF+PhTWnZd8r6V0F9ncNY51hggrm
         FcYFLBveuOe8ge335GY18iB2lKfIPJV2ICxflZYTMSS8+siQSdimMJSzC6lLsO+Hu6VP
         d8QyxgmufDLuAVeQVVvxvDV/ztOWJ+GuGGGOStbqobbLwHn/CYBurG+s/D3SY3N3yzCB
         RFcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335847; x=1797940647;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=;
        b=y7gn70D4E4JqPYhKp0hZuhqhxjBOMRpHGSkXbPb1lHxWniKGdaM5lGc4bSKQUN6M7W
         p4jzYCsgPPGDcACs2y5B6VqTSbaBrwk52Jdxz3u5Q+lMtU1thQElYZUO8LodGsj49vyG
         CglOYJbWwooU/YG73d2vigJwIRzFfR5itKdt2cxBFgpr1G94KkfcSnnr9hC8mXhV6XYx
         +Rq4hONJOU1jffCeJ/melzLNsaw0uwXgpoq/JN9eTH+FVc7GpjxoClzlKxby2oLkWakX
         uBVfplVtD5kat2GvduMHKn2BDT3mWTl8+vcg1Vci/I3mQ+CWt7PWZGvDh5SomHkD70VU
         6KyA==
X-Forwarded-Encrypted: i=1; AL+hErGs76ckuQjs4kwcyuwaCeVUZZ5h1T1VNKvogoAvOfJfN1wCcIjMJ2eQPiPiqU6Nq6xlXTBWxw4/2qrpsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPETpbysGMlhRfNXubQW+nfuieY7H7qxvLYgMZCybPd5FgGPEe
	Ehk8Xg7Cxt/Y0GH0zoF25v2cbpSfXLZSA87eGBmxJoeJ2+qMpSyIWX0ApBum49gCgcmcsdyf8EL
	clArAesYPAgFK35btaDgU2qig3E/14xOk7FKQ3sLQmT+PvJzcq9yl396j1cVA5oh+Kg==
X-Gm-Gg: AZFdTZeWo+di6/85ois7OM1K5xHPltNvC3x8rbI8mDobwoDYhmdHVQXJDtf8ZnBR9AC
	hVrd3EIHIkK9gbwtjcT1n0E71In2+tgdF/hHWDgmuhBi3bOIj/CsX1p1G6a0R/kOTepepNBZev6
	EHUoAUtRT+tpCTih/w+aAddlTXfbdZk4mfxZ1oS8/DBPFe8VHc/9uB/g/4uJ+rUNNtt3D5hUe7X
	4Aw60lS1HPjJ3wxmcuY5W+mvKNu/9MzOCwNdyavCSwqG2Vo94+Lcn99MEKq973KymOL+IQcoKTj
	wrKrYANrggWTxSo62ZRVw1HLOgFLVpgOh3OOyIyuQaBFQLsikQRlsMB9SonGloT+rhYWuw8/xXW
	HykWW5hYf7jdlzUilMLP42HhWLM6JcwZnVEcXRYHcOmDvBtgru/uwSY06N9ZpPJyF83M3aB0=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr35363351cf.5.1797335847344;
        Tue, 15 Dec 2026 03:57:27 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr35363031cf.5.1797335846818;
        Tue, 15 Dec 2026 03:57:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657893dabsm51415866b.66.2026.12.15.03.57.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:57:26 -0800 (PST)
Message-ID: <009c242c-d108-472e-8cd3-1007fd88d522@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:57:23 +0100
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
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b212b28 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=n75Q-Wgg2xP2wtmNv10A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX6sLq9z7Cyyw7
 /ACi1RFI/9ZmXzst0+SsxssuNjHgvOX7vLLJ8XLQqfNU1AhJth0piSf0yKAsC9aoe39iAtpHIhY
 F2tduhrnSJVs04DZL3V8WYggZmr4KCZEXsVIOV0MzBpRBt1CcJ3V06HD3FoEdpurzMdKfuwCYnN
 d7/kELt9ebgLxM1phsq1odt+ZNGHd4bSrSkl21qKfzk96qoWOrGc7472pQjqJ2o1CqwsilpoIWa
 Be+yqMnDdqf1VUU5qE8slSxE0/Naq0FR+EH0lFuyS+AjVNT1Jkhgh29M8TX/qBhQYmGAzWhmLyt
 nxqwvWt9QdeskWl6NigpbOvbQxmozX2F8sf+WE5Sm49YINiZYCm44ezl2TAsgyj0viGso2+6WVe
 V/3dW+9MEjQSNXNYEOWMGVOO7c+Vwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX+r2WtA4q0p3G
 6avaNzeMtcG1zdxbpI/gMYgIJVqbiUs7CwuAF5YIYz1Z2CvvpITQGb7fp0aGiRsS//dJpgZ3xy4
 psVGeTM9FlBFT5MUsFz8V+bLdHMXyuk=
X-Proofpoint-GUID: 34g_b2GJzrwrRkT5nDeAVq46OqDtz636
X-Proofpoint-ORIG-GUID: 34g_b2GJzrwrRkT5nDeAVq46OqDtz636
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 adultscore=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150047

On 12/14/26 2:17 PM, Shawn Guo wrote:
> The LPASS LPI pin controller loses its register contents when the LPASS
> is power collapsed, which happens when the ADSP restarts while the audio
> blocks are idle.

This is *very* specific - does it not happen if the ADSP restarts
while audio is playing?

Konrad
