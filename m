Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209868;
	b=dTwfEpgMI6LI19XthJFA5r4jbnxl9NVSw5XgseA2ghWOR3cXkSfZDClU3FrmRCtW7AdG
	 g/NLZo83oNShlm+uCuFDkSL2fW/xD2Y8jqVWFgbw6ZGtw//rHJJTp21s4vOLy0mLK9+St
	 GpuFwa+PwHoJwEl62aiQwXVmOhiFNwDaI1uPLPq4EPieta+OCriSkyfmvLGEtUntZNLS0
	 cIV+kApKwWNBBQ0YjAn37wznO9K5eLqgQSw+iA2PJ/DqVenwZ9oiwmfRPRpF+vB2OsGyy
	 E2uJn4clhlIp8B/YCjxJKmS2khBlYp0S64NtZPnSpA3pjXvhOQnpJp844Hag5Ju9BuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RYbk3Ilf0xL5pBTNc+DuwnQiljm1R7MX+/MMpK7fl9A=;
	b=BeZpKVshSsugJ1kYi53zAfTb+ae5805fdvMmmqrKU9eY1PNO6tbd7l8tuJg9eAd0OCnK
	 HPbp7ljhRwBN02zB7WEcqT3pUOD/+sLMLDFBqQZeIt93713cQVJFXM1BqqSXpMoaEIOBE
	 n8gV3SO/ipqQKDL7i7Eb9j1HQs+VJNsKcIQEHPkx2GCkEodYhxsihks6z4dF9wdTXgmKq
	 eivD9j5wZvHplEQ/OzxcXQjvg/p0r75uMvixX9VJOIHMvQfieW17j7xlPwxfAv3e+lfWi
	 E5LkGnWyEx5VDtYBjMhdW29lzaEiny+/P6sTy4qWgQA4SNhaRJNZ5mvEmNhAMpkvYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fDEvRnHC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUu+nHPQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B25F606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 11:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B25F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fDEvRnHC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUu+nHPQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2sqZ849201
	for <linux-sound@vger.kernel.org>; Wed, 2 Dec 2026 11:11:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RYbk3Ilf0xL5pBTNc+DuwnQiljm1R7MX+/MMpK7fl9A=; b=fDEvRnHCgWk1VJe7
	qsdbz/kGe7fPU8RXGU/cwptvHwVAJ65YvGIJYQGTYvhzmNNdiDqpAR92mZ4Qz7hu
	Q1Sq+r3FfvcYWduGb/3/D1n50R4rCTNodVndl/2Eg3RmuJrP3NQButAOi2BynUSl
	4S9ABSJTkpSbSXHZHSIlu0YxKIvUSHhGE1xFDHk0gqb9hqNs5qQjswdDp5DPX0TK
	HcIAiyYvnUNE0oDMFYCIkdDmD8qlEN88e4aP59x7FrDxoKTIUPxde+5W2DKiEkLm
	eGBGyD1IQTr4QtcsLiU7lakrdE8ZHu71XUk0eWz9vwzMB0IItVJfcZgoP8dvoUCV
	HAPDhw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4301b1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 11:11:07 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cddf142187aso7134954a12.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 03:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209867; x=1796814667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RYbk3Ilf0xL5pBTNc+DuwnQiljm1R7MX+/MMpK7fl9A=;
        b=EUu+nHPQCNe/w5JTeADLo0pgnotncYUXWr6FsBKuxIkQlUcsNOkgRH6bbmhakMc46Z
         n8oyuZDntyOlFVs3XYa5r/LVtA6EybU38RqqVeUkXijpiH6G3DMAi86n8N2o2kMN2OcC
         ULcosklBi4B+64q+j/x87Yq1MOhtDGg/H9Ryb8p1o8gUn8nO33NEhBdTQq9WJuMfpB/x
         XWQuCtRvQ+p1ZIgq8rY6tTbE1c2NIR12z/Mwvd4htLpmDsmoOD+2rI0D9i3NQuixo0lp
         UZSPJpVKIAbbvktdkcN+rvuuU80sHhHGZ9haC5TCQk3pyh62VbjH342YGC3FC74l2+mu
         09vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209867; x=1796814667;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYbk3Ilf0xL5pBTNc+DuwnQiljm1R7MX+/MMpK7fl9A=;
        b=Qcpmkpfxi4IGgKS87vug1BI7/enAj1FeKXt62aSxBrUj/wJpAcRehoXNH1TghCFSMH
         o2YACKwZxlo4UBdXtHd3Ag3FoLngUwpiHl3PhTRQjeT3doN8UhFTQaI6p3DhFC8yPCHc
         nTENUHSffiymTvLPEbk7vjErZ27uAJlKDQmVm9b7k+vYb8sARqpOI03cxkScD+Xt7e++
         bfUKibUZ7TvYJXg+HqaCqO3xmB3u9KujWljQ6yuZXYAfnLaNQihRgq+XanfB6ArHm1Ou
         7X9sCFgiWo0NfwF99fKq790FpJPjSkVpCviAnMh5drDVPiVImkm3FJ/b2VeDY1Z+qALx
         t+mg==
X-Forwarded-Encrypted: i=1; AL+hErGSXqwcBJOzg0NgxVvqcbj2kXpK8mMWXxNLoVORKidotfXyR07QTEYQ7kaUz2tmiww1AC7LUo4VRWqSEA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8jZzrRHkd1KHDPQsitA5Gc/eZYCCtQDs/k0qzVMoY5C1YVHFi+
	BSJSNXxAY119rS5LWtJHz37uagqAeV6DotDxqy1pJ7X0ryWsj7TOe4z0auChYr/tFZAcqMYWfP3
	Y6cG1twWdcWZPRJZBX40cKgensatpUsukHLlWUVko+tdANpWucxPQt5GNhfu6AF9EeA==
X-Gm-Gg: AZFdTZeX76c+P0asFFtkpFxnbxMgl23oIgcaYrsOcgfccmDg4+RnnHiFNVn7oQKJ8hn
	iCYAdu+n+Q6m915POCh7at24SPttli+NABfin3+vHpBlN0EVudhY7JoKKhorZr2PlW/JkO4aMSB
	56CPj92oUvZZ4h+G+UUWUP3Vjv8OdkUahSie0s7KLVmQ56RjaDh+qZkwEFbZjxHYOrwOnSDxdtl
	aNYem2CV7FQfrCiUlKnsCXgY8sH3zz3x3sc7vrH88M9TzaSV2YthB3bO7g7rRvlsHdwo9mSjv0U
	e+YFEv/iI/VUBwINGwuP+YhGjE2Mi9cACutH/it++6AFR+7mXbIZ+Q2DAdH3oRw7T7VbC4xDU1o
	LRAJefT0KWJjgpkxUWLallaWFRIkp92Z+sTEdZ7YnKO2lfba3YBd/SdB+dIqeaaIm2hS+Pr6Hen
	/Y/WTG73GVsJsDriZbDCu4OwzqyH9KxcJyuKpuwEXZ5uvy
X-Received: by 2002:a05:6372:a70f:b0:3f7:b6c5:bc64 with SMTP id adf61e73a8af0-4014e15fa3emr36177486637.79.1796209866733;
        Wed, 02 Dec 2026 03:11:06 -0800 (PST)
X-Received: by 2002:a05:6372:a70f:b0:3f7:b6c5:bc64 with SMTP id adf61e73a8af0-4014e15fa3emr36177450637.79.1796209866260;
        Wed, 02 Dec 2026 03:11:06 -0800 (PST)
Received: from ?IPV6:2403:6200:8872:d30d:549f:f7e8:96c0:3605? ([2403:6200:8872:d30d:549f:f7e8:96c0:3605])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfcadffsm21706492a12.9.2026.12.02.03.11.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:11:05 -0800 (PST)
Message-ID: <93281c03-4ee6-4378-ab57-1c58f8dc3739@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:11:00 +0100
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
Subject: Re: [PATCH] soc: qcom: apr: accept packets without payload
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>,
        Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261201131537.161860-1-r.mereu.kernel@arduino.cc>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201131537.161860-1-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX4+veb8qUwRTi
 tUDVXKPT8L+HgUiIyfTQrjxJSjLlOEz/rI6rq0B2Hja/CfCj//937l0RdFgBdohf5Gva16OkEi4
 zL3MgKUUwL5HcE98AXj8anEiXqee2Mced5C5afip+D68nEWxisES3J715ySJsX1zMt/lDXniL1a
 rLRRIZ7fmq3P8GB0dCoy/IdciPovuHlMxzAxLfbBzKZ9gaUWcR8ebmU6fC0lGkDnICuuqSRCnSG
 ilLyAFmSKooEv3EhQchfaonhR5uxVWCxpe6f7snHF5oKJ/7TTYVyvkAgP4WrabfmbvObh4RXprY
 iH+1ImAJEI7q9SCaY1tgBSkC7OelWy1fdI0qYrfGdlMtcczUXoXzvmXnPrJ09hvhco4PCO6orvJ
 wE0skx26/SeHad5RYqIYZoikUXo3DM+7OFqDyq/lzKrh6o14yDVbnZtOIlBvF0UtBeYRCWxsXSb
 ApyWwtO5UkmlS3i0OEA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b0ffccb cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=bq7zxi6rIkZPHWc0a_sA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX+RS0gNZHCtJZ
 5iYPYZvgTUha3NvxYQsY6Gv99YIuQy1eqL4Uorg2gZ3Gna+i1IdYPf+81VIjutQVVqLdco1flPv
 DEYYd8Smv7MO814DJTmcDoOczW8fO6k=
X-Proofpoint-GUID: lCb0uumGBwuZ8hgGC1W81NwL6KGpION6
X-Proofpoint-ORIG-GUID: lCb0uumGBwuZ8hgGC1W81NwL6KGpION6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020044

On 01/12/2026 14:15, Riccardo Mereu wrote:
> From: Riccardo Mereu <r.mereu@arduino.cc>
> 
> The check added to reject a header larger than the packet also rejects
> a packet that is exactly as large as its header. Such packets are
> valid: the DSP sends events and command responses that carry no
> payload, for example ASM_DATA_EVENT_RENDERED_EOS. They are now dropped
> with
> 
>   qcom,apr ...apr_audio_svc.-1.-1: APR: Wrong packet size
> 
> and the service driver never sees them. On a QRB2210 board this
> happens each time a q6asm playback stream is stopped and prepared
> again, so the stream never learns that the DSP rendered the last
> buffer.
> 
> Only a header that does not fit in the packet makes the payload size
> negative, so reject that case alone, for APR and GPR.
> 
> Fixes: e6f64f9b76d5 ("soc: qcom: apr: Reject packets with header size larger than packet size")
> Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
> ---


Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Although please fix your mailer, because it adds confidentiality notice.
You can use b4 relay to send emails avoiding corporate Outlook stuff.

Best regards,
Krzysztof
