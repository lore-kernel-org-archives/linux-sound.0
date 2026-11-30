Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033067;
	b=UVAkrOvqgdUqwZmMVbXffJRzXiyP6vjliuc71OlasHvikkCeM6m+cOGwknUX1R/P6Q1R
	 2mfImrD7gK+d+plzs6390cPnUGKyJU7FalrVEVhQqZhHDTtim9W+u0BfK43Hn3LqZGl9O
	 zkAZJHtz4sSfrKTXfRShLs1pdQXZ4U/N91WRxWXodWxbq6o4F8XtL4Y9KLQ3Qt4e6gXxG
	 Y1N2ISJfAz5yho7RF6skX9xVDTTuyg/nPXXz6hwGzal3pA8XhS7Mj6rHDmZtkNElFKIR7
	 Up3DEb0hYE4j9zd6nw+6pKzOX+LUdy7kw8awiyBpkHaI0+GDowBhHjUCMGtRrzoBk9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
	b=UX/upxL0qQ62mchAOvJGnX9MziaIKfDnebdK9rG0wxO/JHuS/uq9s92HixRIIHXybkD5
	 OyRKbf5hfsrP4xJTogDAjVBr86wQvEVYARfCoEfSmGQN18nBfxCBb6b0ia98KPe+mpqK6
	 topFtqOp0kHnbYeWfg9zI/Mu1cYJB/gCORHLy6v2L/lBbDrZYhxJvW+ghEeYQ49f2Cvuk
	 FO8CFevn6gXOWWDBLiV/C+B3WCqWn/1TV088IiJAKfiCiF2hSSLASbEe6uNWEceIKCeck
	 FXD5MS13nNBxwj09PSMrm9oFarC6UssP9x2YyDeHzohJCRH5NoJcSwmqdeziXm38UIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zu8SqUC1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZHDuSbFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8A5606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 10:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F8A5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zu8SqUC1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZHDuSbFk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UxJG2003998
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 10:04:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=; b=Zu8SqUC1yVHD7ELO
	Yl+zBYcfWavhhJXeH6fXsc1mRHd4T2526gX3OXxHpEAuy/ycQ89TsWy+1FoSFPRe
	TODTpIG7IXkg+vGG7S1dC2nc0y6ci+PjPGv1r4uAhyFoeuhnpMq668iN7Eo17TTC
	Jz42Bl6HN8bxttvQZJG1mBXDgPJkYXo2jxviYh0+gduhMkT3Del2kBrrS9qjos+c
	bQgBZkBLR5P7ZUzYEoSkYSERXodEgfrbXlD4aRglM6vTO0wnob77DlG1wxosDsHa
	m4RQEq6a70fli6ls57S0j9u9g5vccDfTm/jJUV/xMYWq9jg7nffFtFnQThLI6e0h
	a749/g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gs4w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 10:04:25 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so6594932b3a.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 02:04:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796033064; cv=none;
        d=google.com; s=arc-20260327;
        b=ROgnZHjWH0kj/E23nPPWWDxuA1WS0/kCTi2NZySGUGubDR0tWNGbH574nbANxnjXHj
         3u7S460WVDseLwiqnp10Zr+XqvV9npCh9W7Cx7nfjyXUw5eQuyEuJ4XUKb3ceHn9QIot
         ePfQUmI3qhipkskrlx16RfFhXQrP89jSCzmp8FszC573xM+05h/o3TXnH2BoYA3ED9tr
         vHhmcu9o6TPFRVSt40j9Y8uiKypKTgfFlDPCfZGjwdUTvFvkHe/m4uNozv52ENzD7HIx
         NvZqVHGMNS0Sg75n7WJXAyI52H1K7lhroxKoLo4To0GVTPjkoqZu7VHUn5BkFaW1/jo8
         qwDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
        fh=LGgQHk+EtX4jhWBreWrX+qJ5YEGWcMOugPhXQEdUcxg=;
        b=hAXi9HiwYiXRu9OT2YsLtpxcCZ4vUuR6Di6Kf8uM+CrkSSVbT62dXqhi+FBla02NYw
         cTs2m8XxPcGWE7mepGy/yEaVSpggp9lVIPL8NOhs6ebVUrODuvAOLXSMKmCDSxwR6ALv
         QiisNMpRPfiySQ7ZX+Xjs0zS7Jsgiyyn4g9bzOYA+De3YusC0EtjPNsczBP+3c3aRnc7
         y9YfShRHqenDTgAfYvTSm/6nZkmYAHmLEwtexxQ0ZwXbeVwQ1fTzNkVdGLjhegN0y/L6
         Ue6c50rTJFX6vkPCzhA5rmUBZMDGInbAZk/XtWiVF5sFMRpS4eKSSpsKd5BMIbrjH6sn
         zeOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033064; x=1796637864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
        b=ZHDuSbFkmVmIauqrsmtgzRplq3FlswQcpNZqbLYf7msnt++haXBM1VIc9tmL+kIB+0
         g4plH29sZBsC9UQYCSSEXvy+ZkgvoQN6dUtk0JFUM6uBzME3TIHjXYSRIFs6GkdnLIce
         s2LjV0v27eaQj+Ug2kHQ1Z6hCinWOUF36mKVYQUGTT8JQTFNP//318HtRIQyJHkxeHyF
         sKRb6dwo08PGNUefhZSr2wcAFPxiShZmjxkme5tiMtKIAgMPMW4NfSlFJ1XscRmHNbyn
         E+odSOAx3XTNsNVdkLSANSbPyJUnYZ61F9TNz8wl3I5bXh7C80NVXQgvVDvDoVUBtaqC
         JpfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033064; x=1796637864;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
        b=qI7RCTwsjExyQhlqvCDKCwtZ8Ssk6u0FuqPzrd0+/ynD6yww1a2XRS1mHulgtpspwJ
         /1eMp/eYUsR4rVl+kf/DgGDf7wZya8Oc4LYEpT7Cs5yBya345VDKqsg+TnduaTpaU/WG
         H4MQBjLS5xtiJCcomlabTkTeCEw4SxRhjYckNA931WetSfLNEDuCf/JQ1X/428Y9xd4z
         T3ozmCNr7PydgiqZKspeQl0/inl3fvC9W7F5IyMHnlzvveXBbR4/Fc27ai/hiMpEwfKa
         7etgPQGW2SR9Adq5KGxd6QUCL6ZorhbPNxFMKWD988zyc4zTCiJMCMhW8rTTNG3L2U1H
         +q8w==
X-Forwarded-Encrypted: i=1; AL+hErHSG6+EcSs8AtfLcBk41HtL5oH2N2JIqOokjRPuTOYEQ8eoRRVP0l/yDn8Vjw+518IASJ8qTm5vm2ZM7A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9YHAEwkMJcy0VmCOVDw3bv6F10skZ5VWC/0XFNQZG1TbnmqIP9
	kiu2RqIrGLUMBmPnyZMCq5PHINAUTOrggQIEosuQMEEV9We3qqAeBgfHl8wqwqPlOck4r0zGRsT
	5dctG7d8y/NIceGOJYTzCKiN3OHgqp6t93F+ESV9hFGdMzzl94jHjQsbGqbSBRAJFg8tnrKjeYv
	wr1Akm1cWH1pTM4taOU+D3oOdaxqc1NdvWEWlKKQ9i
X-Gm-Gg: AZFdTZdRcnTPTAyZ4vRqc5HEuHjlPV9zrzV/kxC5isPSElQLzMNgb9TvrVwXl5lfNLB
	VW17cmTMYSulH32IIibD0QYLiKoketrRlREB2mo/8xVk8pz4j2u0Z1ha8Ta8N/uZz7gmw5RdjKL
	0sUYSqtoPgI352FrGCGbU6019tEPaTT9cKZDdy9hlprPyXOg4XJEk5HLpBXg==
X-Received: by 2002:a05:6a00:230a:b0:8b6:594d:702e with SMTP id d2e1a72fcca58-8c87d805b36mr33399125b3a.53.1796033064128;
        Mon, 30 Nov 2026 02:04:24 -0800 (PST)
X-Received: by 2002:a05:6a00:230a:b0:8b6:594d:702e with SMTP id
 d2e1a72fcca58-8c87d805b36mr33399102b3a.53.1796033063680; Mon, 30 Nov 2026
 02:04:23 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118151847.2702711-1-zhangfei.gao@oss.qualcomm.com> <aw03Rzw8n36kNFtQ@QCOM-aGQu4IUr3Y>
In-Reply-To: <aw03Rzw8n36kNFtQ@QCOM-aGQu4IUr3Y>
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:04:11 +0800
X-Gm-Features: Aa3M54qOhRD7Qc-wU0tsFAvEe0gxc4v-yyDHPcdd7I65vYMiCFCyE2CahhWvJdY
Message-ID: <CAFkd8hvTWCmqvi2yyHAXdUjn+7vgY1ED7WNRRC3gbK=xsmgWXw@mail.gmail.com>
Subject: Re: [PATCH v5] ASoC: qcom: audioreach: support multichannel PCM formats
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        mohammad.rafi.shaik@oss.qualcomm.com,
        bartosz.golaszewski@oss.qualcomm.com,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: afjbc6Dwvuxbr3mqbzdGxkT5iDE2-jpj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXwob1ilHI/NE0
 AxsiehXeSvL2Cr7PzYmXZnxmoHX7+QxaYDDTSjBrIgaGg+oqiIQxOTcWp+QGM+/AbQBVkMnX/kU
 +iqEQ7SL5Zz0F7AMEoCJ72aunXBA41U=
X-Proofpoint-GUID: afjbc6Dwvuxbr3mqbzdGxkT5iDE2-jpj
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d4a29 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=_LpRk2n8-sDezK4FkoYA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX4/KwqDvuswLi
 hjKa/YYtuyJtIRuQC/zvH4SSIMaFw3Hw6Zq0LaUKywkknrHO8HRJJ/qq2kGC3NI8Z/iQBdryLt6
 ynYE6m3urNC/5ku7R+AfjK9UuKqORgyZxMdVWxIPB7uLx4/y0UxBZkzW4mG5h7Ms0xYNJDzGbmw
 Y1Wx8xr2ThhR3+vZCeSAW8y+99CqKpjcpq2BVlwv+EW0BCCjIHtHu4GuCOJnY83fIEAAAG6fDaf
 svxbQlbAydVG9dQtOY/vjd/rZuOI2+82j+pf6xzlhZuEwOTutQGWdplsveCQYjHpsWOMtgLhyw5
 yS2LGOr7/TID1QMd57iWyRJP8UqKSBdZ3zwP63zO0K345zeTu6ZtfKBqhNELzdqlVYUsulfQXxI
 mRp9SM/Y6nKYjFK/UKE9IYE2nAheLd5wDruMq/vv+GDQBibUbfFSU8S4QhW9CRCqBbg9h8nXmNr
 Ig/zwzENzZkSexVlWkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On Mon, Nov 30, 2026 at 4:43=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> On Wed, Nov 18, 2026 at 11:18:47PM +0800, Zhangfei Gao wrote:
> > AudioReach currently rejects PCM streams with more than four channels i=
n
> > the PCM and shared-memory media format paths.
> >
> > This prevents TDM links that expose more channels, such as the 6-channe=
l
> > playback path used on SA8797P Ride, from being configured.
> >
> > Reuse q6dsp_map_channels() to support multichannel PCM formats and use
> > the common PCM channel limit definition.
> >
> > Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
> > Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> > Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
> > ---
> >
> > v5: Rebased onto sound.git/for-next at fcfcd6db32adbd and resolved the
> >     conflict with commit 347e02073b08 ("ASoC: qcom: q6apm-lpass-dais:
> >     Reset the codec DMA channel map in hw_params").
>
> It doesn't apply to next-20261127. You might need another rebasing.

Thanks Shawn, has rebased and send v6.
