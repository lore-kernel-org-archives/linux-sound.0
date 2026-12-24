Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081604;
	b=cAq3nKfs0qoKwpoV/vx3xWqxOcI5ZiptrlYrlIMdEmWN8Fppv3+F5EG8RAOGNBLdGmsN
	 OF8re6CdZwjugygK9XVvio3vNtL8I7Oo9old/O8w/L/0zBneNRQ/XGsnXnrwgklPGHR7B
	 5f4zxOe6bzCyQVrF5qgceMJk8FWOlrm1E8qeEIIGVBLa0E4Lafh+zDeVpq3hwiFMf4a6d
	 EXhmejHdTRpvii2DyQkczPd5el9/0KqnO5rTDVOp1S2YwSE2pR8WYyQ9rAEcVVxh+FV+b
	 UaovZcOp39By8iroTlbGotQRTNazAhq5Iz6KPphIHqvTPYTYljY3PTcw4z4ewO4SSeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 Date:Message-ID:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rD2obwAKBG3qg+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=;
	b=dfZ8nVv78HAlL8WGKqG/VCz7wS/WxkFZPg31twaL5z5MQj4KUUQOqB3b4HyiL1B2jT4B
	 IIbNruVhs1hmXqqywNC+Zg4jAZFu2kwG1PJUQNysAwIO0WCHz5Gl0cKsq2w3wdr1Cds5K
	 Lt8Wuplvz+az0AhzcotVkKrNUktDy1plJwzDUJFA3E3FpIQ+WFgTFCPrh2tfwGQC6AE0d
	 WdGE/Bpj8Iai2qlNLZYGanX7dy0aeH/hBdLunsX/Wo0t5Qig+Krnx9yvQ+o5g7iCI1NqU
	 lQTT/IELuGd/Yd+sNMntPRWNUBidUAmtq4Db71Psc0AwfGzkR28VWZFsa/+Ad9LU4Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mK/Y+5IH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSDixX8T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BDA606A31F
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 03:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81BDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mK/Y+5IH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSDixX8T
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1ZvUu2858761
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 03:06:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:references:subject:to; s=qcppdkim1; bh=rD2obwAKBG3qg
	+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=; b=mK/Y+5IHy6DpVcgqQP2v0XH/1HzGJ
	gT/Vnlgd0NYdYm+7xBeQ4YCSso87YUXei0T4OygcLqhjfzbHDsiyM3l6uUH/dXUc
	1KunE8Qy9bUEcs2YriQwQq0K00DNLaey42FRWtljkQmGipHE8fzp+842SLLRVk/A
	fHWsWniki4RWeBA1XXqZYt0R+oOfxPb7m/i7znEmaYp2uFAjDkcopA5gWCSD4g8v
	3bw7mo0S6BWXqJvC7RCF/EWnGkvjTGG6cEDa992jNzmGNfGAaG1v/Luf10M16HoH
	EaMXY2uJHCVBdCdSh12oqhMcmOJ5rjPEbdbI50OEMuaWBX3+1OJIkN9uA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0trbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 03:06:43 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b74d3a1521so38238807b3.2
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 19:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798081602; x=1798686402; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rD2obwAKBG3qg+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=;
        b=gSDixX8TV/f8pVeD4TaLPxrcfzzFaqO72xXm8J4yOEgRjY50xQVaRpCSNHHmYwB/3e
         9glRKCEZeRB/GpO+Yav82xKoQoNYKQ5rHj7dswYSPnR6HjYldhKFC4t+JdyZhnLLL/8+
         BPOMwppi8TG8AGhmluv5et+FBrZACggYjK904V0qapU6sY1BjCxFOQpg9IQ58bCrVjSJ
         CL/A29Agiu52SFC4jZHa/FpR2pHuI+3eake8bct50kyVGWQJfGv3psyx/ZGJpT/wikTF
         vV6A6KKsEACDbGIVsvw4E6QKC2JWIbZeri8ZtUqfD8FVMEYybuS6IyfOPwBb3rDofA+E
         UeeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081602; x=1798686402;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rD2obwAKBG3qg+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=;
        b=uGD/etkyKdn7/pIOzFPOpE2+hQa85BRUT+rZAAZ8ENG/FCbIgDA+5oE5euIEXjftkV
         9kb7kO5ageTysRMyA3/sDfMy88fYPnlaFHV9dGa+iS50VHYfGr145MxvuUnownD9Frmm
         NYE4osUCObUtBi35XGt0w+9b40S5y8wV4NWYNc4ZFBldGl8rUfl7GKwRFUhwur35d464
         0k9lh9dIzz5qwABrrw8SxglNyF0D2s6KUDeI9ZbEfZEmLDtWB8GQ80PsEZOqwjUy/Nu3
         C8rmZJN4Rfg0PDm3G9dbo4KONXSxpSFSN48mqsVOlWpvndfiu/dbgF22fv1ENImoh0GS
         LRHg==
X-Forwarded-Encrypted: i=1; AL+hErF9gWw2PFcNUWleM8LerzcyEx3WKwvNENv/VP71QmIFJY3AdNFww3edHFZchdKhvksnpJS43GEHuLbXrg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlepYcm65vIVqjYkZEeF38M8A1PQ3VmU/wK6slIRKepkuDOXOu
	kV3SP1B9h2A3i6pYEEYyVByOBUZPDvJuynU7Gd1pwMYJP5+YaMmV58pIGfnJI4oF0DLd9RkTQz7
	u/YdQRclhNk9XEG6yz9fZo9Xhcu/NaN5s3LdauqrXzejxyYYl3KkPonfMsh4WuTS83A==
X-Gm-Gg: AZFdTZf+JNKP90NpTm8CZpBatQDnJ+1Pa4diMDArFb6kZNDSVXe/8Ao0IZx7t2EVu3H
	M6EKqJUUZOfBoMrVDO4QGl6V1E9VTC2JR0xS7cZeomRlj2a44+5Dj4D2+ixll1OOUQtskNgc4aA
	hPlDvFYXoZ2tU9LGsmSYQm/al7UOrwrh63EQPUd/xPcwPtelGOp8FwYpU1je31cP+DDoHlHCnSV
	RDf2gbgz7MPKEs8V6+OKuAmDF3LSEC7EbbeDpYPWwebe1BUgP1uHs6V0+uN2sh+CEtgFWpdPM16
	tDh7sw6ekXwXYXwaA7kl+P/xCTfis1VMsHkNwDUb+tyKNS2RWNkLFkdHCX9/heXl4fIbmwNxYoI
	Kq1osA5fVG3BUwCSI53P0JfzdV/HLGRHm89jl7On005Zod0qOWfqBF7V5Ffy+6NUI674oIijbjz
	ww8UlDP1Nmc1aFBcJR6H5UDZz9k6IsTSPgewGsgivbiyNNEgSCsdRSZ6s=
X-Received: by 2002:a05:690c:312:b0:8b9:267:bf65 with SMTP id 00721157ae682-8b91934f6c4mr28534407b3.41.1798081602131;
        Wed, 23 Dec 2026 19:06:42 -0800 (PST)
X-Received: by 2002:a05:690c:312:b0:8b9:267:bf65 with SMTP id 00721157ae682-8b91934f6c4mr28534107b3.41.1798081601421;
        Wed, 23 Dec 2026 19:06:41 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b91da9b7b6sm28215897b3.21.2026.12.23.19.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:06:40 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
Cc: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH v1 1/4] soundwire: qcom: Honour the irq trigger type from DT
In-Reply-To: <e3b383f2364363a710ef5e971f3749c4e4f14c05.1797612032.git.m.szyprowski@samsung.com>
References: <cover.1797612032.git.m.szyprowski@samsung.com> <e3b383f2364363a710ef5e971f3749c4e4f14c05.1797612032.git.m.szyprowski@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Date: Wed, 23 Dec 2026 22:06:39 -0500
Message-ID: <179808159917.553390.11922393941508368547@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMSBTYWx0ZWRfXxADufSRhILNq
 XKOJuZCzH8S7VNrzOgVIoUTgLeVensDznsc8dOEOVf8z+qcYbxBXStcQM8JPDrP95fRsYHlk2bF
 sSjdTzn9/mzArbYRsF8JGgBlGjwTIdl9P95j7um3jeSvUiN6NHlynKy+zCUxd+hjoJJzRPXd+jH
 0DtXPo0i0O9dUqdOF3NtwYZsucHi4qZSGLDFXeTSBI1gjC/tWgkOV96KGGGoDIf0NZJI/J2aJ5s
 kXxL4FYcKO2diESAG79neCbfH+ImWSVSo0RDnykrry2+OR5Ra0lkHBf72MVgLLq+nDyD/bs2Vfa
 Tu2k++96FLYOQPA5ZmxsonzlXW5N7wp8HTX6tq51OMOhg5dbpVV9cERNksbxt5K3EBR+m/kivkV
 BzXhmDw1wo/Hdd7BKMWd3jBZLurFV8af/JBZPdbxdpljA1yJxvvZatPr+g+7XrkNYmBCpGgZM+I
 1sssvALHlC/3YkZUF+g==
X-Proofpoint-ORIG-GUID: qVKeg4LaM01MW1d3lGEn0k303GWKBWIJ
X-Proofpoint-GUID: qVKeg4LaM01MW1d3lGEn0k303GWKBWIJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMSBTYWx0ZWRfXzbCZj5t2W+KC
 XmC25HCgtrjqwRf9Mx/9f715xZcpC8zOLwCbzswhsVBhuhBuDqp/E81o0IAfwvA4b7129a38VVJ
 EV8a9z46fUNHG3JardR9WUpORRGv8c0=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2c8c43 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=6jbKIeu7AAAA:8 a=akPGWcyDQ8dKvUNR93kA:9
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240011
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 22, 2026 at 06:07:07PM +0100, Marek Szyprowski wrote:

[...]

> Do not force a trigger type, so the one from DT is used.

Vladyslav sent a fix for the same problem last month and Srini has
reviewed it:
https://lore.kernel.org/r/20261129151323.1879-1-tvlad744@gmail.com

It keeps the rising edge when DT does not give a type, as in
sdm845-wcd9340.dtsi, so I would go with that one. Your patch fixes the
rebind on the UNO Q as well:
https://lava.infra.foundries.io/scheduler/job/744328#L5333
