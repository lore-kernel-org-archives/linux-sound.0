Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130196;
	b=eHGal3nBsuc/ALswAdDkA6/levbcRaAe7vCK4joPR/ewUUs35NgmuCSCj0vdAzRYBT3A
	 z521OfV3WtVmTGuxX3OdPrgfCzvyo6UOwrTAIf7j+oYJyP8aUvR2RqoAjUtnwgiom510O
	 r3YonoN/A8pR9bFaMg2RxZB5SElS3pI4eDiHMxXerUisak+K0N5SUqKvngH1d9Pk/Zhgq
	 NaSl+ClxbcxV1RWZartCuUuyMNRbCWpbtKLWknPyCkKNKE5AE6LZyxpqSjyTSKQ0KUx6H
	 fxLBSG7aBgHIL9mjiDWruO7sYupCm6dkYo2V7Limz8EkM92rzWgYM7yZs0YCUxtAqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
	b=gJKd60EbkrL2zZxaVgdJuEsCZyzDTQSvi+hYbpmehxuAxHEnv8WsOGTdYXUrEw50Q5yK
	 D1mKti5C/iR2jMBssMuQoAX9sivzazNSORPHffnUBAMqEpa0b7pbiuyDXz+n/pkFUTZN7
	 cDVAr0u+B3vKC+GsLmgOI9qHYNAJdiqHcXz0shTjaxuAGzkJpdQLoO9foei0XD9qP0ahv
	 hV9vAmVA4dmHvlk7tXtOfXDK5THhn04Qj7sLW2rgSTpEsIpOcBN+CffdjoOAnDmhB7Qcu
	 s2RwTt/4S0+cwntKDbYGZ3C8Ntl/vDHlMOewRsHuZsCG1Sf/GqMPUFb3J7/i6sN0hXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOcBs8jA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDWSf63c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B08606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 13:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B08606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOcBs8jA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDWSf63c
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1We12072092
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 13:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=; b=eOcBs8jAGw4M2pzb
	TOm9LxjUqzlHfohDztxvPnYYTRrEIVgjeTA1xFdLrF+P/CiQXIig89+UqCysS+Yb
	ZUWJ05iS8g5CQGldj9Q87o+2I3JEUDKOsc7LaMBVB55B5Xe7ml9d8+ILxgf9Wfc9
	E0pbMwoyQerHHhNgLkAkjnkYM++P7B++LNgobJhNrgG3p1+WBNv9M13zAb78MZvx
	23fjSjmQSOwjhBFx1aMDX+z0hPLwNJJE3SugTcD37qgtPeS7MOB02Tcu1VethZsq
	D/ghTUIc23oZcFwiOq6n4GKIxY3pVBevXmRwi8i8uPdmEmpmWxDiU+YTdrXWNvLz
	drbVbA==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhhvt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 13:03:15 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ae7623db7so308974eaf.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 05:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796130195; x=1796734995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
        b=PDWSf63cbzE0viKhndKjjRNvxy5VOZ1TLcbHz4oudi4b9P/sCYGUeoNU6MGie2p/56
         p0TnTPoPInoAqxsdWn0id+z3hdbX135mdsDuqcye7O/r9DudVGxznfvrHxrwBU5K7aT3
         SAPV5xG/QA0QAzrlHgquZ7m38YOnVlw05dJtEcU2907huMlTWljmCf6aBM0/9lAPlQ7m
         8v2ZgJzehv1H3aB7ohXjQzj8AeH5fHshAvzO2FmhERvHhD3BohhRr7ZYc9UYL/YAagEd
         0PJniGZPHzYxFK1ldtcfPXQ1EAsV02E0xHYrNMzK6kWibw8stwsNaH0/qgYWIuEeEk/h
         KXSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130195; x=1796734995;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
        b=eYh13VO8Pe6us/xScMztvZHuKV6LfV4uR7OcbQGkWIcJKVmx6slCtVuTysE32S7w0r
         e4sQV3CST6k+rrTPeW5dw3XPgKhXZFtNUuTjdBytQJrCiZ+CuXS7vUELuBigefCxA+TB
         oFNW1vnXEaJy9aqRxiOeED3qugmrJa1GMEAKCTfFiiyZizDR3rdkAZ2vz3dKytZCYsMS
         gzlC12IXlkEgej3DbaOWNxO/FaXrxs/IZsq04g8VmR7zdSd0Up5SSAbux9rSSHeyjQma
         cPIxt3rsAzBM3f9UqOxQdXd0wfiM64EC8IDheTdfWg4Nmsmphg9n5u0cHQ09hR582pUQ
         zFzg==
X-Forwarded-Encrypted: i=1; AL+hErF9dLXOz2V/rZ9T+k73hQIx2DxFHZfDZMtETSEpUi6qiG9A6y/jyaONJKkTbMhVccDySBo7kSh95ieq2w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+NbrROunPjLKl6K7gOYEj/TJRKnsBxDYjghnNIE+EbEuDl07ib
	Z2zlf/dvHXQC/97w1+fcEXcRBBNyKincwwnX+Wy0swxVr6ECMXR6spFgGeaB0fFxtcaw2ca2M2E
	aNN9wyN4JKwazqG/sod7gL1lHJeAOiEf6y/VZPte5QO2OHaypQ+omloR0l48HnLexIg==
X-Gm-Gg: AZFdTZfb49XvO6pwEOqmJZQxZgXXSrQCIAvIcOpS0Ig/VRAdzlL7CTqIDLmQIY8Lv2y
	Tx1NiGLsxNQUW5KgN69mInj1ejGKBou0caIEorSsql9njILQCRXq7FCuH76/EwNSQvS5IJlb8z+
	eLZ5le+Fh88KyBHN9bGfFKniIK3lI1Y6wr2gYU0sBnqDhlGUguyU8jGGSfxe0nyxqE3EdVbYduF
	OFtIMvnRpp8JwaB6uEbBTpyVJ1aPh6LvKHFH31qZzsOk+nLGIqSHEtOomTLrefDwjOY7wV8CWf9
	qZdDtvMzup/dGQjHSYEG7hivq33G0bdFx/kTkNjZqNB0xWnIVg9KtNwwXMNwZCDu5AmWTNB75R5
	xCZ6sd5wX56uXI4B2asY7aIdQZqNOUkKufdyG+56ZY9HByElEaNEYW0nT7j5h8K5LKTbWTg==
X-Received: by 2002:a05:6820:3404:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71b39379408mr36809223eaf.2.1796130193419;
        Tue, 01 Dec 2026 05:03:13 -0800 (PST)
X-Received: by 2002:a05:6820:3404:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71b39379408mr36809151eaf.2.1796130192761;
        Tue, 01 Dec 2026 05:03:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm14780595a12.3.2026.12.01.05.03.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:03:11 -0800 (PST)
Message-ID: <6e93821d-b095-4f1c-ab0e-b9d1f66c64e6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:03:09 +0100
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
Subject: Re: [PATCH 1/7] arm64: dts: qcom: glymur: add LPASS macros and RX/TX
 SoundWire
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kYKctoQKJ-pd7LD0WoqPWR3R5H5VaAIP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX8vhSuKrwE289
 m4pQZf+fODuL2bXBZQlBxPkXyXDx7/P48ZD730E7d6yyZYMglPYlSDIri7jXWx6d00HqsHqyGTF
 aa/4V1iHf1abUJOLFxpuuR8RvC2WbfhSDiZ1rmiUT4drzTjmpQGjFEmWtAO0ILsM74dL8jikuAA
 jGhTFPquqM6LjMDA9ptEMdrkhkmYU0XGEY1MuimT8Pv41fRhioimIQrjtc/o3AZG4Q50rpw8D+v
 vqzI3GxwLQTsIlIiYZzgSYZ/SllycHL7RaziyAV4nUEbql0A3OevoZTUiY5zjfBDcoT36k7nCAA
 rSFMffPU9X8jI1M5hj1Dos10kHzbIGQtItgoXe1rd0ir0ejauUK3duFaAQYHax1GYZGjH6UFJMF
 ksOGf+B9IuTdjNhnL/h5WOsl59aegagW+YVHsJ2v0kg8SZ9NckDZ92M+CMiSTeXB05Nb1j/lfiL
 KlDwAazheakkcL5gD7g==
X-Proofpoint-ORIG-GUID: kYKctoQKJ-pd7LD0WoqPWR3R5H5VaAIP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX4RYR6rhazBaH
 J3rSLvrS293jxiGlKzD25HvgsQFMdRTPQIM02CjiX4HfTkqRkFkV6P2vqSQeTZ6XzFlyPxXFVNv
 LhIpFKWdLJR+6bOiLyb0feZhfUREBIk=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec593 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=yTDt9wlbDo4IZDgJe-EA:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Add the LPASS pieces needed to bring up analog audio on Glymur:
> lpass_rxmacro and lpass_txmacro codec nodes, lpass_audiocc and
> lpasscc clock controllers for the SoundWire RX/TX CGCR resets, and
> the swr1 (RX) and swr2 (TX) SoundWire controllers (disabled by
> default).  The swr2 port-shaping arrays describe the WCD9378 slave
> topology shared by all Glymur-based laptops.  Boards enable swr1/swr2
> and wire the WCD9378 codec on top.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur.dtsi | 100 +++++++++++++++++++++++++++
>  1 file changed, 100 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
> index 165dfa11f17f..e3bba14bf36c 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -9,6 +9,7 @@
>  #include <dt-bindings/clock/qcom,glymur-gcc.h>
>  #include <dt-bindings/clock/qcom,glymur-gpucc.h>
>  #include <dt-bindings/clock/qcom,glymur-tcsr.h>
> +#include <dt-bindings/clock/qcom,glymur-lpasscc.h>
>  #include <dt-bindings/clock/qcom,glymur-videocc.h>
>  #include <dt-bindings/clock/qcom,kaanapali-gxclkctl.h>
>  #include <dt-bindings/clock/qcom,rpmh.h>
> @@ -4669,6 +4670,73 @@ q6prmcc: clock-controller {
>  			};
>  		};
>  
> +		lpass_rxmacro: codec@6a70000 {
> +			compatible = "qcom,glymur-lpass-rx-macro", "qcom,sm8550-lpass-rx-macro";
> +			reg = <0 0x06a70000 0 0x1000>;

Please match the style of other nodes - 0x0 for zeroes in reg,
one compatible a line

[...]

> +		swr2: soundwire@7630000 {
> +			compatible = "qcom,soundwire-v3.1.0";
> +			reg = <0 0x07630000 0 0x10000>;
> +			interrupts = <GIC_SPI 761 IRQ_TYPE_LEVEL_HIGH>;

My robot claims this should be <&pdc 16 IRQ_TYPE_LEVEL_HIGH> in case
we need to wake up the system

Konrad
