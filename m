Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129558;
	b=abdu+Ue/i6o/Nek+2OZgGS0ctJhkL5R8Df+L72UP/fGd+POrFXogtX/LNFpzBmhIkE4N
	 f6ll4os1zHShRkZM/62BF2NHctmOleuWkskKNM6kKjKMifMo1vPrJ3YwmSGr1xVM/ONkx
	 IKKV7F6e3IaGtcdW7GKXxH1dQbarUOFkUiMlik6fa1I3xZJtF5IH2HsNhQDh8jXIlIqgs
	 R01SHxGGMSqGTQAMU4BqY08crFgAPrJJwKUzPxubk5D8gwKVVnwJSCDLV28U9gE+6Dx+8
	 0spCXqDmogmLN8PGxL08MLG/A1s8DNd89v3KLzKq3vBtAxZEye5f0nk4hJ7Q565NzSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
	b=ce0voxZbjdmAqESo3GO3E/yYKvaL7b+ahfBVmfr0xouUoRmkD4x66HTh2j05Xwq7LhaO
	 xtUwUqdPaiNSRqEGBlm2Td1r4zhvFtMz4+L/e5mMkOhUv6MdyOSFejyGd5C3JCB9/YnUr
	 Kufo0u0o3sIzHBgkQGDpkhi68yKXEh0IBJfuWZB15W/agiC2yVib57xnLcsll7GwQ3gv/
	 jGP0SzBeeuTLaGlbDQIMV4tpiXe79bnqG2U8YnszBE/++shf34zz7TP1FLfYS6qUpvK+E
	 UqyQP7XFA9nZrUig2d/dprmFZ1StjAJDRGy+BzS43YCxR3AVmbIJsQLJhzxLCvbEYkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzlcraqP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2BuEgkQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A24D606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A24D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzlcraqP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2BuEgkQ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1ARWMG3032819
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:52:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=; b=mzlcraqPhhrH/Wzw
	bhtkxVXUjnKvQLCt0TmLuB3huDdYhXftKy3KqnYc4N62K1rU5PmQthRsKqnZPuEl
	Qp+2i4Y4W4dlK7TXaY+76rqN4y+celRxLLKMs4AEHvfz5ZT26MFukbnv1ge0r7CV
	NAYg7yLaIppLU63eZsOSxgACGX0UbZOyXrhogx7SsSQcvFw9r+UchToNqTkGxOfO
	wDogWBeXBEOkAN+jmXzRGiRUPKEJHoscrX8HZxKkg8f6USuetqJZXCjGcze/F6Ua
	fFJsrSr2/qULYfuc1U/w134bYecTdCIxy6/moYfmi/SIFamZsFS/OsnBZKxFqVy1
	zalbZg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1h6xv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:52:37 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc781089b9so374501137.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129556; x=1796734356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
        b=W2BuEgkQv0hALDxQZ2hz666710Y7F9InAmo2vOBkDpW1cXPVM7hBzoSo8vLZAfSZST
         T9GPttN6IBLI6SNyqXVoCaqWsJnH8tVFaA7qz3m/7JmmvtUoyUWIrviF8O9TbU4X/e68
         JBtMCW6gktVTJms3iypVESWAdCHThpN2Anb7ZfOu1K0yB/4+2BQ8TjGVAuyqcYFLC1xg
         Bj+je/V8bVKBcpHwFi9d5aTsqJ2QVGQqEqnsl58hqDPhD6SC37g+qpZj47SxwV0j10F6
         D72yEYkIoqI8TV8j5nupWFA5j13elyOA6tEhDdZ4iw/2Pbt9IY/Z174cpQQbNoBMhCOR
         Agrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129556; x=1796734356;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
        b=uORxDE/dWnCTaSNBXtURwmitLg1hvSkEEsEOo/Im6e8sfTT/ermXu9d9bdobjTbYYI
         wR3a0kib7StwZFExrwdm9xrmi1cZUYbqIAvJNJYRhnidwyUuqbYNabBI1Eka2VfRPVFM
         kE616cWiPD3F55SQLDvfCujMqMv04/chEU0wIcp8DUQYRXuKFLFo2FIq+dqBEw48ZzQk
         EyBokAhDIMrBwwWk/TIUm18vqsrvfjJX+8Q60Z3vD4koDJwAC+cRMPz5k70NSFfNCLxB
         CcNiY1rhwdJ5RE3rlBYuYHjzphqCQoA8ncJ2dl7ctECqxhw8ZBRHgoIw5xiZ/vZi/U1t
         E7+A==
X-Forwarded-Encrypted: i=1; AL+hErGoESdZilDPiErbiaM1WMwSpDPq8Jx45DV7v+Om+3ckbksjW3u7omYZjEUBgkR3bXEvUhcFchz1X1M18w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8WDce8yDKMFUWRw1AAseQp6M6uCeDZLQo075uNenNdSJy2i9IG
	0QErTDjhCvgj4iTZmv2OtN3eCm54cuLim70EVzo6CP1ReJJEdd2LgWeJ9qxCfT3gTiBVdhTDQ1f
	IVGgBi3QL2BZMHeuj2DsDgNh6JjXVc9+N6QIwjkw3RxQ62omf6AvxncqWSWwIoWNQlw==
X-Gm-Gg: AZFdTZf2n/F15pIy5kHATjdgbrXuzp3gpdwRtqklpcN1DvbouXZcYjcgSdQ3wURfu2S
	+73xvGf8GTp1zU8r087Tz6m9L18VMLkq7RuxQXucDZ3zFcODiOcgxpDfubiOCEVommT4IQxMh1U
	arqMDVy9Q67yF9fcGj5uwg8ECz63WAw4qQrj93D58iudv8xCyILMy1jqvEwjITOohJOi5vGQz5E
	SeI9ULXHcBkd5JdJ7Sfy32K9FGAb+vXxbzAQxeV+unnHPbB2OH2euxZl3dgYaw/wAALoqS3N8lY
	Z5za4peduNfV/6FIkNIOb57OLIOjrl1MWJifx1KrwjGkByKJIV91NPnP39ViQ3EDanWiiIUKidx
	NSeg3l/7CssnGBzw2Z1xaqdI1FXvVVEmPphScVCbnkfr/dIqVIupzDgDV/IWautTxE0MFuQ==
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr35109506e0c.2.1796129556542;
        Tue, 01 Dec 2026 04:52:36 -0800 (PST)
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr35109486e0c.2.1796129556029;
        Tue, 01 Dec 2026 04:52:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea31e4sm1264669766b.39.2026.12.01.04.52.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:35 -0800 (PST)
Message-ID: <5a9f6516-fcfa-4dd0-a810-5bd0d31a20a5@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:52:33 +0100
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
Subject: Re: [PATCH 6/7] arm64: dts: qcom: glymur-asus-zenbook-a16: add
 DisplayPort audio DAI links
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-7-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-7-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: MAMK-n7_wiPobF1UgbEVsE7uQxcoGK8g
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ec315 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=aKY4WPG4Hn56_u6L_AsA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXyuZ3ZpbNny/9
 qQLnPNtys8eb/Eiz08vxOFZZIvut8VvLYHng573CU3ideeeajvuWsOcIU1TP7+CUWcvZsWtgeaa
 JGFpkE4C17VecnobQMuB4asghNFw4wc=
X-Proofpoint-GUID: MAMK-n7_wiPobF1UgbEVsE7uQxcoGK8g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX2eODW58m6kwL
 84bUp8jflo//poBAzCKYlQKMovbGU83k1n6s5wZv3526imQrDGzNcKBOu+ItSLUItrIq0QZjzan
 mEEs9WkzY76+sFAuPmDZ3Cn8ODrnPvAMPaXHhmhucDh9WOTltefseAWwdv9idmXXcGxGYJFShPa
 SXdCvOpauUWdEA662dUfZWD6RgStXbgA71dr4fDjYn0p4lYDquF4urbACozKHEVRX5vW7jCaVgj
 hgVijddsCkgRAmsCWlXtkP1ep66l83L1+C2OTLbwSLFNCGW4UmXrJP1gHYPTOfS5oZq+lt3EMJE
 iYft6jKzJQxZtlFLEWtdERGY/Q2TdtRxgG53vxRy4Aq+KaAHtTI5KBZTv9fr81w7VxP4YsefE9a
 dZQ35o790Dc4y02OWnqIlFoc0MnN2YwTHwMigkAryVxZVmMABad3E2wDCpBypoddRX86NqCBu23
 OTG/plFRkTIuRUYfurA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Enable DisplayPort0/1/2 playback DAIs on the ASUS Zenbook A16.  All
> three DP controllers are already enabled on this board.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  .../qcom/glymur-asus-zenbook-a16-ux3607oa.dts | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> index ca035f10dc6c..70efda9ba2b2 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> @@ -343,6 +343,54 @@ platform {
>  				sound-dai = <&q6apm>;
>  			};
>  		};
> +
> +		displayport-0-dai-link {

Please keep the entries sorted

Konrad
